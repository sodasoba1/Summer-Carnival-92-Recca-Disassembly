#!/usr/bin/env python3
"""Build the ROM without make (for example on Windows).

    python tools/build.py            extract assets if needed, assemble, link, compare
    CA65 / LD65                      environment variables, if cc65 is not on PATH
"""
import hashlib
import os
import subprocess
import sys
from pathlib import Path

from extract import ROOT, SHA256, main as extract

UNITS = ["header"] + [f"bank{b:02}" for b in range(16)] + ["chr"]


def build(src: Path, out: Path) -> bytes:
    """Assemble the tree at src into out/recca.nes and return the ROM."""
    out.mkdir(parents=True, exist_ok=True)
    ca65, ld65 = os.environ.get("CA65", "ca65"), os.environ.get("LD65", "ld65")
    for unit in UNITS:
        subprocess.run([ca65, "-g", "-I", str(ROOT / "include"), "-I", str(src),
                        "--bin-include-dir", str(ROOT / "assets"),
                        "-o", str(out / f"{unit}.o"), str(src / f"{unit}.asm")], check=True)
    subprocess.run([ld65, "-C", str(ROOT / "recca.cfg"), "-m", str(out / "recca.map"),
                    "-Ln", str(out / "recca.lbl"), "--dbgfile", str(out / "recca.dbg"),
                    "-o", str(out / "recca.nes")] + [str(out / f"{u}.o") for u in UNITS], check=True)
    return (out / "recca.nes").read_bytes()


def main() -> int:
    if not (ROOT / "assets" / "chr.bin").exists():
        sys.argv = sys.argv[:1]
        if extract():
            return 1
    try:
        digest = hashlib.sha256(build(ROOT / "src", ROOT / "build")).hexdigest()
    except FileNotFoundError as error:
        print(f"{error.filename or error}: not found. Install cc65 and put it on PATH, or set CA65 and LD65.", file=sys.stderr)
        return 1
    except subprocess.CalledProcessError as error:
        print(f"{error.cmd[0]} stopped with an error, see above.", file=sys.stderr)
        return 1
    same = digest == SHA256
    print(f"build/recca.nes: {'matches the original' if same else 'DIFFERS from the original'} ({digest})")
    return 0 if same else 1


if __name__ == "__main__":
    sys.exit(main())
