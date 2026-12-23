# Relocation

The source must keep working when code or data moves. `tools/shift_test.py` checks this: for each of the 16 PRG banks it inserts 1 and 3 padding bytes, drops as many from an unused area, and rebuilds (32 builds). Every label in between must move by exactly that amount and the ROM must match `tests/shift_hashes.tsv`.

The hashes only show that nothing changed; a pointer written as plain bytes would be recorded along with the rest. `tools/check_source.py` looks for those: tables of plain bytes used as pointers, code or labels nothing refers to, ROM addresses written as numbers, and map tables that point into the wrong bank. It needs no ROM.

If you change the source on purpose, the hashes no longer apply. Check the label results, then refresh them with `--record`.

## Addresses that must not move

| Where | Why |
|---|---|
| Bank 7 `$A000-$A001` | A sound `Call` command at the end of bank 6 has its operand here; the stream runs across the bank boundary |
| Bank 9 `$A000` | The stage script runs on from bank 8 |
| Bank 11 `$A000-$A001` | Operand of a `JSR` whose opcode is the last byte of bank 10 |
| Bank 14/15 `$DFFF/$E000` | `Video_DrawBomb` runs across the boundary |
| Bank 14 `$C000-$CB0F` | DPCM samples need 64-byte alignment and are addressed by number in `Sound_DmcTable` |
| Bank 14 `$D000-$D10E` | `RandomOffset` reads this page as noise; other bytes there change the randomness, not correctness |
| Bank 4 `$B55B-$B56A` | The TbcBoss map runs past its page table and reads these bytes (part of `FinalBoss_Picture0`); other bytes there change that picture |

The four boundary cases work only while the two banks are mapped next to each other and the first one stays full.

## What was checked

Shifted ROMs were replayed next to the original in the headless core and compared every frame (RAM, sprite page, PPU/APU/MMC3 writes; cycle counts of the original were imposed on both). No differences:

| Banks | Shift | Input |
|---|---|---|
| 8, 15 | 1 and 3 | attract, level_start, level_select_stage3, sound_test |
| 0, 1, 5, 6, 7, 9-14 | 1 and 3 | level_select_stage3 |
| 3, 4, 14 | 1 and 3 | attract |
| 11 | 1 and 3 | all twelve boss fights |
| 2 | 1 and 3 | MiniBoss6Cannon and MiniBoss7Warper fights, map 22 of the ending |
| 0 | 1 and 3 | MiniBoss5Hatch fight |
| 4 | 1 and 3 | FinalBoss fight |
| 10 | 1 | Boss3LaserWhip and FinalBoss fights |
| 14 | 1 | MiniBoss5Hatch and FinalBoss fights |

The names are files in `routes/`. For the boss fights and map 22, `script_ptr` was set to that part of the script and followed for 1,600 frames with an invincible ship.

## Raster timing

The effects in `src/bank15/irq.asm` are timed by hand. A branch or indexed read that crosses a page takes one cycle more, so moving bank 15 can change them.

- Shift 1 changes no cycle in the handlers. Shift 3 adds one cycle to one branch in `IrqLine_Stretch`.
- The delay loops are the sensitive part: there the extra cycle repeats. Each one has a linker warning that appears when it crosses a page.
- Picture check in FCEUX (new PPU): the title, all raster effects that the stage script uses and all twelve boss fights, 14,600 frames, sprites hidden. Between the original and bank 15 shifted by 1 or 3, single scanlines at the split points differ now and then, and some frames are off by a slowdown frame. Shifting bank 10, which leaves the handlers in place, gives the same picture: this is the normal jitter of when the interrupt lands.
- The same check in MesenCE, 13,399 frames per ROM, random numbers frozen: 95% of the frames are identical for bank 15 shifted by 1 and 94% for 3, against 93% for the bank 10 shift. The title wave is identical in all. The differences are in the same scenes for all three: scroll table, stretch, the splits, FinalBoss and MiniBoss7Warper.

## Not covered

- Handlers that these runs never reach.
- Real hardware.
- Shifts other than 1 and 3.
