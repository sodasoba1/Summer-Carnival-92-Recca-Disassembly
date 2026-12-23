# Stage script

`Script_Run` (bank 8) interprets one long byte stream that creates enemies, loads maps, changes palettes and music, and waits. It lies in `src/bank08/stage_script.asm`, `src/bank09/stage_script.asm` and, for the boss fights, `src/bank15/boss_script.asm` (10,715 bytes). The macros are in `include/script.inc`.

- `script_ptr` is the position. The interpreter runs one command per call; `Cmd_LoopStart`, `Cmd_LoopEnd`, `Cmd_Call`, `Cmd_Return` and `Cmd_Jump` continue at once.
- `s_Wait n` holds the script for n ticks. A tick is a frame in which `script_divider AND script_speed_mask` is 0, so `s_SpeedMask $07` gives one tick every 8 frames.
- `s_ToggleRun` stops the script (`script_running` = 0). An enemy handler starts it again, for example when a boss dies.
- `s_GotoStage` jumps to one of the `Sequence_` labels by `start_stage` in the normal and Zanki modes, and to `Sequence_Timed` in the two timed modes.

## Spawning

A spawn command points at a 13-byte record, written with the `spawn_record` macro (`include/data.inc`). The operand is a mask of 16 columns, bit 15 = leftmost; each set bit creates one enemy. For enemies that enter from the side the mask selects rows instead.

| Record byte | Meaning |
|---:|---|
| 0 | CHR bank. Loaded into one of two sprite slots; the spawn is dropped if both are in use |
| 1-3 | sprite palette, allocated the same way |
| 4 | placement, index into `Spawn_PlacementTable`; bit 7 = none |
| 5 | `enemy_flags` |
| 6 | `enemy_type` |
| 7, 8 | `enemy_vx`, `enemy_vy` |
| 9, 10 | `enemy_var`, `enemy_angle` |
| 11 | `enemy_hp` |
| 12 | `enemy_score` |

Bosses use a 16-byte record (`boss_record`): two CHR banks, six palette bytes, then `enemy_flags`, `enemy_type`, `enemy_x`, `enemy_y`, `enemy_vx`, `enemy_vy`, `enemy_hp`, `enemy_score`.

## Maps

`s_LoadMap n` reads the 16-byte descriptor `StageMap_NN` (`map_header`): PRG bank, page list, block numbers, tiles per block, palettes per block, solidity table, two CHR banks, first page, palette pointer. A page is 16 x 16 blocks, a block 2 x 2 tiles.

## Commands

Commands not listed do nothing.

