#!/usr/bin/env python3
"""Write what a recompiled port needs to know about this source: addresses and names.

    python3 tools/export_port.py ADDRESSES HEADER NAMES

Needs a built ROM (python3 tools/build.py) and ca65. The files hold no code and no data of
the game, so a port can include them without including the game:

ADDRESSES   where the code is and where its jumps lead (kit/addresses.txt of Recca NX)
HEADER      addresses and object numbers as C++ constants, and the hashes of the ROM
NAMES       a C++ table of routine, script and object names, for logs and menus

A changed game works the same way: build it, then run this again.
"""
import argparse
import hashlib
import re
import subprocess
import sys
import tempfile
from pathlib import Path

from disasm6502 import OPS
from extract import ROOT
from watch_enemy import CONST

START = {**{b: 0x8000 for b in (0, 6, 8, 10, 12, 13)}, 14: 0xC000, 15: 0xE000}
MNEMONICS = {op[0] for op in OPS.values()}
LINE = re.compile(r"([0-9A-F]{6})r \d+\s+((?:(?:[0-9A-F]{2}|rr|xx) )+)\s*(?:@?\w+:)?\s*([A-Z]{3})\b\s*([^;]*)")
ENDS = ("JMP", "RTS", "RTI", "BRK")

# The fights in the order in which the game shows them first: label, stage of the menu, words.
FIGHTS = [("Boss1Arms", 1, "STAGE 1"), ("Boss3LaserWhip", 2, "STAGE 2"),
          ("Boss4Form1ClusterBomber", 3, "STAGE 3, FIRST BOSS"), ("Boss4Form2Turrets", 3, "STAGE 3, SECOND BOSS"),
          ("Boss2Gunship", 4, "STAGE 4, FIRST BOSS"), ("MiniBoss7Warper", 4, "STAGE 4, SIXTH BOSS"),
          ("MiniBoss8Beams", 4, "STAGE 4, EIGHTH BOSS"), ("MiniBoss9Rammer", 4, "STAGE 4, NINTH BOSS"),
          ("MiniBoss10Tentacles", 4, "STAGE 4, LAST BOSS"), ("MiniBoss6Cannon", 5, "AREA 1"),
          ("MiniBoss5Hatch", 6, "AREA 2"), ("FinalBoss", 11, "AREA 7, THE END OF THE GAME")]
SCRIPTS = ("bank08/stage_script.asm", "bank09/stage_script.asm", "bank15/boss_script.asm")
STAGES = [("Stage1_Part1", "Stage1_Part2"), ("Stage2_Script",), ("Stage3_Script", "Stage3_Common"), ("Stage4_Script",)] + [
    (f"Area{n}_Script",) + (("Stage3_Common",) if n == 3 else ()) for n in range(1, 8)]
PART_TICKS = 64  # a part of a stage for the practice lasts at least this long; a tick is mostly 8 frames


def base(bank: int) -> int:
    return START.get(bank, 0xA000)


class Source:
    def __init__(self, ca65: str):
        self.rom = (ROOT / "build" / "recca.nes").read_bytes()
        self.labels = self.read_labels()
        self.listing = {}  # bank -> lines of the listing
        self.script = []  # filled by commands()
        self.code = {}  # (bank, address) -> operand
        for bank in range(16):
            for m in self.list_bank(bank, ca65):
                self.code[bank, base(bank) + int(m[1], 16)] = m[4].strip()
        for bank, addr in list(self.code):  # code written as .byte where two banks meet
            name, _, size = self.op(bank, addr)
            addr += size
            end = base(bank) + 0x2000
            if name in ENDS or addr >= end or (bank, addr) in self.code:
                continue
            size = OPS.get(self.byte(bank, addr), ("", "", 0))[2]
            if size and (addr + size >= end or (bank, addr + size) in self.code):
                self.code[bank, addr] = ""

    def read_labels(self):
        text = (ROOT / "build" / "recca.dbg").read_text(encoding="utf-8")
        segments = {sid: int(n) for sid, n in re.findall(r'^seg\tid=(\d+),name="BANK(\d\d)"', text, re.M)}
        labels = {}
        for line in text.splitlines():
            if line.startswith("sym") and "type=lab" in line:
                field = dict(kv.split("=", 1) for kv in line.split("\t")[1].split(","))
                name = field["name"].strip('"')
                if field.get("seg") in segments and name[0] != "@":
                    labels[name] = (segments[field["seg"]], int(field["val"], 16))
        return labels

    def list_bank(self, bank, ca65):
        with tempfile.TemporaryDirectory() as tmp:
            subprocess.run([ca65, "-g", "-I", "include", "-I", "src", "--bin-include-dir", "assets", "-l", f"{tmp}/l",
                            "-o", f"{tmp}/o", f"src/bank{bank:02d}.asm"], cwd=ROOT, check=True)
            self.listing[bank] = Path(tmp, "l").read_text(encoding="utf-8").splitlines()
        for line in self.listing[bank]:
            m = LINE.match(line)
            if m and m[3] in MNEMONICS:
                yield m

    def byte(self, bank, addr):
        return self.rom[16 + bank * 0x2000 + addr - base(bank)]  # may run on into the next bank

    def word(self, bank, addr):
        return self.byte(bank, addr) | self.byte(bank, addr + 1) << 8

    def op(self, bank, addr):
        return OPS[self.byte(bank, addr)]


