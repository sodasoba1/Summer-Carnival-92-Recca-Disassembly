#!/usr/bin/env python3
"""Play the start of stage 1 in the headless CPU core and check that the game reacts.

    python3 tools/smoke_test.py [ROM]

Useful after changing the code: it catches crashes and broken input, pause, firing
or clock handling. It does not check picture or sound.
"""
import re
import sys
import tempfile
from pathlib import Path

from extract import ROOT
from headless_run import Machine, make_input

RAM = {n: int(a, 16) for n, a in re.findall(r"^(\w+)\s*= \$([0-9A-F]{4})\s*;", (ROOT / "include" / "ram.inc").read_text(), re.M)}
ROUTE = "700 A\n710 -\n1000 RIGHT\n1020 -\n1022 START\n1027 -\n1052 START\n1057 -\n1080 B\n1086 -\n"


def main() -> int:
    rom = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "build" / "recca.nes"
    with tempfile.NamedTemporaryFile("w", suffix=".txt", delete=False) as f:
        f.write(ROUTE)
    pads = make_input(None, None, 12, f.name)
    machine = Machine(rom.read_bytes()[16:16 + 0x20000])
    seen = {}
    halted = None
    for frame in range(1090):
        halted = machine.run_frames(1, pads)
        if halted:
            break
        if frame in (995, 1015, 1035, 1048, 1085):
            seen[frame] = {n: list(machine.ram[a:a + 16]) for n, a in RAM.items() if a < 0x800}
    Path(f.name).unlink()
    if halted:
        print(f"smoke test: FAIL, CPU stopped in frame {machine.frame}: {halted}")
        return 1
    v = lambda frame, name: seen[frame][name][0]
    checks = {
        "a run has started": v(995, "game_active") == 1,
        "right moves the ship": v(1015, "ship_x") > v(995, "ship_x"),
        "start pauses": v(1035, "paused") == 1 and v(1035, "game_frame") == v(1048, "game_frame"),
        "start resumes": v(1085, "paused") == 0 and v(1085, "game_frame") != v(1048, "game_frame"),
        "B fires": v(1085, "bomb_timer") > 0 or any(s & 0x80 for s in seen[1085]["shot_flags"]),
        "the clock runs": seen[1085]["clock"][:6] > seen[995]["clock"][:6],
    }
    for text, ok in checks.items():
        if not ok:
            print(f"FAIL: {text}")
    print(f"smoke test: {sum(checks.values())}/{len(checks)} passed")
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    sys.exit(main())
