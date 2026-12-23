# Engine

## Banks

| Bank | Mapped at | Contents |
|---:|---|---|
| 0-5 | `$A000` | maps, boss pictures, full-screen pictures, recorded demo input |
| 6, 7 | `$8000`, `$A000` | sound headers and streams |
| 8, 9 | `$8000`, `$A000` | stage-script interpreter; stage script |
| 10, 11 | `$8000`, `$A000` | object update and drawing, enemies, bosses |
| 12 | `$8000` | collisions, background, status bar |
| 13 | `$8000` | menus, results, sound test, screen loader |
| 14 | `$C000`, fixed | DPCM samples, sound engine, boot, main loop, title, NMI |
| 15 | `$E000`, fixed | PPU transfers, pad, IRQ, shared object code, player, math, vectors |

Switch banks with `Bank_Set` (one) or `Bank_SetPair` (two neighbours). Both redo the write if an interrupt came in between, which they notice through `irq_activity`.

## Program flow

`Reset` > `Boot` > `Main`: boot screens on a cold start, `Intro_Run`, optional `LimitSelect_Run` (hold Select), `Title_Run`, then `Game_Run`, `Demo_Run` or `SoundTest_Run`, and back to `Reset`. `warm_boot` keeps the best scores across that restart.

`Game_Play` runs until `game_active` clears. One frame:

1. `WaitFrame`: wait for NMI, stir `random`, read the pad (`Input_Update` substitutes recorded input in a demo).
2. `Pause_Update`.
3. `Game_Frame`: objects, background, collisions, stage script.

NMI does the OAM DMA, one queued video job, a status-bar row, palette, scroll and CHR banks, then sound and the clock.

## Modes

| `game_mode` | Title entry | Rule | Ships (`lives`) at the start |
|---:|---|---|---:|
| 0 | NORMAL GAME | | 4 |
| 2 | SCORE ATTACK | ends after 2 minutes, or when the top score digit reaches 1 | 4 |
| 4 | TIME ATTACK | ends after 5 minutes; at 2 minutes the score must have reached the limit set on the "CHANGE LIMIT" screen | 4 |
| 6 | ZANKI ATTACK | every killed enemy fires a bullet; the best value of `lives` is kept | 49 |

Holding A+B+Select+Start+Up leads to Zanki Attack in `Main_StartMode`; held at the earlier check in `Main` it sets `infinite_lives`.

## Objects

Four pools, each a set of parallel arrays in `include/ram.inc`:

| Pool | Slots | State | Handler table |
|---|---:|---|---|
| Ships: player, two options, charge glow | 4 | `ship_flags` | `Ship_UpdateTable` |
| Player shots | 16 | `shot_flags` | `Shot_UpdateTable` |
| Enemies, items, explosions, banners | 32 | `enemy_flags` | `Enemy_UpdateTable` |
| Enemy bullets | 32 | `bullet_flags` | `Bullet_UpdateTableLo` |

A slot is free when bit 7 of its flags is clear. X is the slot index in all handlers. Bits 5-4 select how the pool code moves the object: 0 = both axes with fractions, 1 = whole pixels, 2-3 = not at all. Options and most shots are drawn on alternate frames; the starting slot rotates so that sprite overflow is spread out.

`Sprite_Draw` renders metasprites made of 8x16 sprites: a size byte (columns - 1 in bits 6-3, rows - 1 in bits 2-0), then one byte per cell: tile in bits 5-0, flips in bits 7-6, 0 = empty. A size byte with bit 7 set draws nothing.

Angles run 0-127, 0 = down. `PolarToVector` turns an angle and a speed into a velocity.

## Player

- B fires `main_weapon` (`main_weapon_level` 0-2). Not firing charges `charge`; at `$80` the next B releases the bomb, which damages enemies and removes bullets around `bomb_x`, `bomb_row`.
- A fires the options, aimed according to `option_type`. Select steps `ship_speed`.
- Every 16th counted kill drops an option, point or main weapon item in a fixed order; an extra ship comes at longer intervals set by `Item_ExtraShipMask`.

## Raster effects

NMI installs `irq_first_handler`; each handler may install the next one. `s_RasterEffect n` picks a row of `Raster_Effects` (IRQ handler) and an entry of `ScrollEffect_Table` (background movement). `Irq_PlayfieldEnd` starts the status bar, `Irq_ScreenBottom` uses the time below it to read the background tiles under the ship and shots.

## Checked

Movement, shooting, bomb charge and release, pause, loss of a ship, score and clock were watched in RAM in the headless core. Enemy, boss, item and banner pictures were drawn from the ROM's own tables and compared with the code. The rest was read from the code.

Objects, weapons and the order of play: [OBJECTS.md](OBJECTS.md).
