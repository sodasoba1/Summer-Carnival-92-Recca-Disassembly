#!/usr/bin/env python3
"""Relocation test: the source must still assemble correctly when code and data move.

For every PRG bank, insert N padding bytes near its start, drop N bytes from an
unused area later in the bank, rebuild, and check that
  * every label between the two points moved by exactly N, and no other label moved;
  * the ROM equals the one recorded in tests/shift_hashes.tsv.
How the recorded ROMs were checked: docs/RELOCATION.md. After changing the source on purpose, run with --record.

    python3 tools/shift_test.py [--banks 8 15] [--shifts 1 3] [--record] [--keep DIR]
"""
import argparse
import hashlib
import re
import shutil
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from build import build
from extract import ROOT

HASHES = ROOT / "tests" / "shift_hashes.tsv"
# First address allowed to move, when it is not the start of the bank:
#   bank 7:  a sound command at the end of bank 6 has its operand at $A000-$A001
#   bank 14: samples must stay aligned, and RandomOffset reads $D000-$D10E as noise
FIXED = {7: 0xA002, 14: 0xD17C}
# Unused area (start address) that gives up N bytes, for shifts 1 and 3.
FILLER = {}  # read from tests/shift_fillers.tsv


def load_fillers() -> None:
    for line in (ROOT / "tests" / "shift_fillers.tsv").read_text().splitlines():
        if line and not line.startswith("#"):
            bank, shift, start, end = line.split("\t")
            FILLER[int(bank), int(shift)] = int(start, 16), int(end, 16)


def pad(lines: list[str], bank: int, n: int) -> None:
    if bank not in FIXED:
        at = next(i for i, l in enumerate(lines) if l and not l.startswith(";"))
        while at and lines[at - 1].startswith(";"):
            at -= 1
        lines.insert(at, f"        .res {n}, $EA")
        return
    if bank == 7:  # after the first pointer
        at = next(i for i, l in enumerate(lines) if l.strip().startswith(".addr"))
        first, rest = lines[at].split(".addr", 1)[1].split(",", 1) if "," in lines[at] else (lines[at].split(".addr")[1], "")
        lines[at:at + 1] = [f"        .addr {first.strip()}", f"        .res {n}, $EA"] + ([f"        .addr {rest.strip()}"] if rest else [])
        return
    at = next(i for i, l in enumerate(lines) if l.endswith(f"; ${FIXED[bank]:04X}") and ":" in l)
    while lines[at - 1].startswith(";"):
        at -= 1
    lines.insert(at, f"        .res {n}, $EA")


def trim(lines: list[str], start: int, end: int, n: int) -> bool:
    mark = f"; no reader found: ${start:04X}-${end:04X}"
    if mark not in lines:
        return False
    at = lines.index(mark) + 1
    data = []
    left = end - start + 1
    while left > 0:
        text = lines[at].split(";")[0].strip()
        size = 0
        if text.startswith(".byte"):
            size = text.count(",") + 1
        elif text.startswith(".res"):
            size = int(re.match(r"\.res (\d+)", text)[1])
        elif text.startswith(".incbin"):
            size = (ROOT / "assets" / re.search(r'"(.*?)"', text)[1]).stat().st_size
        elif text == "m_End":
            size = 1
        if size:
            data.append((at, size))
        left -= size
        at += 1
    while n:
        at, size = data.pop()
        text, cut = lines[at], min(n, size)
        if text.strip() == "m_End":
            lines[at] = ""
        elif ".byte" in text:
            lines[at] = "        .byte " + ",".join(text.split(".byte")[1].split(",")[:size - cut]) if size > cut else ""
        elif ".res" in text:
            lines[at] = text.replace(f".res {size}", f".res {size - cut}")
        else:
            lines[at] = text + f", 0, {size - cut}"
        n -= cut
    return True