| Byte | Macro | Length | Operands and effect |
|---|---|---:|---|
| `$00` | `s_Spawn_Turret` | 3 | spawn: columns.w |
| `$01` | `s_Spawn_SweepSpinner` | 3 | spawn: columns.w |
| `$02` | `s_Spawn_Rebounder` | 3 | spawn: columns.w |
| `$03` | `s_Spawn_ItemCarrier` | 3 | spawn: columns.w |
| `$04` | `s_Spawn_SpiralShooter` | 3 | spawn: columns.w |
| `$05` | `s_Spawn_SlalomDropper` | 3 | spawn: columns.w |
| `$06` | `s_Spawn_DropGunner` | 3 | spawn: columns.w |
| `$07` | `s_Spawn_BombSprayer` | 3 | spawn: columns.w |
| `$08` | `s_Spawn_HeavyRocketer` | 3 | spawn: columns.w |
| `$09` | `s_Spawn_DiveSideSweeper` | 3 | spawn: columns.w |
| `$0A` | `s_Spawn_DiveSideSweeperMirror` | 3 | spawn: columns.w |
| `$0B` | `s_Spawn_SideTurnerL` | 3 | spawn: columns.w |
| `$0C` | `s_Spawn_SideTurnerR` | 3 | spawn: columns.w |
| `$0D` | `s_Spawn_Splitter` | 3 | spawn: columns.w |
| `$0E` | `s_Spawn_DelayedHomingShip` | 3 | spawn: columns.w |
| `$0F` | `s_Spawn_DelayedHomingShipMirror` | 3 | spawn: columns.w |
| `$10` | `s_Spawn_ParkedFighter` | 3 | spawn: columns.w |
| `$11` | `s_Spawn_Phantom` | 4 | spawn: y.b, columns.w |
| `$12` | `s_Spawn_ScreenSweeper` | 3 | spawn: columns.w |
| `$13` | `s_Spawn_ScreenSweeperMirror` | 3 | spawn: columns.w |
| `$14` | `s_Spawn_TakeoffGunner` | 3 | spawn: columns.w |
| `$15` | `s_Spawn_MechSnakeHead` | 3 | spawn: columns.w |
| `$16` | `s_Spawn_OrbitRing` | 3 | spawn: columns.w |
| `$17` | `s_Spawn_Serpent` | 1 | one group or boss, no operand |
| `$18` | `s_Spawn_BeamStraferShip` | 3 | spawn: x.b, row.b where it stops |
| `$19` | `s_Spawn_LaserCannonShip` | 3 | spawn: columns.w |
| `$1A` | `s_Spawn_BeamDropGunnerShip` | 3 | spawn: columns.w |
| `$1B` | `s_Spawn_LaserOrbJuggler` | 3 | spawn: columns.w |
| `$1C` | `s_Spawn_ClawArm` | 3 | spawn: columns.w |
| `$1D` | `s_Spawn_MechArm` | 3 | spawn: columns.w |
| `$1E` | `s_Spawn_Lancer` | 4 | spawn: y.b, columns.w |
| `$1F` | `s_Spawn_Slalom` | 3 | spawn: columns.w |
| `$20` | `s_Spawn_Harrier` | 3 | spawn: columns.w |
| `$21` | `s_Spawn_RevengeSpinner` | 3 | spawn: columns.w |
| `$22` | `s_Spawn_AimedShooter` | 3 | spawn: columns.w |
| `$23` | `s_Spawn_PulseBeamSweeper` | 3 | spawn: columns.w |
| `$24` | `s_Spawn_Turret2` | 3 | spawn: columns.w |
| `$25` | `s_Spawn_DropRocket` | 3 | spawn: columns.w |
| `$26` | `s_Spawn_Battleship` | 3 | spawn: columns.w |
| `$27` | `s_Spawn_FinalBoss` | 1 | one group or boss, no operand |
| `$28` | `s_Spawn_PodEscort` | 3 | spawn: columns.w |
| `$29` | `s_Spawn_Hatch` | 3 | spawn: columns.w |
| `$2A` | `s_Spawn_Boss4Form1ClusterBomber` | 1 | one group or boss, no operand |
| `$2B` | `s_Spawn_LaserTurret` | 3 | spawn: columns.w |
| `$2C` | `s_Spawn_SpinGunner` | 3 | spawn: columns.w |
| `$2D` | `s_Spawn_DiveBomber` | 3 | spawn: columns.w |
| `$2E` | `s_Spawn_DiveBomberMirror` | 3 | spawn: columns.w |
| `$2F` | `s_Spawn_CaltropCarrier` | 3 | spawn: columns.w |
| `$31` | `s_Spawn_MissileBombSeeker` | 3 | spawn: columns.w |
| `$32` | `s_Spawn_Dasher` | 3 | spawn: columns.w |
| `$33` | `s_Spawn_HomingOrbs` | 3 | spawn: columns.w |
| `$34` | `s_Spawn_BoxBouncer` | 3 | spawn: columns.w |
| `$35` | `s_Spawn_MissileStrafer` | 3 | spawn: x.b, delay.b, frames until it stops |
| `$36` | `s_Spawn_TripleGunship` | 3 | spawn: x.b, time.b, frames until it stops |
| `$37` | `s_Spawn_SquadLeader` | 1 | one group or boss, no operand |
| `$38` | `s_Spawn_BounceDiver` | 3 | spawn: columns.w |
| `$39` | `s_Spawn_SerpentB` | 1 | one group or boss, no operand |
| `$3A` | `s_Spawn_LaserWhips` | 1 | one group or boss, no operand |
| `$3B` | `s_Spawn_MechBugDropper` | 3 | spawn: columns.w |
| `$3C` | `s_Spawn_SlalomType2` | 3 | spawn: columns.w |
| `$3D` | `s_Spawn_SideArcer` | 3 | spawn: columns.w |
| `$3E` | `s_Spawn_ArmouredNode` | 3 | spawn: columns.w |
| `$40` | `s_Spawn_Boss2Gunship` | 1 | one group or boss, no operand |
| `$41` | `s_Spawn_MiniBoss5Hatch` | 1 | one group or boss, no operand |
| `$42` | `s_Spawn_Boss1Arms` | 1 | one group or boss, no operand |
| `$43` | `s_Spawn_Boss3LaserWhip` | 1 | one group or boss, no operand |
| `$44` | `s_Spawn_MiniBoss6Cannon` | 1 | one group or boss, no operand |
| `$45` | `s_Spawn_MiniBoss7Warper` | 1 | one group or boss, no operand |
| `$46` | `s_Spawn_Boss4Form2Turrets` | 1 | one group or boss, no operand |
| `$47` | `s_Spawn_MiniBoss8Beams` | 1 | one group or boss, no operand |
| `$48` | `s_Spawn_MiniBoss10Tentacles` | 1 | one group or boss, no operand |
| `$49` | `s_Spawn_MiniBoss9Rammer` | 1 | one group or boss, no operand |
| `$4A` | `s_Spawn_TbcBoss` | 1 | one group or boss, no operand |
| `$50` | `s_Spawn_StaffRoll` | 1 | one group or boss, no operand |
| `$51` | `s_Spawn_EndingBeam` | 3 | spawn: columns.w |
| `$52` | `s_WaitEnemiesGone` | 1 | wait until every enemy slot is free |
| `$5F` | `s_ShowStart` | 1 | show "START!" |
| `$60` | `s_StatusBarOn` | 1 | show the status bar |
| `$61` | `s_StatusBarOff` | 1 | hide the status bar |
| `$62` | `s_ScrollSpeed` | 2 | speed.b: map scroll speed |
| `$63` | `s_ScrollStop` | 1 | stop the map |
| `$64` | `s_KillAll` | 2 | n.b: kill every enemy |
| `$65` | `s_WaitMapEnd` | 1 | wait until the map has scrolled to its end |
| `$66` | `s_RasterEffect` | 2 | n.b: raster/background effect, see Raster_Effects |
| `$67` | `s_Wait` | 2 | n.b: wait n script ticks |
| `$68` | `s_SetPalette0` | 4 | 3 colours |
| `$69` | `s_SetPalette1` | 4 | 3 colours |
| `$6A` | `s_SetPalette2` | 4 | 3 colours |
| `$6B` | `s_SetPalette3` | 4 | 3 colours |
| `$6C` | `s_NextLoop` | 1 | set `start_stage` to 4 (Area 1) and halt the script; the player has to press Reset |
| `$6D` | `s_DemoGameOver` | 1 | demo only: show "GAME OVER" |
| `$6E` | `s_GotoStage` | 1 | jump to the script for this stage and mode |
| `$6F` | `s_SpeedMask` | 2 | mask.b: script speed |
| `$70` | `s_LoopStart` | 2 | count.b |
| `$71` | `s_LoopEnd` | 1 | repeat or go on |
| `$72` | `s_ToggleRun` | 1 | pause the script until an enemy resumes it |
| `$73` | `s_FadeInTo` | 5 | palette.b, 3 colours |
| `$74` | `s_SolidBackground` | 2 | on.b |
| `$75` | `s_EndStage` | 1 | end of stage for this mode |
| `$76` | `s_FadeOut` | 2 | mask.b |
| `$77` | `s_FadeIn` | 2 | mask.b |
| `$78` | `s_Call` | 3 | addr.w |
| `$79` | `s_Return` | 1 | back to the command after s_Call |
| `$7A` | `s_Jump` | 3 | addr.w |
| `$7B` | `s_PulsePalette` | 2 | palette.b |
| `$7C` | `s_LoadMap` | 2 | map.b |
| `$7D` | `s_ShowText` | 2 | n.b: large text object |
| `$7E` | `s_PlayMusic` | 2 | sound.b |
| `$7F` | `s_Nop` | 1 | no effect |
