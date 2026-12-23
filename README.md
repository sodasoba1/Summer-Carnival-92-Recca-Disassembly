# Recca disassembly

[![NES 100.00%](https://img.shields.io/badge/NES-100.00%25-brightgreen)](#progress)

A commented, relocatable ca65 disassembly of the NES game **Summer Carnival '92: Recca**. It assembles to a byte-identical ROM.

**No ROM is included.** You need your own dump; the maps, pictures, samples and tile graphics are cut out of it at build time. The game's code is here as commented assembly, and with it the small data: music, stage scripts, palettes, texts and the layout of the sprites.

| | |
|---|---|
| Expected ROM | 262,160 bytes. Any iNES or NES 2.0 header will do; the 262,144 bytes after it have the SHA-256 `86174a611f526c54e1b08fc102d0867e9f8d3edb564dfad845a12414216459ea` |
| Result | NES 2.0 header, SHA-256 `b4197f6d0bb517d5144bfe799e1c03c9ff07048b72884a4487821f1711a59d25` |
| Hardware | MMC3 (mapper 4), 128 KiB PRG, 128 KiB CHR |

## Progress

<!-- progress: tools/progress.py --write -->
| Progress | | |
|---|---:|---|
| **NES ROM, byte for byte** | **100.00%** | 262,160 of 262,160 bytes |
| **Routines and tables named** | **100.00%** | 2,655 of 2,655 |

| What the program ROM holds | | Bytes | |
|---|---:|---:|---|
| Code | 22.57% | 29,581 | commented instructions |
| Data | 57.29% | 75,086 | music, scripts, maps, sprites, tables |
| Never used by the game | 20.15% | 26,405 | [leftovers](docs/LEFTOVERS.md), kept so that the ROM matches |

<!-- end of progress -->

## Build

Needs Python 3.10+ and [cc65](https://cc65.github.io/) (tested with 2.19). Nothing has to be installed for Python.

1. Put your dump at `original/Recca.nes`.
2. Run `make check`, or without make: `python3 tools/build.py`.

### On Windows

1. Install [Python](https://www.python.org/downloads/) and tick "Add python.exe to PATH".
2. On the [cc65 page](https://cc65.github.io/) take the Windows snapshot and unpack it to a folder without spaces, for example `C:\cc65`. `ca65.exe` and `ld65.exe` are in its `bin` folder.
3. Tell Windows where they are: Start, "Edit environment variables for your account", `Path`, Edit, New, `C:\cc65\bin`. Then open a new command prompt; `ca65 --version` must answer.
4. Go to this folder, with `/d` if it is on another drive (`cd /d D:\recca`), put the dump in `original` and run `python tools\build.py`.

It should end with "matches the original". make is not needed: wherever this documentation says `make`, use `python tools\build.py`, and `python tools\NAME.py` for the other tools. Where it says `python3`, type `python`.

### Result

The result is `build/recca.nes`. `build/recca.dbg` holds all labels; load it in an emulator debugger that reads ca65 debug files, such as Mesen 2.

| Command | Does |
|---|---|
| `make check` | extract if needed, build, compare the hash |
| `make test` | the above, plus the source check, relocation, smoke, conversion and sound tests |
| `make export` / `make import` | graphics as PNG, maps and their blocks for [Tiled](https://www.mapeditor.org) in `edit/`, and back ([MODDING](docs/MODDING.md)) |
| `make sprites` | `edit/sprites/index.html`: every ship, enemy, boss, bullet and item with its name |
| `python3 tools/progress.py` | measure the numbers under Progress; `--write` puts them into this file |
| `python3 tools/watch_enemy.py NAME` | what one enemy or boss does, frame by frame, without an emulator |
| `python3 tools/export_port.py A H N` | addresses and names, without code or data, for a port that translates the ROM, such as Recca NX |
| `make extract` | write missing files under `assets/` (`python3 tools/extract.py --force` replaces edited ones) |

## Layout

| Path | What |
|---|---|
| `src/bankNN.asm` | one unit per 8 KiB PRG bank; includes the files in `src/bankNN/` |
| `include/ram.inc` | every RAM variable, with a description; names for the scratch bytes |
| `include/constants.inc` | object types and flags, slots, weapons, sounds, banks, boss phases |
| `include/hardware.inc` | PPU, APU and MMC3 registers |
| `include/data.inc`, `script.inc`, `sound.inc` | macros for records, the stage script and the sound streams |
| `assets.tsv` | what `tools/extract.py` cuts out of the ROM |
| `docs/` | [ENGINE](docs/ENGINE.md), [OBJECTS](docs/OBJECTS.md), [SCRIPT](docs/SCRIPT.md), [SOUND](docs/SOUND.md), [RELOCATION](docs/RELOCATION.md), [LEFTOVERS](docs/LEFTOVERS.md), [MODDING](docs/MODDING.md) |
| `tools/`, `tests/`, `routes/` | build, tests and a headless CPU core with input routes |

Where to start reading: `src/bank14/main.asm` (program flow), then `src/bank10/objects.asm` (object pools), `src/bank15/player.asm`, and `src/bank08/stage_script.asm` for the first stage.

## Conventions

- Each global label is followed by its original address: `WaitFrame: ; $E510`.
- Names starting with `@` are local branch targets (`@next_slot`, `@no_slot`, `@exit`). `_Return` is a shared end of routines, `_NextState` the step to the next phase.
- Shared routines list what they expect and change: `In:`, `Out:`, `Changes:`.
- `_States` tables hold the handlers of an object's phases, `_Hi` the high bytes of a split pointer table.
- `Unused_` marks code, sounds and data that nothing in the game uses. The number in `Unused_BB71.bin` is its address.
- Scratch bytes have several names, one set per routine, all defined in `include/ram.inc`.
- `; no reader found` marks bytes that no traced code uses, with what we think they are. That is not proof that they are unused.
- Angles go from 0 to 127, counterclockwise on the screen: 0 is down, 32 right, 64 up, 96 left. Speeds are 8.8 fixed point, in pixels per frame.
- Text on the screen is addressed as `NAMETABLE0 + row*ROW_TILES + column`.

Names describe what the code does or shows. The original source names are unknown, and enemy and boss names are our own. Songs carry their soundtrack titles ([SOUND](docs/SOUND.md)).

## Changing the game

Worked examples are in [docs/MODDING.md](docs/MODDING.md). To send in names, comments or fixes, see [CONTRIBUTING.md](CONTRIBUTING.md).

Code and data can move: all pointers are labels, including those inside scripts and sound streams. Every bank is a fixed 8 KiB, so new bytes must come out of a `no reader found` area. See [docs/RELOCATION.md](docs/RELOCATION.md) for the few fixed addresses. After a change, `make check` reports a different hash by design; use `python3 tools/check_source.py` (needs no ROM) and `python3 tools/smoke_test.py`.

## Legal

The tools, documentation, names and comments are under the [MIT licence](LICENSE): free to use, change and share as long as the notice stays. The licence does not cover the game, its code or its data.

This is an unofficial project, not affiliated with or endorsed by the game's rights holders. The game and its content belong to them. Do not post ROMs or the extracted `assets/` or `edit/` here.
