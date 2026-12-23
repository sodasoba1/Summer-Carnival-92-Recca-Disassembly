#!/usr/bin/env python3
"""Create one enemy or boss in the headless CPU core and print what it does, frame by frame.

    python3 tools/watch_enemy.py HeavyRocketer
    python3 tools/watch_enemy.py Phantom --column 8 --y 96 --frames 400
    python3 tools/watch_enemy.py Boss1Arms --frames 1500 --hurt 500

Uses build/recca.nes and its label file, so it shows your changes. NAME is the part
after s_Spawn_ in include/script.inc. The ship cannot be hit and does not move.
Frames count from the moment the enemy appears. Lines show
  * the routine of the enemy that starts to run (its phase)
  * new bullets and enemies, with position and speed in pixels per frame
  * --track: position, frame and variables of the enemy whenever its speed changes
There is no picture and no sound; timing is that of tools/headless_run.py.
"""
import argparse
import re
import sys
from pathlib import Path

from extract import ROOT
from headless_run import Halt, Machine

START = 1000  # frame of the test run in which a game is under way
SCRIPT = 0x6000  # the test script lies in cartridge RAM


def constants(path: Path) -> dict[str, int]:
    out = {}
    for name, value in re.findall(r"^(\w+)\s*= (\$[0-9A-F]+|\d+)\b", path.read_text(), re.M):
        out[name] = int(value[1:], 16) if value[0] == "$" else int(value)
    return out


RAM = constants(ROOT / "include" / "ram.inc")
CONST = constants(ROOT / "include" / "constants.inc")
ENEMIES = {v: k[6:] for k, v in reversed(CONST.items()) if k.startswith("ENEMY_") and k != "ENEMY_SLOTS"}
BULLETS = {v: k[7:] for k, v in reversed(CONST.items()) if k.startswith("BULLET_") and k != "BULLET_SLOTS"}


def commands() -> dict[str, tuple[int, list[str]]]:
    """s_Spawn_ macros: name -> (command byte, operand names)."""
    text = (ROOT / "include" / "script.inc").read_text()
    found = re.findall(r"^\.macro s_Spawn_(\w+)([^\n]*)\n\s+\.byte \$([0-9A-F]{2})", text, re.M)
    return {name: (int(code, 16), [a.strip() for a in args.split(",") if a.strip()]) for name, args, code in found}


def labels() -> dict[int, dict[int, str]]:
    """CPU address -> label, per 8 KiB PRG bank, from the debug file."""
    segments, out = {}, {}
    text = (ROOT / "build" / "recca.dbg").read_text()
    for sid, name in re.findall(r'^seg\tid=(\d+),name="BANK(\d\d)"', text, re.M):
        segments[sid] = int(name)
    for line in text.splitlines():
        if line.startswith("sym") and "type=lab" in line:
            field = dict(kv.split("=", 1) for kv in line.split("\t")[1].split(","))
            name = field["name"].strip('"')
            if field.get("seg") in segments and name[0] != "@":
                out.setdefault(segments[field["seg"]], {})[int(field["val"], 16)] = name
    return out


class Watch:
    def __init__(self, rom: bytes):
        self.m = Machine(rom[16:16 + 0x20000])
        self.pads = lambda frame: 0x01 if 700 <= frame < 710 else 0
        self.labels = labels()

    def get(self, name: str, slot: int = 0) -> int:
        return self.m.ram[RAM[name] + slot]

    def put(self, name: str, value: int, slot: int = 0) -> None:
        self.m.ram[RAM[name] + slot] = value & 0xFF

    def signed(self, name: str, slot: int) -> float:
        value = self.get(name, slot) * 256 + self.get(name + "_frac", slot)
        return (value - 65536 if value > 32767 else value) / 256

    def start(self, code: list[int], ship: tuple[int, int]) -> None:
        halted = self.m.run_frames(START, self.pads)
        if halted or not self.get("game_active"):
            sys.exit(f"the game did not start: {halted}")
        for slot in range(32):
            self.put("enemy_flags", 0, slot)
            self.put("bullet_flags", 0, slot)
        script = code + [CONST_WAIT, 0xFF, CONST_JUMP, (SCRIPT + len(code)) & 0xFF, SCRIPT >> 8]
        self.m.sram[:len(script)] = bytes(script)
        self.put("script_ptr", SCRIPT & 0xFF)
        self.put("script_ptr", SCRIPT >> 8, 1)
        for name in ("script_sp", "script_wait", "scroll_speed", "scroll_effect"):
            self.put(name, 0)
        self.put("script_running", 1)
        self.ship = ship

    def frame(self, seen) -> None:
        """Run one frame and pass every label that is reached to seen(bank, name, x)."""
        self.put("ship_flags", self.get("ship_flags") | 0x40)
        self.put("ship_timer", 0x7F)
        self.put("ship_x", self.ship[0])
        self.put("ship_y", self.ship[1])
        m, end = self.m, self.m.frame + 1
        while m.frame < end:
            pc = m.pc
            if pc >= 0x8000:
                bank = m.win[(pc - 0x8000) >> 13]
                name = self.labels.get(bank, {}).get(pc)
                if name:
                    seen(bank, name, m.x)
            cycles = m.step() + m.extra_cycles
            m.extra_cycles = 0
            m.advance(cycles)