def labels(path: Path) -> dict[tuple[str, str], int]:
    """(object file, label) -> address, from the ld65 debug file."""
    out = {}
    for line in path.read_text().splitlines():
        if line.startswith("sym") and "type=lab" in line:
            field = dict(kv.split("=", 1) for kv in line.split("\t")[1].split(","))
            if "val" in field:
                out[field["id"], field["name"].strip('"')] = int(field["val"], 16), field.get("seg")
    return out


def run_case(bank: int, n: int, base: dict, work: Path) -> tuple[str, str]:
    case = work / f"bank{bank:02}_n{n}"
    shutil.copytree(ROOT / "src", case / "src")
    files = [case / "src" / m for m in re.findall(r'\.include "(bank\d\d/.*?)"', (case / "src" / f"bank{bank:02}.asm").read_text())]
    start, end = FILLER[bank, n]
    first = FIXED.get(bank)
    done = padded = False
    for f in files:
        lines = f.read_text().split("\n")
        if not padded and (first is None or bank == 7 or any(l.endswith(f"; ${first:04X}") for l in lines)):
            pad(lines, bank, n)
            padded = True
        done = trim(lines, start, end, n) or done
        f.write_text("\n".join(lines))
    if not (done and padded):
        return "", "could not place the padding"
    rom = build(case / "src", case / "out")
    low = first if first else 0
    seg = None
    for key, (value, s) in base.items():
        if key[1] == ANCHOR[bank]:
            seg = s
    bad = []
    new = labels(case / "out" / "recca.dbg")
    if len(new) != len(base):
        return "", f"{len(new)} labels, expected {len(base)}"
    for (key, (old, s)), (key2, (now, _)) in zip(sorted(base.items(), key=lambda k: int(k[0][0])), sorted(new.items(), key=lambda k: int(k[0][0]))):
        want = old + n if s == seg and low <= old <= end - n else old
        if key[1] != key2[1] or (now != want and not (s == seg and old > end - n)):
            bad.append(f"{key[1]}: ${now:04X}, expected ${want:04X}")
    return hashlib.sha256(rom).hexdigest(), "; ".join(bad[:5])


ANCHOR = {}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--banks", type=int, nargs="+", default=list(range(16)))
    ap.add_argument("--shifts", type=int, nargs="+", default=[1, 3], choices=[1, 3])
    ap.add_argument("--record", action="store_true", help="store the resulting hashes")
    ap.add_argument("--keep", type=Path, help="keep the shifted builds in this directory")
    args = ap.parse_args()
    load_fillers()
    for b in range(16):
        for f in re.findall(r'\.include "(bank\d\d/.*?)"', (ROOT / "src" / f"bank{b:02}.asm").read_text()):
            m = re.search(r"^(\w+):", (ROOT / "src" / f).read_text(), re.M)
            if m:
                ANCHOR[b] = m[1]
                break
    known = {}
    if HASHES.exists():
        known = {(int(b), int(n)): h for b, n, h in (l.split("\t") for l in HASHES.read_text().splitlines() if l and l[0] != "#")}
    work = args.keep or Path(tempfile.mkdtemp(prefix="recca-shift-"))
    build(ROOT / "src", work / "base")
    base = labels(work / "base" / "recca.dbg")
    cases = [(b, n) for b in args.banks for n in args.shifts]
    failed = 0
    with ThreadPoolExecutor(4) as pool:
        for (b, n), (digest, error) in zip(cases, pool.map(lambda c: run_case(*c, base, work), cases)):
            if not error and not args.record and known.get((b, n)) != digest:
                error = "ROM differs from the recorded one"
            if args.record:
                known[b, n] = digest
            failed += bool(error)
            if error:
                print(f"bank {b:2} +{n}: FAIL {error}")
    if args.record:
        HASHES.write_text("# bank\tshift\tSHA-256 of the shifted ROM\n" + "".join(f"{b}\t{n}\t{h}\n" for (b, n), h in sorted(known.items())))
    if not args.keep:
        shutil.rmtree(work, ignore_errors=True)
    print(f"shift test: {len(cases) - failed}/{len(cases)} passed")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
