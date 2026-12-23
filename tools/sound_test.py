#!/usr/bin/env python3
"""Check docs/SOUND.md: play every sound twice and compare.

    python3 tools/sound_test.py [--frames N] [SOUND ...]

Once with Sound_Update itself in the headless CPU core, once with the small player below,
which knows the stream format only from docs/SOUND.md. Compared each frame, for pulse 1,
pulse 2, triangle and noise: volume, duty, period and the start of a note. DPCM is not.
SOUND is a number in hex; the default is all of them. Needs a built ROM.
"""
import argparse
import re
import sys

from extract import ROOT
from headless_run import Machine
from watch_enemy import labels

REST = 0x54


class Rom:
    """The ROM as Sound_Update sees it: banks 6, 7, 14 and 15."""

    def __init__(self):
        self.prg = (ROOT / "build" / "recca.nes").read_bytes()[16:0x20010]
        self.names = {name: addr for table in labels().values() for addr, name in table.items()}

    def byte(self, addr):
        return self.prg[(6, 7, 14, 15)[(addr - 0x8000) >> 13] * 0x2000 + (addr & 0x1FFF)]

    def word(self, addr):
        return self.byte(addr) | self.byte(addr + 1) << 8

    def table(self, name, index):
        return self.byte(self.names[name] + index)


class Game(Machine):
    """Sound_Update in the CPU core, with a log of its APU writes."""

    def __init__(self, rom, sound):
        super().__init__(rom.prg)
        self.rom, self.log = rom, {}
        for register in (6, 7):
            self.mapper_write(0x8000, register)
            self.mapper_write(0x8001, register)
        self.i = 1
        self.call("Sound_Init")
        ram = (ROOT / "include" / "ram.inc").read_text(encoding="utf-8")
        self.ram[int(re.search(r"^snd_request_music\s*= \$(\w+)", ram, re.M)[1], 16)] = sound

    def io_write(self, addr, value):
        self.log[addr] = value

    def call(self, name):
        self.sp = 0xFD
        self.push(0x5F)
        self.push(0xFF)  # returns to $6000
        self.pc = self.rom.names[name]
        while self.pc != 0x6000:
            self.step()
            self.extra_cycles = 0

    def play(self):
        self.log = {}
        self.call("Sound_Update")
        return self.log


class Stream:
    def __init__(self, number, pointer):
        self.number, self.pointer, self.on = number, pointer, bool(pointer)
        self.timer = self.duty = self.transpose = self.group = 0
        self.note, self.new = REST, False
        self.stack = []
        self.envelopes, self.vibratos = [0] * 4, [0] * 2
        self.envelope_phase = self.vibrato_phase = 0


class Player:
    """The format as docs/SOUND.md describes it."""

    def __init__(self, rom, sound):
        self.rom, self.tempo = rom, 1
        header = rom.names["Sound_Headers"] + sound * 10
        self.streams = [Stream(i, rom.word(header + i * 2)) for i in range(5)]

    def play(self):
        for stream in reversed(self.streams):
            stream.new = False
            if stream.on:
                stream.timer -= self.tempo
                if stream.timer < 0:
                    self.parse(stream)
        return [self.output(s) for s in self.streams[:4]]

    def parse(self, s):
        rom = self.rom
        while True:
            code, value = rom.byte(s.pointer), rom.byte(s.pointer + 1)
            s.pointer += 1
            if code < 0xE0:  # a note
                s.pointer += 1
                s.note, s.group, s.new = code, value >> 5, True
                s.timer += ((value & 0x1F) + 1) * 4
                if s.number < 3:
                    s.vibrato_phase = 0
                s.envelope_phase = 0
                return
            if 0xE8 <= code <= 0xEB:  # noise and DPCM share their envelopes
                self.streams[min(s.number, 3)].envelopes[code & 3] = value
                s.pointer += 1
            elif code in (0xEC, 0xED):  # triangle, noise and DPCM share their vibratos
                self.streams[min(s.number, 2)].vibratos[code & 1] = value
                s.pointer += 1
            elif 0xF0 <= code <= 0xF3:
                s.duty = code & 3
            elif code == 0xF4:
                s.stack.append(value)
                s.pointer += 1
            elif code == 0xF5:
                s.stack[-1] = s.stack[-1] - 1 & 0xFF
                if s.stack[-1]:
                    s.pointer = rom.word(s.pointer)
                else:
                    s.stack.pop()
                    s.pointer += 2
            elif code == 0xF8:
                s.transpose = value
                s.pointer += 1
            elif code == 0xF9:
                self.tempo = value
                s.pointer += 1
            elif code == 0xFA:
                s.pointer += 1
            elif code == 0xFC:
                s.stack.append(s.pointer + 2)
                s.pointer = rom.word(s.pointer)
            elif code == 0xFD:
                s.pointer = rom.word(s.pointer)
            elif code == 0xFE:
                s.pointer = s.stack.pop()
            elif code == 0xFF:
                s.on, s.note = False, REST
                return

    def curve(self, kind, number, phase):
        """One step of an envelope or vibrato: its value and the next phase."""
        table = self.rom.table
        start, speed = (table(f"Sound_{kind}Ranges", number * 3 + i) for i in (0, 1))
        end = table(f"Sound_{kind}Ends", number * 3)
        position = start + (phase >> 4)
        if position < end:
            return table(f"Sound_{kind}Data", position) >> 4, phase + speed & 0xFF
        if end == 0:  # vibrato 9 of the final boss song, past the end of the table
            return table(f"Sound_{kind}Data", 0xFF) >> 4, phase
        return table(f"Sound_{kind}Data", end - 1) & 0x0F, phase

    def output(self, s):
        """Volume, duty, low byte of the period, note start; None where nothing is defined."""
        if s.note == REST:
            return (None if s.number == 2 else 0), None, None, None
        volume, s.envelope_phase = self.curve("Envelope", s.envelopes[s.group & 3], s.envelope_phase)
        if s.number == 3:
            return volume, None, None, s.new
        offset, s.vibrato_phase = self.curve("Vibrato", s.vibratos[s.group >> 2], s.vibrato_phase)
        offset = (offset - 16 if offset > 7 else offset) * 2
        period = self.rom.table("Sound_PeriodTable", (s.note + s.transpose & 0xFF) * 2)
        volume = None if s.number == 2 else volume  # the triangle has none
        return volume, s.duty if s.number < 2 else None, min(255, max(0, period + offset)), s.new


def compare(rom, sound, frames):
    game, player = Game(rom, sound), Player(rom, sound)
    for frame in range(frames):
        log = game.play()
        for channel, expected in enumerate(player.play()):
            base = 0x4000 + channel * 4
            real = log[base] & 0x0F, log[base] >> 6, log[base + 2], base + 3 in log
            if any(e is not None and e != r for e, r in zip(expected, real)):
                return f"frame {frame}, channel {channel}: game {real}, player {expected}"
    return None


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("sounds", nargs="*", type=lambda text: int(text, 16), metavar="SOUND")
    ap.add_argument("--frames", type=int, default=300)
    args = ap.parse_args()
    rom = Rom()
    sounds = args.sounds or range(1, 41)
    failed = 0
    for sound in sounds:
        problem = compare(rom, sound, args.frames)
        if problem:
            failed += 1
            print(f"sound ${sound:02X}, {problem}")
    print(f"sound test: {len(sounds)} sounds, {args.frames} frames each: " + (f"{failed} differ" if failed else "passed"))
    return bool(failed)


if __name__ == "__main__":
    sys.exit(main())
