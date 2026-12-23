#!/usr/bin/env python3
"""Headless 2A03 + MMC3 runner that logs which PRG bytes execute / are read.

NOT a NES emulator: there is no PPU, APU or cycle-accurate timing. It exists to
reach code that static tracing cannot (indirect dispatch driven by RAM state)
and to log which addresses ran.

Modelled
  * documented NMOS 6502 opcodes (binary ADC/SBC; decimal flag is ignored as on the 2A03)
  * 2 KiB RAM with mirroring, 8 KiB PRG-RAM at $6000-$7FFF
  * MMC3 PRG banking (R6/R7, PRG mode bit 6), exact window->physical bank logic
  * MMC3 IRQ counter clocked once per visible scanline while rendering is enabled
    (APPROXIMATION of the A12 mechanism), latch/reload/enable/disable/ack writes
  * frame loop with NMI at vblank start; approximate per-instruction cycle counts
  * controller port ($4016/$4017) fed from a scripted or fuzzed input schedule

Stubbed (evidence from runs is only as good as these stubs)
  * $2002: vblank flag follows the frame model; sprite-0 flag is set once rendering is
    on and the scanline is >= --sprite0-line (so sprite-0 wait loops terminate)
  * $2004/$2005/$2006/$2007, $4000-$4013, $4015 reads return 0 / open values; DMA is a no-op
  * no interrupt/NMI timing precision, no DMC IRQ, no frame-counter IRQ

Static facts and runtime facts stay separate: this log is runtime evidence for the
paths it exercised only. Unvisited states remain unclassified.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import random
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from disasm6502 import OPS  # noqa: E402

BANK = 0x2000
FRAME_CYCLES = 29781
SCANLINE_CYCLES = 341 / 3.0
BUTTONS = ["A", "B", "Select", "Start", "Up", "Down", "Left", "Right"]

# approximate base cycles per addressing mode; RMW/stack/branch adjusted below
BASE = {"imp": 2, "acc": 2, "imm": 2, "zp": 3, "zpx": 4, "zpy": 4, "abs": 4,
        "abx": 4, "aby": 4, "ind": 5, "izx": 6, "izy": 5, "rel": 2}
RMW = {"ASL", "LSR", "ROL", "ROR", "INC", "DEC"}
STORES = {"STA", "STX", "STY"}


class Halt(Exception):
    pass


class Machine:
    def __init__(self, prg: bytes, sprite0_line: int = 30, trace: bool = False):
        self.prg = prg
        self.ram = bytearray(0x800)
        self.sram = bytearray(0x2000)
        self.oam = bytearray(256)
        self.oam_addr = 0
        self.a = self.x = self.y = 0
        self.sp = 0xFD
        self.c = self.z = self.n = self.v = self.d = 0
        self.i = 1
        # MMC3
        self.bank_select = 0
        self.regs = [0, 2, 4, 5, 6, 7, 0, 1]
        self.irq_latch = 0
        self.irq_counter = 0
        self.irq_reload = False
        self.irq_enabled = False
        self.irq_pending = False
        self.win = [0, 1, 14, 15]
        self._remap()
        # PPU stub
        self.ppuctrl = 0
        self.ppumask = 0
        self.vblank = False
        self.sprite0 = False
        self.sprite0_line = sprite0_line
        self.frame_cycles = 0
        self.last_sl = -1
        self.nmi_pending = False
        self.in_nmi = False
        self.interrupt_stack: list[int] = []
        self.context_code = 0  # 0 main, 1 NMI, 2 IRQ/BRK
        self.frame = 0
        # input
        self.pad = 0
        self.pad_shift = 0
        self.strobe = 0
        # logs
        self.exec = set()      # slot << 17 | prg offset of each executed opcode
        self.reads = set()     # same key form, data reads from $8000-$FFFF
        self.read_pc = {}      # read key -> set of instruction keys that read it
        self.insn_pc = None    # instruction start for the current step
        self.indirect = set()  # (src key, dst key) for JMP (ind)
        self.illegal = {}
        self.ram_exec = set()
        self.extra_cycles = 0
        # Optional cycle-costing hooks for shifted-ROM comparison. cycle_addr(cpu, phys_bank)
        # maps a ROM address to the address used for page-cross penalties; zero_cost(cpu,
        # phys_bank) marks instructions (shift padding) that cost no cycles. Both default
        # to None, which leaves timing unchanged.
        self.cycle_addr = None
        self.zero_cost = None
        # Optional hook: cycle_override(pc, opcode) returns a forced cycle count
        # or None to keep the normal cost.
        self.cycle_override = None
        self.instructions = 0
        self.trace = {
            "ppu": [],
            "apu": [],
            "mmc3": [],
            "ram_writer": [None] * 0x800,
            "ram_writer_kind": [None] * 0x800,
            "oam_writer": [None] * 0x100,
        } if trace else None
        self.pc = self.rd16(0xFFFC)

    # ------------------------------------------------------------- memory
    def _remap(self):
        mode = (self.bank_select >> 6) & 1
        r6, r7 = self.regs[6] % 16, self.regs[7] % 16
        self.win = [14 if mode else r6, r7, r6 if mode else 14, 15]

    def _cyc_addr(self, addr):
        if self.cycle_addr is None or addr < 0x8000:
            return addr
        return self.cycle_addr(addr, self.win[(addr >> 13) & 3])

    def _crosses(self, a, b):
        return bool((self._cyc_addr(a) ^ self._cyc_addr(b)) & 0xFF00)

    def key(self, addr):
        slot = (addr >> 13) & 3
        return (slot << 17) | (self.win[slot] * BANK + (addr & 0x1FFF))

    def peek(self, addr):  # no side effects, no logging
        if addr >= 0x8000:
            return self.prg[self.win[(addr >> 13) & 3] * BANK + (addr & 0x1FFF)]
        if addr < 0x2000:
            return self.ram[addr & 0x7FF]
        if 0x6000 <= addr < 0x8000:
            return self.sram[addr - 0x6000]
        return 0

    def rd(self, addr):
        if addr >= 0x8000:
            k = self.key(addr)
            self.reads.add(k)
            if self.insn_pc is not None:
                self.read_pc.setdefault(k, set()).add(self.key(self.insn_pc))
            return self.prg[self.win[(addr >> 13) & 3] * BANK + (addr & 0x1FFF)]
        if addr < 0x2000:
            return self.ram[addr & 0x7FF]
        if addr < 0x4000:
            return self.ppu_read(addr & 7)
        if addr < 0x4020:
            return self.io_read(addr)
        if 0x6000 <= addr < 0x8000:
            return self.sram[addr - 0x6000]
        return 0

    def rd16(self, addr):
        return self.peek(addr) | self.peek((addr + 1) & 0xFFFF) << 8

    def wr(self, addr, v):
        if self.trace is not None:
            pc = self.insn_pc
            if addr < 0x2000:
                self.trace["ram_writer"][addr & 0x7FF] = pc
                self.trace["ram_writer_kind"][addr & 0x7FF] = "store"
            elif addr < 0x4000:
                self.trace["ppu"].append(
                    (0x2000 + (addr & 7), v & 0xFF, pc, self.context_code)
                )
            elif addr < 0x4020:
                self.trace["apu"].append((addr, v & 0xFF, pc, self.context_code))
            elif addr >= 0x8000:
                self.trace["mmc3"].append((addr, v & 0xFF, pc, self.context_code))
        if addr < 0x2000:
            self.ram[addr & 0x7FF] = v & 0xFF
        elif addr < 0x4000:
            self.ppu_write(addr & 7, v & 0xFF)
        elif addr < 0x4020:
            self.io_write(addr, v & 0xFF)
        elif 0x6000 <= addr < 0x8000:
            self.sram[addr - 0x6000] = v & 0xFF
        elif addr >= 0x8000:
            self.mapper_write(addr, v & 0xFF)

    def clear_trace_events(self):
        if self.trace is not None:
            self.trace["ppu"].clear()
            self.trace["apu"].clear()
            self.trace["mmc3"].clear()

    # --------------------------------------------------------------- MMC3
    def mapper_write(self, addr, v):
        reg = addr & 0xE001
        if reg == 0x8000:
            self.bank_select = v
            self._remap()
        elif reg == 0x8001:
            self.regs[self.bank_select & 7] = v
            self._remap()
        elif reg == 0xC000:
            self.irq_latch = v
        elif reg == 0xC001:
            self.irq_counter = 0
            self.irq_reload = True
        elif reg == 0xE000:
            self.irq_enabled = False
            self.irq_pending = False
        elif reg == 0xE001:
            self.irq_enabled = True

    def clock_irq_counter(self):
        if self.irq_counter == 0 or self.irq_reload:
            self.irq_counter = self.irq_latch
            self.irq_reload = False
        else:
            self.irq_counter -= 1
        if self.irq_counter == 0 and self.irq_enabled:
            self.irq_pending = True

    # ---------------------------------------------------------- PPU/APU stubs
    def ppu_read(self, r):
        if r == 2:
            v = (0x80 if self.vblank else 0) | (0x40 if self.sprite0 else 0)
            self.vblank = False
            return v
        return 0

    def ppu_write(self, r, v):
        if r == 0:
            was = self.ppuctrl & 0x80
            self.ppuctrl = v
            if not was and v & 0x80 and self.vblank:
                self.nmi_pending = True
        elif r == 1:
            self.ppumask = v
        elif r == 3:
            self.oam_addr = v
        elif r == 4:
            if self.trace is not None:
                self.trace["oam_writer"][self.oam_addr] = self.insn_pc
            self.oam[self.oam_addr] = v
            self.oam_addr = (self.oam_addr + 1) & 0xFF

    def io_read(self, addr):
        if addr == 0x4016:
            bit = self.pad_shift & 1
            self.pad_shift = (self.pad_shift >> 1) | 0x80
            return 0x40 | bit
        return 0

    def io_write(self, addr, v):
        if addr == 0x4016:
            s = v & 1
            if self.strobe and not s:
                self.pad_shift = self.pad
            self.strobe = s
            if s:
                self.pad_shift = self.pad
        elif addr == 0x4014:
            self.extra_cycles = 513
            base = (v << 8) & 0xFFFF
            for i in range(256):
                self.oam[i] = self.peek((base + i) & 0xFFFF)
            if self.trace is not None:
                for i in range(256):
                    self.trace["oam_writer"][i] = self.insn_pc

    def advance(self, cycles):
        self.frame_cycles += cycles
        sl = int(self.frame_cycles / SCANLINE_CYCLES)
        rendering = bool(self.ppumask & 0x18)
        while self.last_sl < sl:
            self.last_sl += 1
            s = self.last_sl
            if s < 240 and rendering:
                self.clock_irq_counter()
                if s >= self.sprite0_line:
                    self.sprite0 = True
            elif s == 241:
                self.vblank = True
                if self.ppuctrl & 0x80:
                    self.nmi_pending = True
            elif s == 261:
                self.vblank = False
                self.sprite0 = False
        if self.frame_cycles >= FRAME_CYCLES:
            self.frame_cycles -= FRAME_CYCLES
            self.last_sl = -1
            self.frame += 1
            return True
        return False

    # ----------------------------------------------------------------- CPU
    def push(self, v, writer=None, kind="push"):
        addr = 0x100 + self.sp
        if self.trace is not None:
            self.trace["ram_writer"][addr] = self.insn_pc if writer is None else writer
            self.trace["ram_writer_kind"][addr] = kind
        self.ram[addr] = v & 0xFF
        self.sp = (self.sp - 1) & 0xFF

    def pull(self):
        self.sp = (self.sp + 1) & 0xFF
        return self.ram[0x100 + self.sp]

    def flags(self, brk=False):
        return (self.c | self.z << 1 | self.i << 2 | self.d << 3 | (0x10 if brk else 0)
                | 0x20 | self.v << 6 | self.n << 7)

    def set_flags(self, p):
        self.c, self.z, self.i, self.d = p & 1, (p >> 1) & 1, (p >> 2) & 1, (p >> 3) & 1
        self.v, self.n = (p >> 6) & 1, (p >> 7) & 1

    def interrupt(self, vec, brk=False):
        ret = self.pc
        kind = "brk" if brk else "interrupt"
        self.push(ret >> 8, writer=ret, kind=kind)
        self.push(ret, writer=ret, kind=kind)
        self.push(self.flags(brk), writer=ret, kind=kind)
        self.i = 1
        self.interrupt_stack.append(1 if vec == 0xFFFA else 2)
        self.context_code = self.interrupt_stack[-1]
        self.pc = self.rd16(vec)
        return 7

    def nz(self, v):
        self.z = 1 if v == 0 else 0
        self.n = v >> 7
        return v

    def step(self):
        """Execute one instruction (or take a pending interrupt). Returns cycles."""
        if self.nmi_pending:
            self.nmi_pending = False
            self.in_nmi = True
            return self.interrupt(0xFFFA)
        if self.irq_pending and not self.i:
            return self.interrupt(0xFFFE)
        pc = self.pc
        self.insn_pc = pc
        op = self.peek(pc)
        if pc >= 0x8000:
            self.exec.add(self.key(pc))
        else:
            self.ram_exec.add(pc)
        info = OPS.get(op)
        if info is None:
            self.illegal.setdefault(pc if pc < 0x8000 else self.key(pc), op)
            raise Halt(f"unofficial/unknown opcode {op:02X} at ${pc:04X}")
        m, mode, size = info
        self.instructions += 1
        p1 = self.peek((pc + 1) & 0xFFFF)
        p2 = self.peek((pc + 2) & 0xFFFF)
        cyc = BASE[mode]
        ea = None
        if mode == "imm":
            ea = (pc + 1) & 0xFFFF
        elif mode == "zp":
            ea = p1
        elif mode == "zpx":
            ea = (p1 + self.x) & 0xFF
        elif mode == "zpy":
            ea = (p1 + self.y) & 0xFF
        elif mode == "abs":
            ea = p1 | p2 << 8
        elif mode in ("abx", "aby"):
            base = p1 | p2 << 8
            ea = (base + (self.x if mode == "abx" else self.y)) & 0xFFFF
            if self._crosses(base, ea) and m not in STORES and m not in RMW:
                cyc += 1
            elif m in STORES or m in RMW:
                cyc += 1
        elif mode == "izx":
            q = (p1 + self.x) & 0xFF
            ea = self.ram[q] | self.ram[(q + 1) & 0xFF] << 8
        elif mode == "izy":
            base = self.ram[p1] | self.ram[(p1 + 1) & 0xFF] << 8
            ea = (base + self.y) & 0xFFFF
            if self._crosses(base, ea) or m in STORES:
                cyc += 1
        self.pc = (pc + size) & 0xFFFF
        if m in RMW and mode != "acc":
            cyc += 2
        rdv = lambda: self.rd(ea)  # noqa: E731

        if m == "LDA": self.a = self.nz(rdv())
        elif m == "LDX": self.x = self.nz(rdv())
        elif m == "LDY": self.y = self.nz(rdv())
        elif m == "STA": self.wr(ea, self.a)
        elif m == "STX": self.wr(ea, self.x)
        elif m == "STY": self.wr(ea, self.y)
        elif m == "TAX": self.x = self.nz(self.a)
        elif m == "TAY": self.y = self.nz(self.a)
        elif m == "TXA": self.a = self.nz(self.x)
        elif m == "TYA": self.a = self.nz(self.y)
        elif m == "TSX": self.x = self.nz(self.sp)
        elif m == "TXS": self.sp = self.x
        elif m == "AND": self.a = self.nz(self.a & rdv())
        elif m == "ORA": self.a = self.nz(self.a | rdv())
        elif m == "EOR": self.a = self.nz(self.a ^ rdv())
        elif m in ("ADC", "SBC"):
            val = rdv()
            if m == "SBC":
                val ^= 0xFF
            t = self.a + val + self.c
            self.v = 1 if (~(self.a ^ val) & (self.a ^ t) & 0x80) else 0
            self.c = 1 if t > 0xFF else 0
            self.a = self.nz(t & 0xFF)
        elif m in ("CMP", "CPX", "CPY"):
            reg = {"CMP": self.a, "CPX": self.x, "CPY": self.y}[m]
            val = rdv()
            self.c = 1 if reg >= val else 0
            self.nz((reg - val) & 0xFF)
        elif m == "BIT":
            val = rdv()
            self.z = 1 if (self.a & val) == 0 else 0
            self.n, self.v = val >> 7, (val >> 6) & 1
        elif m in ("INC", "DEC"):
            val = (self.rd(ea) + (1 if m == "INC" else -1)) & 0xFF
            self.wr(ea, self.nz(val))
        elif m == "INX": self.x = self.nz((self.x + 1) & 0xFF)
        elif m == "INY": self.y = self.nz((self.y + 1) & 0xFF)
        elif m == "DEX": self.x = self.nz((self.x - 1) & 0xFF)
        elif m == "DEY": self.y = self.nz((self.y - 1) & 0xFF)
        elif m in ("ASL", "LSR", "ROL", "ROR"):
            val = self.a if mode == "acc" else self.rd(ea)
            if m == "ASL":
                self.c = val >> 7; val = (val << 1) & 0xFF
            elif m == "LSR":
                self.c = val & 1; val >>= 1
            elif m == "ROL":
                c = self.c; self.c = val >> 7; val = ((val << 1) | c) & 0xFF
            else:
                c = self.c; self.c = val & 1; val = (val >> 1) | (c << 7)
            self.nz(val)
            if mode == "acc": self.a = val
            else: self.wr(ea, val)
        elif mode == "rel":
            take = {"BPL": not self.n, "BMI": self.n, "BVC": not self.v, "BVS": self.v,
                    "BCC": not self.c, "BCS": self.c, "BNE": not self.z, "BEQ": self.z}[m]
            if take:
                off = p1 - 256 if p1 > 127 else p1
                dst = (self.pc + off) & 0xFFFF
                cyc += 1 + (1 if self._crosses(dst, self.pc) else 0)
                self.pc = dst
        elif m == "JMP":
            if mode == "abs":
                self.pc = p1 | p2 << 8
            else:
                ptr = p1 | p2 << 8
                lo = self.peek(ptr)
                hi = self.peek((ptr & 0xFF00) | ((ptr + 1) & 0xFF))  # NMOS page-wrap bug
                self.pc = lo | hi << 8
                if pc >= 0x8000 and self.pc >= 0x8000:
                    self.indirect.add((self.key(pc), self.key(self.pc)))
        elif m == "JSR":
            ret = (pc + 2) & 0xFFFF
            self.push(ret >> 8, writer=pc, kind="jsr")
            self.push(ret, writer=pc, kind="jsr")
            self.pc = p1 | p2 << 8
            cyc = 6
        elif m == "RTS":
            lo = self.pull(); hi = self.pull()
            self.pc = ((hi << 8 | lo) + 1) & 0xFFFF
            cyc = 6
        elif m == "RTI":
            self.set_flags(self.pull())
            lo = self.pull(); hi = self.pull()
            self.pc = hi << 8 | lo
            self.in_nmi = False
            if self.interrupt_stack:
                self.interrupt_stack.pop()
            self.context_code = self.interrupt_stack[-1] if self.interrupt_stack else 0
            cyc = 6
        elif m == "BRK":
            self.pc = (pc + 2) & 0xFFFF
            return self.interrupt(0xFFFE, brk=True)
        elif m == "PHA": self.push(self.a, writer=pc, kind="push"); cyc = 3
        elif m == "PHP": self.push(self.flags(True), writer=pc, kind="push"); cyc = 3
        elif m == "PLA": self.a = self.nz(self.pull()); cyc = 4
        elif m == "PLP": self.set_flags(self.pull()); cyc = 4
        elif m == "SEC": self.c = 1
        elif m == "CLC": self.c = 0
        elif m == "SEI": self.i = 1
        elif m == "CLI": self.i = 0
        elif m == "SED": self.d = 1
        elif m == "CLD": self.d = 0
        elif m == "CLV": self.v = 0
        elif m == "NOP": pass
        else:
            raise Halt(f"unimplemented documented opcode {m} at ${pc:04X}")
        if self.cycle_override is not None:
            forced = self.cycle_override(pc, op)
            if forced is not None:
                cyc = forced
        if self.zero_cost is not None and pc >= 0x8000 and self.zero_cost(pc, self.win[(pc >> 13) & 3]):
            return 0
        return cyc

    # ------------------------------------------------------------------ run
    def run_frames(self, frames, input_for_frame, stop_on_illegal=True):
        self.extra_cycles = 0
        end = self.frame + frames
        halted = None
        self.pad = input_for_frame(self.frame)
        try:
            while self.frame < end:
                cyc = self.step() + self.extra_cycles
                self.extra_cycles = 0
                if self.advance(cyc):
                    self.pad = input_for_frame(self.frame)
        except Halt as e:
            halted = str(e)
            if not stop_on_illegal:
                raise
        return halted


def parse_buttons(names):
    v = 0
    for n in names:
        v |= 1 << BUTTONS.index(n)
    return v


def parse_route(path):
    """NESRecomp-style route: lines '<frame> A+B+START+...' ('-' releases); '#' comments.
    Returns [(from_frame, to_frame, mask)]; each entry holds until the next entry."""
    ent = []
    for line in Path(path).read_text().splitlines():
        line = line.split("#", 1)[0].strip()
        if not line:
            continue
        frame, _, btn = line.partition(" ")
        mask = 0
        for name in btn.strip().split("+"):
            name = name.strip().upper()
            if name and name != "-":
                mask |= 1 << [b.upper() for b in BUTTONS].index(name)
        ent.append((int(frame), mask))
    ent.sort()
    return [(f, (ent[i + 1][0] - 1 if i + 1 < len(ent) else 10 ** 9), m) for i, (f, m) in enumerate(ent)]


def make_input(script_path, fuzz_seed, fuzz_every, route_path=None):
    sched = parse_route(route_path) if route_path else []
    if script_path:
        for e in json.loads(Path(script_path).read_text()):
            sched.append((int(e["from"]), int(e["to"]), parse_buttons(e["buttons"])))
    rng = random.Random(fuzz_seed) if fuzz_seed is not None else None
    state = {"until": -1, "val": 0}

    def fn(frame):
        for a, b, v in sched:
            if a <= frame <= b:
                return v
        if rng is not None:
            if frame >= state["until"]:
                state["until"] = frame + rng.randint(2, fuzz_every)
                r = rng.random()
                if r < 0.25:
                    state["val"] = 0
                elif r < 0.45:
                    state["val"] = parse_buttons(["Start"])
                else:
                    v = 0
                    for b in range(8):
                        if rng.random() < (0.5 if b in (0, 1, 3) else 0.18):
                            v |= 1 << b
                    state["val"] = v
            return state["val"]
        return 0
    return fn


def ranges(keys):
    out, prev, start = [], None, None
    for k in sorted(keys):
        if prev is None or k != prev + 1:
            if start is not None:
                out.append([start, prev])
            start = k
        prev = k
    if start is not None:
        out.append([start, prev])
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("rom", type=Path)
    ap.add_argument("--frames", type=int, default=3600)
    ap.add_argument("--input-script", help="JSON list of {from,to,buttons:[...]} frame ranges")
    ap.add_argument("--route", help="route file: '<frame> A+RIGHT+...' lines ('-' releases)")
    ap.add_argument("--fuzz", type=int, metavar="SEED", help="random button input from this seed")
    ap.add_argument("--fuzz-every", type=int, default=12, help="max frames between random input changes")
    ap.add_argument("--sprite0-line", type=int, default=30)
    ap.add_argument("--out", type=Path, required=True)
    a = ap.parse_args()
    raw = a.rom.read_bytes()
    if raw[:4] != b"NES\x1a":
        raise SystemExit("not an iNES file")
    start = 16 + (512 if raw[6] & 4 else 0)
    prg = raw[start:start + 16 * BANK]
    if len(prg) != 16 * BANK:
        raise SystemExit("unexpected PRG size (expects 16 x 8 KiB)")
    m = Machine(prg, a.sprite0_line)
    halted = m.run_frames(a.frames, make_input(a.input_script, a.fuzz, a.fuzz_every, a.route))
    log = {
        "format": "recca-exec-log-1",
        "rom_sha256": hashlib.sha256(raw).hexdigest(),
        "source": "headless_run.py (no PPU/APU; stubbed timing)",
        "frames": m.frame, "instructions": m.instructions, "halted": halted,
        "exec": ranges(m.exec), "read": ranges(m.reads - m.exec),
        "read_pc": sorted([r, p] for r, ps in m.read_pc.items() for p in ps),
        "indirect": sorted([s, d] for s, d in m.indirect),
        "ram_exec": sorted(m.ram_exec),
        "illegal": {hex(k): f"{v:02X}" for k, v in m.illegal.items()},
    }
    a.out.parent.mkdir(parents=True, exist_ok=True)
    a.out.write_text(json.dumps(log))
    print(f"frames {m.frame}, instructions {m.instructions}, executed opcode addresses {len(m.exec)}")
    print(f"halted: {halted}" if halted else "completed requested frames")
    print(f"RAM-executed addresses: {len(m.ram_exec)}; indirect jump pairs: {len(m.indirect)}")
    print("Runtime evidence for the exercised path only; stubs listed in the tool docstring.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
