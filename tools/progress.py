#!/usr/bin/env python3
"""Measure how much of the ROM the source explains, and show it as a table.

    python3 tools/progress.py            print the table; needs a build
    python3 tools/progress.py --write    put it into README.md as well

Every byte of the program ROM counts as one of: code, data, or a leftover, which is
a block marked "; no reader found" because nothing in the game uses it.  A name counts
unless it is only an address, like Sub_8000; those of leftovers are not counted.
"""
import hashlib
import re
import sys
from pathlib import Path

from extract import ROOT, SHA256

BANKS, BANK = 16, 0x2000
BEGIN, END = "<!-- progress: tools/progress.py --write -->\n", "<!-- end of progress -->"
MARK = re.compile(r"; no reader found: \$([0-9A-F]{4})-\$([0-9A-F]{4})")
LABEL = re.compile(r"^([A-Za-z_]\w*):", re.M)
PLACEHOLDER = re.compile(r"(?i)(sub|loc|code|data|func|label|unk|unknown|byte|word|off|tbl|l)_?[0-9a-f]{4,}")


def records(text: str, kind: str):
    for line in text.splitlines():
        if line.startswith(kind + "\t"):
            yield dict(re.findall(r'(\w+)=("[^"]*"|[^,]+)', line.split("\t", 1)[1]))


def code_bytes(debug: str) -> list[bytearray]:
    """Per bank, 1 for each byte that an instruction in the source makes."""
    banks = {s["id"]: int(s["name"][5:7]) for s in records(debug, "seg")
             if s["name"].startswith('"BANK')}
    spans = {s["id"]: s for s in records(debug, "span")}
    files = {f["id"]: Path(f["name"].strip('"')) for f in records(debug, "file")}
    lines: dict[str, list[str]] = {}
    result = [bytearray(BANK) for _ in range(BANKS)]
    for record in records(debug, "line"):
        path = files[record["file"]]
        if "span" not in record or path.suffix not in (".asm", ".inc"):
            continue
        # The name may be relative, or from the folder that this was built in.
        text = lines.setdefault(record["file"], read_source(path))
        statement = re.sub(r"^\s*@?\w+:\s*", "", text[int(record["line"]) - 1]).split()
        if not statement or not re.fullmatch(r"[A-Z]{3}", statement[0]):
            continue
        for number in record["span"].split("+"):
            span = spans[number]
            if span["seg"] in banks:
                start, size = int(span["start"]), int(span["size"])
                result[banks[span["seg"]]][start:start + size] = b"\1" * size
    return result


def read_source(path: Path) -> list[str]:
    path = path if path.is_absolute() else ROOT / path
    return path.read_text(encoding="utf-8").splitlines()


def leftover_bytes() -> list[bytearray]:
    result = [bytearray(BANK) for _ in range(BANKS)]
    for path in sorted((ROOT / "src").glob("bank*/*.asm")):
        for first, last in MARK.findall(path.read_text(encoding="utf-8")):
            start, end = int(first, 16) % BANK, int(last, 16) % BANK + 1
            result[int(path.parent.name[4:])][start:end] = b"\1" * (end - start)
    return result


def table() -> str:
    rom = (ROOT / "build" / "recca.nes").read_bytes()
    same = hashlib.sha256(rom).hexdigest() == SHA256
    if not same:
        raise SystemExit("build/recca.nes differs from the original: the numbers are for the original only.")
    code = code_bytes((ROOT / "build" / "recca.dbg").read_text(encoding="utf-8"))
    left = leftover_bytes()
    total = BANKS * BANK
    unused = sum(map(sum, left))
    program = sum(c and not l for bank in range(BANKS) for c, l in zip(code[bank], left[bank]))
    data = total - unused - program
    labels = [name for path in sorted((ROOT / "src").glob("bank*/*.asm"))
              for name in LABEL.findall(path.read_text(encoding="utf-8"))
              if not name.startswith("Unused_")]
    named = sum(not PLACEHOLDER.fullmatch(name) for name in labels)

    def percent(part: int, whole: int) -> str:
        return f"{int(part * 10000 / whole) / 100:.2f}%"  # never rounded up to 100

    rows = [
        ("**NES ROM, byte for byte**", percent(len(rom), len(rom)), f"{len(rom):,} of {len(rom):,} bytes"),
        ("**Routines and tables named**", percent(named, len(labels)), f"{named:,} of {len(labels):,}"),
    ]
    parts = [
        ("Code", program, "commented instructions"),
        ("Data", data, "music, scripts, maps, sprites, tables"),
        ("Never used by the game", unused, "[leftovers](docs/LEFTOVERS.md), kept so that the ROM matches"),
    ]
    return "\n".join(
        ["| Progress | | |", "|---|---:|---|"] + [f"| {a} | **{b}** | {c} |" for a, b, c in rows]
        + ["", "| What the program ROM holds | | Bytes | |", "|---|---:|---:|---|"]
        + [f"| {name} | {size * 100 / total:.2f}% | {size:,} | {what} |" for name, size, what in parts]
    ) + "\n"


def main() -> int:
    try:
        text = table()
    except FileNotFoundError as error:
        print(f"{error.filename}: not found. Run tools/build.py first.", file=sys.stderr)
        return 1
    print(text, end="")
    if "--write" in sys.argv[1:]:
        readme = ROOT / "README.md"
        old = readme.read_text(encoding="utf-8")
        before, rest = old.split(BEGIN)
        readme.write_text(before + BEGIN + text + "\n" + END + rest.split(END, 1)[1], encoding="utf-8", newline="\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