class Jumps:
    """Which routines an indirect jump can reach: those in the tables that its routine reads."""

    def __init__(self, source):
        self.source = source
        self.tables, self.uses, self.callers = {}, {}, {}
        taken = set()  # routines whose address is written as #<Name
        for path in sorted((ROOT / "src").glob("bank*/*.asm")):
            routine = table = None
            last = "RTS"
            for line in path.read_text(encoding="utf-8").splitlines():
                line = line.split(";")[0]
                m = re.match(r"([A-Za-z_]\w+):", line)
                if m:
                    if last not in ENDS:  # the code before it runs on into it
                        self.callers.setdefault(m[1], set()).add(routine)
                    routine = table = m[1]
                words = line.split()
                if not line[:1].isspace() or not words:
                    continue
                names = {w for w in re.findall(r"[A-Za-z_]\w+", line) if w in source.labels}
                last = words[0]
                if words[0] in MNEMONICS:
                    self.uses.setdefault(routine, set()).update(names)
                    if words[0] in ("JSR", "JMP"):
                        for name in names:
                            self.callers.setdefault(name, set()).add(routine)
                    if "#<" in line:
                        taken |= {n for n in names if source.labels[n] in source.code}
                else:
                    routines = {n for n in names if source.labels[n] in source.code}
                    if routines:
                        self.tables.setdefault(table, set()).update(routines)
        self.taken = taken.union(*(t for t in self.tables.values() if t & taken))
        self.names = {}
        for name, where in source.labels.items():
            self.names.setdefault(where[0], []).append((where[1], name))
        for names in self.names.values():
            names.sort()

    def routine(self, bank, addr):
        return [name for at, name in self.names[bank] if at <= addr][-1]

    def targets(self, bank, addr):
        name = self.routine(bank, addr)
        found = set()
        for routine in {name} if self.reads(name) else {name} | self.callers.get(name, set()):
            found |= self.reads(routine)
        return found or self.taken

    def reads(self, routine):
        return set().union(*(self.tables.get(t, set()) for t in self.uses.get(routine, ())), set())


def addresses(source) -> str:
    code = {(b, a): source.op(b, a) for b, a in source.code}
    ranges = []
    for bank, addr in sorted(code):
        size = code[bank, addr][2]
        if ranges and ranges[-1][0] == bank and ranges[-1][2] == addr:
            ranges[-1][2] = addr + size
        else:
            ranges.append([bank, addr, addr + size])
    lines = ["# Where the code is in the PRG ROM: addresses only, no code and no data.",
             "# Written by tools/export_port.py of the disassembly.",
             "# rom HASH                    SHA-256 of the ROM without its 16-byte header",
             "# code BANK FIRST END          a run of instructions; END is the address after it",
             "# far BANK FROM BANK           the jump or call at FROM goes to another switchable bank",
             "# jump BANK FROM TARGETS       where the indirect jump at FROM can go, as BANK:ADDRESS",
             "# info NAME NUMBERS            for the port's GameInfo, all in hexadecimal",
             f"rom {hashlib.sha256(source.rom[16:]).hexdigest()}"]
    lines += [f"code {b} {first:X} {end:X}" for b, first, end in ranges]
    jumps = Jumps(source)
    for (bank, addr), (name, mode, _) in sorted(code.items()):
        operand = source.code[bank, addr]
        if name in ("JSR", "JMP") and mode == "abs" and source.word(bank, addr + 1) < 0xC000:
            target = source.labels[operand][0] if operand in source.labels else bank
            if target != bank:
                lines.append(f"far {bank} {addr:X} {target}")
        elif mode == "ind":
            targets = sorted(source.labels[n] for n in jumps.targets(bank, addr))
            lines.append(f"jump {bank} {addr:X} " + " ".join(f"{b}:{a:X}" for b, a in targets))
    lines += [f"info {name} " + " ".join(f"{n:X}" for n in numbers) for name, numbers in game_info(source)]
    return "\n".join(lines) + "\n"


