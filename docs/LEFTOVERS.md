# Leftover bytes

About 26 KB of the PRG ROM is never read by the game. Every such block is marked `; no reader found` in the source and kept, so that the ROM stays identical. Those with a known content are described where they are; this page covers the large blocks at the ends of the banks.

"No reader found" means: no code or table refers to the block, and no run in the headless core touched it.

| Bank | From | Bytes | Content |
|---:|---|---:|---|
| 0 | `$B126` | 3,802 | nothing recognised |
| 1 | `$BFC5` | 59 | nothing recognised |
| 2 | `$AD6E` | 4,754 | nothing recognised; the first 640 bytes or so are denser than the rest |
| 3 | `$BB5B` | 1,189 | nothing recognised |
| 4 | `$BB71` | 1,167 | nothing recognised |
| 5 | `$BD70` | 656 | nothing recognised; the second half is almost all zeros |
| 7 | `$B690` | 2,416 | nothing recognised |
| 12 | `$8DDE` | 138 | older version of the status bar rows |
| 12 | `$8E68` | 4,504 | object lists in an unknown format, then zeros |
| 13 | `$8897` | 319 | older version of the end of the same bank |
| 13 | `$89D6` | 421 | pointers to the next block |
| 13 | `$8B7B` | 5,253 | sprite layouts in an unknown format, then zeros |

## Banks 0-5 and 7

These bytes contain no code, text, pointer table or list that could be found, and no longer run of them occurs elsewhere in the ROM. They have far fewer 1 bits than data normally has: 0.7 to 1.8 of 8 on average, where random data has 4. The likely explanation is memory that nobody filled before the ROM image was made, for example the RAM of a development board. This cannot be proved from the ROM alone.

## Bank 12, `$8DDE`: older status bar

6502 code. It compares the score with the best one, copies it if it is higher and writes both into the line buffer, like `StatusRow_BestNormal` and the routines around it, at slightly different addresses.

## Bank 12, `$8E68`: object lists

Recca has no reader for this format, so it comes from another program or from a much earlier stage of this one. 18 lists of four-byte entries can be told apart, with small tables between them; zeros from `$9E24` on.

| Entry | Likely meaning | Count |
|---|---|---:|
| `$F0 r n $00` | CHR register r (4 or 5) = bank n | 71 |
| `$F2 c c $0F` | three colours | 86 |
| `$FE $00 $00 $00` | wait | 76 |
| `$F9 x $08 $00` | unknown | 24 |
| `$F8 ...`, `$FF ...` | end of the list | |
| anything else | an object: type, position, parameter | |

The meanings are read off the values; no code for them is left.

## Bank 13, `$8897`: older end of the bank

From `$88A5` to `$895C` code: the second half of `Screen_Draw`, and `Screen_GetBlock`. Then texts in the 8x8 font: SCORE, HI-SC, GAME OVER, TIME, TOP, LEFT, the names of the four modes, SOUND TEST and CHANGE LIMIT.

## Bank 13, `$89D6`: sprite layouts

A table of 210 pointers, whose beginning is overwritten, to 106 different addresses. With the bank at `$A000` all 106 are the start of one of the 310 layouts that follow. The game itself has bank 13 at `$8000` and describes its sprites differently, so this belongs to the same foreign program as the lists in bank 12, or to one like it.

A layout starts with y offset, x offset and attribute. Then:

| Byte | Meaning |
|---|---|
| above `$10` | tile; x += 8 |
| `$00 a` | attribute a from here on |
| `$02` | next row |
| `$04` | end |
| `$06 n` | x += n |
| `$08 n` | next row, starting at x + n |
| `$0A n` | next row, n lines lower |
| `$0C a b` | next row, a lines lower, starting at x + b |
| `$0E n` | y += n |
| `$10 a` | next row with attribute a |

Read this way, all 310 layouts follow each other without a gap and the last one ends exactly where the zeros begin, at `$9F29`. The tiles lie almost all in `$80-$FF`. No CHR bank of this cartridge gives clear pictures with them, so the graphics seem not to be in the ROM.