CONST_WAIT, CONST_TOGGLE, CONST_JUMP = 0x67, 0x72, 0x7A  # s_Wait, s_ToggleRun, s_Jump


def watch(name: str, frames: int, column: int, y: int, ship: tuple[int, int], hurt: int = 0,
          track: bool = False, rom: Path = ROOT / "build" / "recca.nes") -> list[tuple[int, str]]:
    table = commands()
    if name not in table:
        sys.exit(f"unknown enemy {name}; known: {' '.join(sorted(table))}")
    code, args = table[name]
    mask = 0x8000 >> column
    values = {"columns": [mask & 0xFF, mask >> 8]}
    values.update(xpos=[128], row=[96], delay=[0x40], time=[80])
    script = [code]
    for arg in args:
        script += values.get(arg, [y if arg == "ypos" else 128])
    if "Boss" in name:
        script.append(CONST_TOGGLE)  # fights halt the script; some bosses wait for that
    w = Watch(rom.read_bytes())
    w.start(script, ship)
    log: list[tuple[int, str]] = []
    phase: dict[tuple[int, str], int] = {}
    first = None
    old_enemy = old_bullet = [(0, 0)] * 32
    speed: dict[int, tuple] = {}
    current = 0

    def seen(bank, label, x):
        # a phase starts when a routine of this enemy runs that did not run for a while
        if bank in (10, 11) and x < 32 and label.startswith(name + "_") and not label.endswith(("_Return", "_NextState", "_Update")):
            if current - phase.get((x, label), -99) > 20:
                log.append((current, f"slot {x:2}: {label}"))
            phase[x, label] = current

    for tick in range(frames + 16):
        current = tick - first if first is not None else -1
        if hurt and current == hurt:
            w.put("enemy_hp", 1)
            log.append((current, "--- set to 1 hit point"))
        try:
            w.frame(seen)
        except Halt as stop:
            log.append((current, f"CPU stopped: {stop}"))
            break
        enemy = [(w.get("enemy_flags", s) >> 7, w.get("enemy_type", s)) for s in range(32)]
        bullet = [(w.get("bullet_flags", s) >> 7, w.get("bullet_type", s)) for s in range(32)]
        if first is None and any(a for a, _ in enemy):
            first = tick
        current = tick - first if first is not None else -1
        for kind, new, old, names in (("enemy", enemy, old_enemy, ENEMIES), ("bullet", bullet, old_bullet, BULLETS)):
            for s in range(32):
                if new[s][0] and (not old[s][0] or new[s][1] != old[s][1]):
                    text = (f"new {kind} {names.get(new[s][1], hex(new[s][1]))} in slot {s}, x {w.get(kind + '_x', s)}, "
                            f"y {w.get(kind + '_y', s)}, speed {w.signed(kind + '_vx', s):+.2f} {w.signed(kind + '_vy', s):+.2f}")
                    if kind == "enemy":
                        text += f", hp {w.get('enemy_hp', s)}"
                    log.append((current, text))
                elif kind == "enemy" and old[s][0] and not new[s][0]:
                    log.append((current, f"slot {s:2} is gone"))
        if track:
            for s in range(32):
                now = (w.get("enemy_vx", s), w.get("enemy_vy", s), w.get("enemy_state", s))
                if enemy[s][0] and speed.get(s) != now:
                    speed[s] = now
                    log.append((current, f"slot {s:2}: x {w.get('enemy_x', s)}, y {w.get('enemy_y', s)}, speed {w.signed('enemy_vx', s):+.2f} "
                                         f"{w.signed('enemy_vy', s):+.2f}, frame {w.get('enemy_frame', s)}, angle {w.get('enemy_angle', s)}, "
                                         f"var {w.get('enemy_var', s)}, anim {w.get('enemy_anim', s)}, hp {w.get('enemy_hp', s)}"))
        old_enemy, old_bullet = enemy, bullet
        if current >= frames or (first is not None and not any(a for a, _ in enemy)):
            break
    return log


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("name")
    ap.add_argument("--frames", type=int, default=600)
    ap.add_argument("--column", type=int, default=4, help="0 (left or top) to 15, for enemies placed by a mask")
    ap.add_argument("--y", type=int, default=96, help="row, for enemies placed by the script")
    ap.add_argument("--ship", type=int, nargs=2, default=(128, 176), metavar=("X", "Y"))
    ap.add_argument("--hurt", type=int, default=0, metavar="FRAME", help="leave slot 0 one hit point in that frame")
    ap.add_argument("--track", action="store_true")
    args = ap.parse_args()
    for frame, text in watch(args.name, args.frames, args.column, args.y, tuple(args.ship), args.hurt, args.track):
        print(f"{frame:5}  {text}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
