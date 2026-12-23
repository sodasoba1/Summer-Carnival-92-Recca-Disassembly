# Changing the game

Every example here was built and tried. Undo one before you try the next, or keep them all: they do not get in each other's way.

After a change, `make check` reports a different hash, as it should. Use these instead:

```
make                                  build build/recca.nes
python3 tools/check_source.py         pointers written as plain numbers, lost labels
python3 tools/smoke_test.py           does stage 1 start, move, fire and pause
python3 tools/watch_enemy.py NAME     what one enemy does now
```

Without make, `python tools/build.py` builds too; it ends with "DIFFERS from the original".

## Room

Each PRG bank is exactly 8 KiB. Changing a number needs no room. Adding bytes does: shorten a block marked `; no reader found` in the same bank by as many bytes, or ld65 reports that the segment overflows. Remove bytes elsewhere and you have to add filler, because two banks must stay full (see [RELOCATION](RELOCATION.md)). Room without a known use:

| Bank | Bytes | Where |
|---:|---:|---|
| 8, stage script | 17 | `$9971` in `stage_script.asm` |
| 9, stage script | 25 | end of `stage_script.asm` |
| 10, objects | 16 | `$9890` in `enemy_movement.asm` |
| 11, enemies and bosses | 12 | end of `ending.asm` |
| 12, background, hits | 4,504 + 138 | end of `status_bar.asm` |
| 13, menus | 5,253 + 421 + 319 | end of `screens.asm` |
| 14, main program | 286 | `Unused_Intro` in `main.asm` |
| 7, sound | 2,416 | end of `sound_data.asm` |

## An enemy's health, speed or score

Enemies are created from records in `src/bank08/spawn_commands.asm`. The macro is in `include/data.inc`; its last values are vx, vy, var, angle, hp, score.

```
HeavyRocketer_Record:
        spawn_record $1B, {$30,$05,$09}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_HEAVY_ROCKETER, 0, 1, $00, $20, 10, $14
```

Change the `10` to `3` and it takes three hits. In the score, the second digit is the position and the first the value: `$14` = 1 at 10^4 = 10,000 points. Bosses use `boss_record`, where hp and score are last too.

Some enemies cannot be hit at first and set their hit points later in their own code; their record says 0.

## What an enemy does

Find it in [OBJECTS](OBJECTS.md), then its `NAME_Update` label in `src/bank10` or `src/bank11`. The rockets of HeavyRocketer, in `HeavyRocketer_Fire`:

```
        LDA enemy_var,X
        AND #$03                        ; a rocket every 4 frames
```

With `#$0F` it fires every 16 frames. `python3 tools/watch_enemy.py HeavyRocketer` shows the new times:

```
   80  new enemy ROCKET in slot 30, x 72, y 47, speed +0.00 +8.00, hp 1
   96  new enemy ROCKET in slot 29, x 72, y 47, speed +0.00 +8.00, hp 1
```

## A wave

Stages are lists of commands in `src/bank08/stage_script.asm` and `src/bank09/stage_script.asm`; see [SCRIPT](SCRIPT.md). The first wave of Stage 1 is

```
        s_LoopStart 8
            s_Spawn_BounceDiver %0001000000000000
        s_LoopEnd
        s_Wait 5
```

Each 1 is a column with an enemy, left to right. More of them cost nothing: `%0001000000001000` sends two at a time. Changing `BounceDiver` to `Rebounder` costs nothing either, since both commands take three bytes.

A new line does cost room. To add `s_Spawn_Harrier %0000000110000000` (3 bytes) before that `s_Wait 5`, cut three bytes from the end of the unused block in the same file:

```
; no reader found: $9971-$9981
        .byte $33, $10, $08, $7F, $33, $08, $10, $7F, $33, $04, $20, $7F, $33, $02
```

An enemy is left out if there is no free slot, or if two other enemies on the screen already use both sprite tile banks. Keep to two or three kinds at a time.

## Colours

Map palettes stand next to the maps: three groups of three colours, `Map02_Palette` in `src/bank01/maps.asm` for the corridor of Stage 1. The values are NES colours: first digit = brightness 0-3, second = hue. An enemy's three colours are in its record, `{$30,$05,$09}` above.

## Music

A song's streams are in `src/bank06/sound_data.asm` and `src/bank07/sound_data.asm`, the commands in [SOUND](SOUND.md).

- Another song for a stage: change `s_PlayMusic MUSIC_JETTER` in `Stage1_Part1`. The names are in `include/constants.inc`.
- Tempo: `m_Tempo $03` at the start of `Snd_Jetter_Ch0`; `$04` is a third faster. Every channel of a song shares it.
- Notes are pairs: `$24,$03` = pitch $24, length 4. One step of pitch is a semitone, `$54` a rest. All channels must stay equally long or the song drifts apart.

## Graphics and maps

```
make export        or  python tools/convert.py export
make import        or  python tools/convert.py import
```

`export` writes to `edit/`, which git ignores because it holds the game's graphics:

| File | What |
|---|---|
| `edit/chr/NN.png` | background tiles, 4 KiB per picture; NN is the CHR bank as in `map_header` |
| `edit/chr_tall/NN.png` | the same tiles as sprites use them, 8x16 |
| `edit/maps/NAME.tmj` | maps for Tiled, made of 16x16 blocks |
| `edit/blocks/NAME.tmj` | what those blocks are made of, also for Tiled |

Draw with the four greys that are there and keep the size. The real colours come from the palettes. `import` writes only what changed into `assets/`; then run `make`. Change a tile in `chr/` or in `chr_tall/`, not in both.

In Tiled, paint with the blocks of the tileset; do not flip them. A long map is made of pages of 16 x 16 blocks, and the game shows a page several times. The map property `pages` lists the order, from the end of the map to its start: a change to a page appears wherever that page is used. Boss maps have one page.

To change a block, or make a new one from a free block, open `edit/blocks/NAME.tmj`. It shows all blocks of the map in the order of `edit/maps/NAME.png`, 16 in a row, each 2 x 2 tiles. The tileset holds the 256 tiles four times, once in each palette: pick the tile and its colours together. All four tiles of a block need the same palette; `import` complains otherwise. Some maps share their blocks, and a block changes everywhere it is used. `import` ends with a fresh export, so the maps show the new blocks at once.

`make sprites` (`python tools/sprite_sheet.py`) writes `edit/sprites/index.html`: every ship, shot, enemy, boss, bullet and item with its name and type, drawn from your ROM. Point at a picture to see which label in `src/bank10/metasprites.asm` and which tiles of `edit/chr_tall/` it is made of. It is for looking things up and is not read back.

`python3 tools/extract.py --force` brings all original assets back.

## Playing a changed game with Recca NX

[Recca NX](https://github.com/sodasoba1/ReccaNX) translates the program in a ROM to a Nintendo Switch program. It has to know where the code is and where indirect jumps lead, and `tools/export_port.py` reads that from this source:

```sh
python3 tools/build.py
python3 tools/export_port.py my-recca.addresses.txt build/addresses.hpp build/names.cpp
cp build/recca.nes my-recca.nes
```

Put both `my-recca` files into one folder and drag the ROM onto the kit. The other two files are for the port's own source code: `port/runtime/game_addresses.hpp` and `game_names.cpp`. New routines are found by themselves as long as their addresses are written as labels. Work RAM must stay where it is, because the port's overlay reads it.