def commands(source):
    """The commands of the stage scripts, which run from bank 8 into bank 9: address, name, operand."""
    if not source.script:
        for bank in (8, 9):
            for line in source.listing[bank]:
                m = re.match(r"([0-9A-F]{6})r \d+\s+(?:(?:[0-9A-F]{2}|rr|xx) )*\s*(s_\w+)\s*([^;]*)", line)
                if m:
                    source.script.append((base(bank) + int(m[1], 16), m[2], m[3].strip()))
    return source.script


def fight_script(source, name: str, stage: int) -> int:
    """Where the first script of the stage starts a fight."""
    first = source.labels[STAGES[stage - 1][0]][1]
    return next(at for at, _, operand in commands(source) if at >= first and operand == "Fight_" + name)


def enemy_number(name: str) -> int:
    name = re.sub(r"(?<=[a-z0-9])(?=[A-Z])", "_", name).upper()
    return CONST["ENEMY_" + name]


def stage_parts(source):
    """Places in the stages from which one can practise: number of the stage, address, first enemy."""
    for number, scripts in enumerate(STAGES, 1):
        ticks, depth = 0, 0
        loops = []
        found = []
        for script in scripts:
            first = source.labels[script][1]
            later = [a for n, (b, a) in source.labels.items() if b in (8, 9) and a > first and (b, a) not in source.code]
            end = min(later, default=0xC000)
            for at, name, operand in commands(source):
                if not first <= at < end:
                    continue
                spawn = name.startswith("s_Spawn_")
                fight = operand.startswith("Fight_")
                if depth == 0 and (fight or spawn and ticks >= PART_TICKS):
                    found.append((number, at, enemy_number(operand[6:] if fight else name[8:])))
                    ticks = 0
                if name == "s_Wait":
                    ticks += int(operand)
                elif name == "s_LoopStart":
                    loops.append((ticks, int(operand)))
                    depth += 1
                elif name == "s_LoopEnd" and loops:
                    before, times = loops.pop()
                    ticks = before + (ticks - before) * times
                    depth -= 1
                ticks += 1 if spawn or name == "s_Nop" else 0
        yield from found


def words(name: str) -> str:
    return re.sub(r"(?<=[a-z0-9])(?=[A-Z])|_", " ", name).upper()


def intro_end(source) -> int:
    """The first jump to FadeOut in Intro_Run."""
    bank, first = source.labels["Intro_Run"]
    return min(a for b, a in source.code if b == bank and a > first and source.code[b, a] == "FadeOut")


def prg_offset(source, label: str) -> int:
    bank, addr = source.labels[label]
    return bank * 0x2000 + addr - base(bank)


def game_info(source):
    """Name and numbers of each entry in the port's GameInfo."""
    wait = source.labels["WaitFrame"][1]
    yield "wait_frame", [wait, wait_end(source)]
    yield "intro_end", [intro_end(source)]
    yield "logo_screen", [source.labels["Unused_Intro"][1]]
    yield "formations", [8 * 0x2000 + at - 0x8000 for at in list(formations(source))[:2]]
    yield "hitboxes", [prg_offset(source, n) for n in ("Enemy_HalfWidth", "Enemy_HalfHeight", "Bullet_HalfWidth", "Bullet_HalfHeight")]
    yield "fights", [fight_script(source, name, stage) for name, stage, _ in FIGHTS]
    for part in stage_parts(source):
        yield "part", list(part)


