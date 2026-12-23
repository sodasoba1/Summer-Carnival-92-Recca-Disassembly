# Objects

The names of enemies, bosses and bullets are **ours**. They describe what the sprite looks like, what its code does and what is seen when playing. No official names were available, so corrections are welcome: a name appears in `include/constants.inc`, in the labels and in the `s_Spawn_` macros, so replace it everywhere.

Weapon and text names are not guesses: the item sprites show the letters V L B F H and F B C R S, and the banners are readable text.

## Enemy types

HP is the value in the spawn record ("∞" = cannot be destroyed, "none" = cannot be hit at first). "Seen in" lists the script sections that create it directly; types without an entry are created by other objects.

| Type | Name | HP | Seen in | Behaviour |
|---|---|---:|---|---|
| `$00` | Turret | 1 |  | ground turret; turns steadily and fires along its barrel |
| `$01` | SweepSpinner | 1 | Stage1, Stage2, Timed, Area1, Area4, Area7 | flies to the far side, faster and faster; aimed three-way shot |
| `$02` | Rebounder | 1 | Stage1, Stage2, Timed, Area1, Area6 | drops in, turns back near the bottom |
| `$03` | ItemCarrier | 3 | Stage2, Timed, Area1, Area7 | leaves a point item |
| `$04` | SpiralShooter | 1 | Stage2, Area7 | flies straight through, fires in a spiral |
| `$05` | SlalomDropper | 1 | Stage1, Stage2, Stage4, Timed, Area1, Area2, Area4, Area6 | swings around the column it appeared in |
| `$06` | DropGunner | 1 | Stage1, Stage2, Stage3, Timed, Area7 | stops half way, fires, leaves upward |
| `$07` | BombSprayer | none | Stage3, Timed, Area5 | drops in, opens, sprays bombs from side to side, flies on downward |
| `$08` | HeavyRocketer | 10 | Stage1, Stage2, Stage3, Timed, Area1, Area5 | opens up, fires rockets, closes, backs off |
| `$09` | DiveSideSweeper | 1 | Stage1, Stage2, Stage4, Timed, Area1, Area4, Area6 | dives, then curves toward the middle |
| `$0A` | DiveSideSweeperMirror | 1 | Stage2, Stage4, Timed, Area1, Area4, Area6 | mirror image of DiveSideSweeper |
| `$0B` | SideTurnerL | 1 | Stage2, Stage4, Timed, Area1, Area6 | enters from the left, curves at mid-screen |
| `$0C` | SideTurnerR | 1 | Stage2, Stage4, Timed, Area1, Area6 | enters from the right, curves at mid-screen |
| `$0D` | Splitter | 1 | Stage2, Stage3, Timed, Area1, Area5, Area6 | breaks into four small copies |
| `$0E` | DelayedHomingShip | 1 | Stage2, Area1 | waits, turns to the player, then flies straight |
| `$0F` | DelayedHomingShipMirror | 1 | Stage2, Area1 | mirror image of DelayedHomingShip |
| `$10` | ParkedFighter | 1 | Timed, Area7 | stands on the ground, follows the player, fires |
| `$11` | Phantom | none | Stage2, Timed | fades in, then dashes at the player |
| `$12` | ScreenSweeper | 1 | Stage2, Stage4, Area2, Area4, Area6 | curves to the right |
| `$13` | ScreenSweeperMirror | 1 | Stage2, Stage4, Area2, Area4, Area6 | curves to the left |
| `$14` | TakeoffGunner | none | Stage2, Timed, Area7 | grows into view; can only be hit when full size |
| `$15` | MechSnakeHead | 5 | Stage2, Area1, Area5, Area7 | head chases the player; the body follows |
| `$16` | OrbitRing | 4 | Stage3, Timed, Area5 | core with circling parts |
| `$17` | Serpent | 32 | Stage2, Area7 | long bouncing snake; mid-boss |
| `$18` | BeamStraferShip | 10 | Stage2, Timed, Area5 | sweeps sideways firing beam pairs |
| `$19` | LaserCannonShip | 5 | Stage2, Stage3, Timed, Area5 | stops, charges, fires a wide beam |
| `$1A` | BeamDropGunnerShip | 3 | Stage1, Stage2, Timed, Area1, Area2, Area4, Area5 | slows to a stop, fires at the turning point |
| `$1B` | LaserOrbJuggler | 2 | Stage2, Timed, Area5 | hub with seven rotating arms |
| `$1C` | ClawArm | 1 | Stage2, Area7 | chain that points at the player and stretches |
| `$1D` | MechArm | 3 | Stage2, Stage3, Timed, Area5 | rigid chain that turns to the player |
| `$1E` | Lancer | none | Stage2, Timed, Area5 | grows into view, fires beams, sinks away |
| `$1F` | Slalom | 1 | Stage1, Stage2, Stage3, Stage4, Timed, Area1, Area2, Area6 | accelerates toward the player's column |
| `$20` | Harrier | 1 | Stage1, Stage2, Stage3, Timed, Area1, Area7 | homes in, then hovers and strafes |
| `$21` | RevengeSpinner | 1 | Stage2, Stage3, Area1, Area2, Area7 | fires an aimed shot when destroyed |
| `$22` | AimedShooter | 1 | Area7 | fires aimed shots at short intervals |
| `$23` | PulseBeamSweeper | 1 | Stage1, Stage2, Stage3, Area2, Area4, Area5 | lines up with the player, stops, fires |
| `$24` | Turret2 | 1 | Area7 | ground turret; turns steadily and fires |
| `$25` | DropRocket | 1 | Stage2, Stage3, Area4, Area6 | falls fast; large explosion |
| `$26` | Battleship | 20 | Stage1, Stage2, Stage3, Timed, Area5 | large; darts, bullet spreads |
| `$27` | FinalBoss | none | fight: FinalBoss | boss: core that breaks out of a sealed hatch |
| `$28` | PodEscort | 1 | Area5 | bounces off the walls with two armed pods |
| `$29` | Hatch | none | Stage2 | releases growing swarmers |
| `$2A` | Boss4Form1ClusterBomber | none | fight: Boss4Form1ClusterBomber | boss: appears at random places, throws itself at the player |
| `$2B` | LaserTurret | 1 | Stage3, Area7 | turns to the player, fires bent lasers |
| `$2C` | SpinGunner | 3 | Stage2, Stage3, Area5 | stops, fires a double spiral of rockets, flies on |
| `$2D` | DiveBomber | 1 | Stage1, Stage2, Stage3, Stage4, Timed, Area4, Area6 | flies in sideways, then drops |
| `$2E` | DiveBomberMirror | 1 | Stage1, Stage2, Stage4, Timed, Area4, Area6 | mirror image of DiveBomber |
| `$2F` | CaltropCarrier | 20 | Stage1, Stage2, Stage3, Timed, Area2, Area5 | opens and fires caltrops upward and lightning downward in turn |
| `$31` | MissileBombSeeker | 10 | Stage1, Stage2, Area1, Area5 | opens its wings, fires pairs of homing missiles |
| `$32` | Dasher | 1 | Stage2, Stage3, Stage4, Area1, Area5, Area6 | one dash at the player |
| `$33` | HomingOrbs | 1 | Stage1, Stage3, Stage4, Area1, Area1_Wave, Area6 | repeated dashes at the player |
| `$34` | BoxBouncer | 1 | Stage3, Stage4, Area1, Area4, Area6, Area7 | bounces inside a box, then leaves |
| `$35` | MissileStrafer | 20 | Stage2, Timed, Area5 | sweeps sideways; dart fans and missile fans in turn |
| `$36` | TripleGunship | 20 | Stage2, Area7 | stops, fires three-way shots from two guns |
| `$37` | SquadLeader | 20 | Area7 | large ship with eight wingmen |
| `$38` | BounceDiver | 1 | Stage1, Stage2, Stage4, Timed, Area1, Area4, Area6 | bounces between two heights |
| `$39` | SerpentB | 64 | Stage2, Area7 | second serpent; homes, stops to aim, charges |
| `$3A` | LaserWhips | 20 | Stage2, Timed | core with eight-part arms that open and swing |
| `$3B` | MechBugDropper | 1 | Stage1, Stage2, Stage3, Stage4, Area2, Area5, Area6 | as Rebounder, other sprite |
| `$3C` | SlalomType2 | 1 | Stage1, Stage3, Stage4, Area2, Area5, Area6 | as SlalomDropper, other colours |
| `$3D` | SideArcer | 1 | Stage2, Stage4, Timed, Area5, Area6 | arcs in from the side |
| `$3E` | ArmouredNode | ∞ |  | ground object that cannot be destroyed |
| `$41` | HomingMissile |  |  | turns to the player at constant speed |
| `$42` | Rocket |  |  | flies straight |
| `$43` | SpreadHomingShips |  |  | turns to the player once, then accelerates |
| `$44` | CoreShard |  |  | thrown in rings by FinalBoss |
| `$45` | HeavyOrbBomb |  |  | flies straight; large explosion |
| `$46` | HeavyBouncingOrb |  |  | gains speed with every bounce |
| `$47` | ThrownFlash |  |  | thrown by Boss4Form1ClusterBomber; blast picture where it lands |
| `$48` | SprayBomb |  |  | flies straight |
| `$49` | SpiralRocket |  |  | flies straight |
| `$4A` | Caltrop |  |  | falls back in an arc |
| `$4B` | DelayedRocket |  |  | flies out, then drops straight down |
| `$4C` | GravityWell |  |  | pulls the player in |
| `$4D` | RepulsorWell |  |  | pushes the player away |
| `$60` | Boss2Gunship | 64 | fight: Boss2Gunship | boss: green gunship; blast columns and homing missiles |
| `$61` | MiniBoss5Hatch | ∞ | fight: MiniBoss5Hatch | boss: spiral of bullets, then it opens and fires eight beams down; repeats (picture copied to VRAM frame by frame) |
| `$62` | Boss1Arms | 64 | fight: Boss1Arms | boss: yellow core with four segmented arms that fire orbs; the arms pull in and it fires five red lasers |
| `$63` | Boss3LaserWhip | 64 | fight: Boss3LaserWhip | boss: blue wall with two laser whips |
| `$64` | MiniBoss6Cannon | 64 | fight: MiniBoss6Cannon | boss: magenta walker; small shots all round from its red eye, then four wide growing beams, then homing ships and darts |
| `$65` | MiniBoss7Warper | 64 | fight: MiniBoss7Warper | boss: orange insect that dissolves and reappears; each time another attack: bombs, bouncing orbs, then chained shots |
| `$66` | Boss4Form2Turrets | none | fight: Boss4Form2Turrets | boss: red ship; six turrets, homing ships, then two beams from the green part |
| `$67` | MiniBoss8Beams | 64 | fight: MiniBoss8Beams | boss: row of white cannons; green beams drawn as background, which hit only at the ship's centre |
| `$68` | MiniBoss10Tentacles | 64 | fight: MiniBoss10Tentacles | boss: cyan ship; four jointed limbs fire fast bent lasers |
| `$69` | MiniBoss9Rammer | 64 | fight: MiniBoss9Rammer | boss: violet ship that dives; gravity wells |
| `$6A` | TbcBoss | 64 | Ending_TbcBoss | last picture after the staff roll; writes "TO BE CONTINUED..." |
| `$6C` | StaffRoll | none | Ending | scrolls Ending_RowTable up the screen |
| `$6D` | EndingBeam | ∞ | Ending | pillars of light after the staff roll |
| `$70` | ExplosionSmall |  |  | small explosion |
| `$71` | ExplosionBig |  |  | large explosion |
| `$72` | ExplosionBoss |  |  | boss explosion; restarts the stage script |
| `$73` | ExplosionChain |  |  | throws further explosions |
| `$74` | ExplosionDebris |  |  | throws debris bullets |
| `$75` | FallingWreck |  |  | tumbles away trailing explosions |
| `$76` | TeleportFlash |  |  | flash before Boss4Form1ClusterBomber appears |
| `$77` | ExplosionLate |  |  | fires a bullet in Zanki Attack |
| `$78` | ItemPoints |  |  | point item |
| `$79` | ItemOption |  |  | option item |
| `$7A` | ItemWeapon |  |  | main weapon item |
| `$7B` | StageBanner |  |  | "STAGE n" / "AREA n" |
| `$7C` | CompleteBanner |  |  | "COMPLETE" |
| `$7D` | ItemOneUp |  |  | extra ship |
| `$7E` | StartBanner |  |  | "START!" |
| `$7F` | DemoGameOver |  |  | "GAME" and "OVER", shown during demos |

