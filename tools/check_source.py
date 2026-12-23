#!/usr/bin/env python3
"""Find addresses that are not labels, without needing a ROM.

    python3 tools/check_source.py [SRC_DIR]

A pointer written as plain bytes assembles correctly until code moves. The hash
checks cannot see that, so this looks for the traces such a pointer leaves:
  * code or data right after RTS, JMP or RTI that no label reaches
  * a label that nothing refers to
  * a table that is loaded into a pointer but holds plain bytes
  * an indexed read whose base is a code label (the table itself has no name)
  * a ROM address written as a number
  * a map table or map header that points into another switchable bank
Data nobody reads is fine if a "; no reader found" comment precedes it.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
# Instructions that begin in the middle of a construct: the operand of a JSR in
# bank 10, and the branch that crosses from bank 14 into bank 15.
SPLIT = {("bank11/enemies_02.asm", "LDA #$70"), ("bank15/video.asm", "LDA PPUSTATUS")}
MAP_BANKS = range(0, 6)
ENDS = {"RTS", "JMP", "RTI"}
LOADS = r"LDA|LDX|LDY|ADC|SBC|CMP|AND|ORA|EOR"


class Line:
    def __init__(self, path: str, number: int, text: str, unread: bool):
        self.where, self.path, self.unread = f"src/{path}:{number}", path, unread
        self.code = text
        self.op = text.split()[0]
        self.is_code = re.fullmatch(r"[A-Z]{3}", self.op) is not None


def read(src: Path) -> tuple[dict[int, list], dict[str, tuple[int, int]]]:
    """Per bank the statements in order; per label its (bank, index of the next statement)."""
    banks: dict[int, list] = {}
    labels = {}
    for unit in sorted(src.glob("bank[01][0-9].asm")):
        bank = int(unit.stem[4:])
        body = banks[bank] = []
        for name in re.findall(r'^\s*\.include "(bank\d\d/.*?)"', unit.read_text(), re.M):
            unread = False
            for number, raw in enumerate((src / name).read_text().splitlines(), 1):
                if raw.startswith("; no reader found"):
                    unread = True
                text = raw.split(";")[0].strip()
                label = re.match(r"(@?\w+):\s*", text)
                if label:
                    body.append(None)
                    if label[1][0] != "@":
                        labels[label[1]] = bank, len(body)
                    text = text[label.end():]
                if text and not text.startswith(".assert"):
                    line = Line(name, number, text, unread)
                    body.append(line)
                    unread = unread and not line.is_code
                elif not raw.strip():
                    unread = False
    return banks, labels


def first(banks: dict, place: tuple[int, int]):
    bank, i = place
    body = banks[bank]
    while i < len(body) and body[i] is None:
        i += 1
    return body[i] if i < len(body) else None


def check(src: Path) -> list[str]:
    banks, labels = read(src)
    pointers = {p for body in banks.values() for l in body if l and l.is_code for p in re.findall(r"\((\w+)\)", l.code)}
    out = []
    for bank, body in banks.items():
        previous = None
        loads = {}  # (pointer, half) -> last store from a table, message if it holds plain bytes
        for i, line in enumerate(body):
            if line is None:
                previous = None
                continue
            say = lambda text: out.append(f"{line.where}: {text}: {line.code}")
            split = (line.path, line.code) in SPLIT
            if previous and not line.unread and not split:
                if line.is_code and (previous.op in ENDS or not previous.is_code):
                    say("code that no label reaches")
                elif not line.is_code and previous.op in ENDS and line.op[0] == ".":
                    say("data that no label reaches")
            previous = line
            if line.unread:
                continue
            if line.is_code:
                operand = line.code[3:].strip()
                if re.match(r"(#[<>])?\(?\$[89A-F][0-9A-F]{3}\b", operand):
                    say("address written as a number")
                read_ = re.fullmatch(rf"(?:{LOADS}) (?:a:)?([A-Z]\w*)([+-]\$?\w+)?,[XY]", line.code)
                if read_ and read_[1] in labels:
                    target = first(banks, labels[read_[1]])
                    if target and target.is_code:
                        say("table without its own label")
                store = re.fullmatch(r"ST[AXY] (\w+)(\+1)?", line.code)
                if store and store[1] in pointers:
                    for back in reversed(body[max(0, i - 5):i]):
                        if back is None or re.match(r"PLA|TXA|TYA|JSR|JMP|RTS", back.code):
                            break
                        load = re.match(r"LD[AXY] (?:a:)?([A-Z]\w*)\S*,[XY]$", back.code)
                        if load and load[1] in labels:
                            target = first(banks, labels[load[1]])
                            text = f"{line.where}: pointer taken from plain bytes: {load[1]}"
                            if target and target.op[0] == ".":
                                loads[store[1], store[2]] = i, text if target.op in (".byte", ".incbin") else ""
                                low, high = (loads.get((store[1], half), (-99, "")) for half in (None, "+1"))
                                if abs(low[0] - high[0]) < 12:
                                    out.extend(t for t in (low[1], high[1]) if t)
                        if back.code.startswith("LD"):
                            break
            elif line.op in (".addr", ".word"):
                if re.search(r"(?<![\w$])\$[89A-F][0-9A-F]{3}\b", line.code):
                    say("address written as a number")
            if bank in MAP_BANKS and line.op in (".addr", ".word", ".lobytes", ".hibytes"):
                for name in re.findall(r"\b[A-Z]\w+", line.code):
                    if name in labels and labels[name][0] not in (bank, 14, 15):
                        say(f"{name} is in bank {labels[name][0]}")
            if line.op == "map_header":
                home, *rest = [x.strip() for x in line.code.split(None, 1)[1].split(",")]
                for name in rest:
                    if name in labels and labels[name][0] not in (int(home), 8, 14, 15):
                        say(f"{name} is in bank {labels[name][0]}")
    for name, place in labels.items():
        line = first(banks, place)
        if re.search(r"_(Frames|Headers|States|StatesHi)$", name) and line and line.op in (".byte", ".incbin"):
            out.append(f"{line.where}: {name} should hold pointers")
    used = set()
    for path in sorted(src.glob("**/*.asm")):
        used.update(w for l in path.read_text().splitlines() for w in re.findall(r"\b[A-Z]\w+\b(?!:)", l.split(";")[0]))
    for name in sorted(labels.keys() - used):
        line = first(banks, labels[name])
        if line and not line.unread and not name.endswith("Entry"):  # jump table slots may be spare
            out.append(f"{line.where}: nothing refers to {name}")
    return out


def main() -> int:
    src = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "src"
    problems = check(src)
    print("\n".join(problems + [f"source check: {len(problems)} problem(s)" if problems else "source check: passed"]))
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
