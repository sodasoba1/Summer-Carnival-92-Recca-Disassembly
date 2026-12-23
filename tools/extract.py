#!/usr/bin/env python3
"""Cut the binary assets listed in assets.tsv out of your own ROM dump.

    python3 tools/extract.py [original/Recca.nes]

Files that already exist are kept, so edited assets survive; --force rewrites them.
"""
import argparse
import hashlib
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SHA256 = "b4197f6d0bb517d5144bfe799e1c03c9ff07048b72884a4487821f1711a59d25"  # the ROM that is built
CONTENT = "86174a611f526c54e1b08fc102d0867e9f8d3edb564dfad845a12414216459ea"  # a dump without its 16-byte header


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("rom", nargs="?", type=Path, default=ROOT / "original" / "Recca.nes")
    ap.add_argument("--force", action="store_true", help="overwrite existing asset files")
    args = ap.parse_args()
    if not args.rom.is_file():
        print(f"ROM not found: {args.rom}\nPut your own dump of Recca there.", file=sys.stderr)
        return 1
    rom = args.rom.read_bytes()
    if hashlib.sha256(rom[16:]).hexdigest() != CONTENT:
        print(f"{args.rom} is not the expected dump: the bytes after the 16-byte header should have the SHA-256 {CONTENT}.", file=sys.stderr)
        return 1
    written, odd = 0, []
    for line in (ROOT / "assets.tsv").read_text(encoding="utf-8").splitlines():
        if not line or line.startswith("#"):
            continue
        name, offset, length = line.split("\t")
        out = ROOT / "assets" / name
        if out.exists() and not args.force:
            if out.stat().st_size != int(length):
                odd.append(name)
            continue
        out.parent.mkdir(parents=True, exist_ok=True)
        start = int(offset, 16)
        out.write_bytes(rom[start:start + int(length)])
        written += 1
    print(f"extracted {written} asset file(s)")
    if odd:
        print(f"kept, but not the size they have in the ROM: {', '.join(odd)}; --force replaces all assets")
    return 0


if __name__ == "__main__":
    sys.exit(main())