## Enemy bullets

| Type | Name | |
|---|---|---|
| `$00` | Ball | plain round shot |
| `$01` | SpreadDart | eight-way dart (MiniBoss6Cannon) |
| `$02` | Dart | straight dart (Battleship) |
| `$03` | WhipArms | segment of a bent laser |
| `$04` | Beam | thin beam |
| `$05` | LaserBeamWide4 | growing beam of MiniBoss6Cannon |
| `$06` | PairBeam | thin beam, fired in pairs |
| `$07` | BeamBurst | eight chained shots of MiniBoss7Warper |
| `$08` | Debris | from ExplosionDebris |
| `$09` | FanDart | six-way fan (MissileStrafer) |
| `$0A` | HatchBeam | MiniBoss5Hatch beam |
| `$0B` | GunshipBlast | Boss2Gunship blast column |
| `$0C` | LaserBeamWide | wide beam (LaserCannonShip) |
| `$0D` | PulseBeamBlue | lightning (CaltropCarrier) |
| `$0E` | PulseBeamRed | arc beam (PulseBeamSweeper) |
| `$0F` | TwistBeam | twisted beam (BeamDropGunnerShip, FinalBoss) |
| `$10` | TextGameOver | letters "GAME OVER" |
| `$11` | TextNaxatsoft | letters "naxatsoft" on the intro screen |
| `$12` | TextComplete | letters "COMPLETE" |
| `$13` | TextTimeOver | letters "TIME OVER" |
| `$14` | TextTimeUp | letters "TIME UP" |
| `$15` | EndingStar | stars behind the staff roll |