def header(source) -> str:
    lines = ["// Written by tools/export_port.py of the disassembly.  Do not edit.",
             "// Numbers in the game's program, by the names that the disassembly uses.",
             "#ifndef RECCA_RUNTIME_GAME_ADDRESSES_HPP", "#define RECCA_RUNTIME_GAME_ADDRESSES_HPP", "",
             "#include <cstddef>", "#include <cstdint>", "", "namespace recca::game {", "", "// Work RAM."]
    ram = (ROOT / "include" / "ram.inc").read_text(encoding="utf-8")
    for name in RAM:
        value = re.search(rf"^{name}\s*= \$(\w+)", ram, re.M)[1]
        lines.append(f"constexpr std::size_t k{name.title().replace('_', '')} = 0x{int(value, 16):04X}u;")
    lines += ["", "// The fights of the boss practice; GameInfo has the places of their scripts.",
              "struct Fight {", "    int stage;", "    std::uint8_t enemy;", "    const char* name;", "    const char* place;",
              "};", "constexpr Fight kFights[] = {"]
    for name, stage, place in FIGHTS:
        title = words(re.sub(r"^(Mini)?Boss\d+", "", name)).replace("FORM1 ", "").replace("FORM2 ", "")
        lines.append(f'    {{{stage}, 0x{enemy_number(name):02X}u, "{title}", "FROM {place}"}},')
    lines += ["};", "", "// Numbers of sound effects, without their priority."]
    for name, value in CONST.items():
        if name.startswith("SFX_") and "UNUSED" not in name:
            lines.append(f"constexpr std::uint8_t k{name.title().replace('_', '')} = 0x{value & 0x3F:02X}u;")
    lines += ["", "} // namespace recca::game", "", "#endif // RECCA_RUNTIME_GAME_ADDRESSES_HPP", ""]
    return "\n".join(lines)


RAM = ("snd_request_music", "snd_request_sfx", "game_frame", "paused", "stage_scroll", "script_ptr", "script_running",
       "script_wait", "game_active", "main_weapon", "main_weapon_level", "option_type", "charge", "ship_flags", "ship_timer", "ship_type",
       "ship_x", "ship_y", "shot_flags", "shot_type", "shot_x", "shot_y", "enemy_flags", "enemy_type", "enemy_x", "enemy_y",
       "enemy_hp", "enemy_state", "enemy_vx", "enemy_angle", "enemy_frame", "bullet_flags", "bullet_type", "bullet_x", "bullet_y", "start_stage", "lives", "demo_state")


def wait_end(source) -> int:
    """The loop at the start of WaitFrame ends with a branch back to it."""
    bank, addr = source.labels["WaitFrame"]
    while True:
        name, mode, size = source.op(bank, addr)
        if mode == "rel" and source.byte(bank, addr + 1) >= 0x80:
            return addr + 1
        addr += size


def formations(source):
    """The commands that create the first enemies of stage 1."""
    first = source.labels["Stage1_Part1"][1]
    return (at - 1 for at, name, _ in commands(source) if at >= first and name.startswith("s_Spawn_"))


def names_file(source) -> str:
    keep = {}
    scripts = set()
    for path in SCRIPTS:
        text = (ROOT / "src" / path).read_text(encoding="utf-8")
        scripts |= set(re.findall(r"^([A-Z]\w+):", text, re.M))
    for name, where in source.labels.items():
        if where in source.code or name in scripts:
            if where not in keep or len(name) < len(keep[where]):
                keep[where] = name
    lines = ["// Written by tools/export_port.py of the disassembly.  Do not edit.", '#include "runtime/game_info.hpp"', "",
             "namespace recca {", "", "extern const GameLabel kGameLabels[] = {"]
    lines += [f'    {{{bank}u, 0x{addr:04X}u, "{name}"}},' for (bank, addr), name in sorted(keep.items())]
    lines += ["};", f"extern const std::size_t kGameLabelCount = {len(keep)}u;", "", "extern const ObjectName kEnemyNames[] = {"]
    lines += [f'    {{0x{v:02X}u, "{k[6:].replace("_", " ")}"}},' for k, v in CONST.items() if k.startswith("ENEMY_") and
              k not in ("ENEMY_SLOTS", "ENEMY_SCROLLS")]
    lines += ["};", "extern const std::size_t kEnemyNameCount = sizeof(kEnemyNames) / sizeof(kEnemyNames[0]);", "",
              "// What the prebuilt program knows about the original game; see game_info.hpp.",
              "extern const char kOriginalGameInfo[] ="]
    info = [f"rom {hashlib.sha256(source.rom[16:]).hexdigest()}"]
    info += [f"info {name} " + " ".join(f"{n:X}" for n in numbers) for name, numbers in game_info(source)]
    lines += [f'    "{line}\\n"' for line in info]
    lines[-1] += ";"
    lines += ["", "} // namespace recca", ""]
    return "\n".join(lines)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("files", nargs=3, type=Path, metavar="FILE")
    ap.add_argument("--ca65", default="ca65")
    args = ap.parse_args()
    source = Source(args.ca65)
    for path, make in zip(args.files, (addresses, header, names_file)):
        path.write_text(make(source), encoding="utf-8", newline="\n")
        print(f"wrote {path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