## Weapons

| Value | `main_weapon` | `option_type` |
|---:|---|---|
| 0 | V, Vulcan | F: fires forward |
| 1 | L, Laser: turns sideways when level with an enemy | B: fires backward |
| 2 | B, Beam | C: turns with the pad |
| 3 | F, Five Way | R: rotates |
| 4 | H, Homing | S: aims at enemies |

## Order of play

Bosses 1-4 are numbered by their stage run. The mini bosses 5-10 are numbered as they come up in Stage 4.

`start_stage` picks the entry point: 0-3 = STAGE 1-4, 4-10 = AREA 1-7, 11 = staff roll. After Stage 4 or Area 7 the staff roll runs and a picture of a green and yellow boss appears with "TO BE CONTINUED..." (`TbcBoss`, after "to be continued"). It only writes the text: there is no fight for it in the script. The game stops there: the ship is locked and no button does anything. The script has set `start_stage` to 4, which survives Reset but not power-off, so after Reset a normal game starts at Area 1.

| Section | Boss |
|---|---|
| Stage 1 | Boss1Arms, then Boss2Gunship |
| Stage 2 | Boss3LaserWhip |
| Stage 3 | Boss4Form1ClusterBomber, then Boss4Form2Turrets |
| Stage 4 | Boss2Gunship, MiniBoss5Hatch, Boss1Arms, Boss3LaserWhip, MiniBoss6Cannon, MiniBoss7Warper, Boss4Form2Turrets, MiniBoss8Beams, MiniBoss9Rammer, MiniBoss10Tentacles, then FinalBoss |
| Area 1 | MiniBoss6Cannon |
| Area 2 | MiniBoss5Hatch |
| Area 3 | Boss4Form1ClusterBomber, then Boss4Form2Turrets |
| Area 4 | Boss3LaserWhip |
| Area 5 | Boss4Form1ClusterBomber, then MiniBoss7Warper |
| Area 6 | the same ten as in Stage 4 |
| Area 7 | FinalBoss |
| Score and Time Attack | MiniBoss5Hatch, then MiniBoss10Tentacles; repeats |
