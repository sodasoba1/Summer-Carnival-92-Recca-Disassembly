; Stage-script commands. Each macro emits one command for Script_Run (bank 8).
; Spawn commands take a 16-bit mask of the 16 columns; bit 15 = leftmost; a few take an x position instead. See docs/SCRIPT.md.

.macro s_Spawn_Turret columns
        .byte $00, <(columns), >(columns)
.endmacro
.macro s_Spawn_SweepSpinner columns
        .byte $01, <(columns), >(columns)
.endmacro
.macro s_Spawn_Rebounder columns
        .byte $02, <(columns), >(columns)
.endmacro
.macro s_Spawn_ItemCarrier columns
        .byte $03, <(columns), >(columns)
.endmacro
.macro s_Spawn_SpiralShooter columns
        .byte $04, <(columns), >(columns)
.endmacro
.macro s_Spawn_SlalomDropper columns
        .byte $05, <(columns), >(columns)
.endmacro
.macro s_Spawn_DropGunner columns
        .byte $06, <(columns), >(columns)
.endmacro
.macro s_Spawn_BombSprayer columns
        .byte $07, <(columns), >(columns)
.endmacro
.macro s_Spawn_HeavyRocketer columns
        .byte $08, <(columns), >(columns)
.endmacro
.macro s_Spawn_DiveSideSweeper columns
        .byte $09, <(columns), >(columns)
.endmacro
.macro s_Spawn_DiveSideSweeperMirror columns
        .byte $0A, <(columns), >(columns)
.endmacro
.macro s_Spawn_SideTurnerL columns
        .byte $0B, <(columns), >(columns)
.endmacro
.macro s_Spawn_SideTurnerR columns
        .byte $0C, <(columns), >(columns)
.endmacro
.macro s_Spawn_Splitter columns
        .byte $0D, <(columns), >(columns)
.endmacro
.macro s_Spawn_DelayedHomingShip columns
        .byte $0E, <(columns), >(columns)
.endmacro
.macro s_Spawn_DelayedHomingShipMirror columns
        .byte $0F, <(columns), >(columns)
.endmacro
.macro s_Spawn_ParkedFighter columns
        .byte $10, <(columns), >(columns)
.endmacro
.macro s_Spawn_Phantom ypos, columns
        .byte $11, ypos, <(columns), >(columns)
.endmacro
.macro s_Spawn_ScreenSweeper columns
        .byte $12, <(columns), >(columns)
.endmacro
.macro s_Spawn_ScreenSweeperMirror columns
        .byte $13, <(columns), >(columns)
.endmacro
.macro s_Spawn_TakeoffGunner columns
        .byte $14, <(columns), >(columns)
.endmacro
.macro s_Spawn_MechSnakeHead columns
        .byte $15, <(columns), >(columns)
.endmacro
.macro s_Spawn_OrbitRing columns
        .byte $16, <(columns), >(columns)
.endmacro
.macro s_Spawn_Serpent
        .byte $17
.endmacro
.macro s_Spawn_BeamStraferShip xpos, row
        .byte $18, xpos, row
.endmacro
.macro s_Spawn_LaserCannonShip columns
        .byte $19, <(columns), >(columns)
.endmacro
.macro s_Spawn_BeamDropGunnerShip columns
        .byte $1A, <(columns), >(columns)
.endmacro
.macro s_Spawn_LaserOrbJuggler columns
        .byte $1B, <(columns), >(columns)
.endmacro
.macro s_Spawn_ClawArm columns
        .byte $1C, <(columns), >(columns)
.endmacro
.macro s_Spawn_MechArm columns
        .byte $1D, <(columns), >(columns)
.endmacro
.macro s_Spawn_Lancer ypos, columns
        .byte $1E, ypos, <(columns), >(columns)
.endmacro
.macro s_Spawn_Slalom columns
        .byte $1F, <(columns), >(columns)
.endmacro
.macro s_Spawn_Harrier columns
        .byte $20, <(columns), >(columns)
.endmacro
.macro s_Spawn_RevengeSpinner columns
        .byte $21, <(columns), >(columns)
.endmacro
.macro s_Spawn_AimedShooter columns
        .byte $22, <(columns), >(columns)
.endmacro
.macro s_Spawn_PulseBeamSweeper columns
        .byte $23, <(columns), >(columns)
.endmacro
.macro s_Spawn_Turret2 columns
        .byte $24, <(columns), >(columns)
.endmacro
.macro s_Spawn_DropRocket columns
        .byte $25, <(columns), >(columns)
.endmacro
.macro s_Spawn_Battleship columns
        .byte $26, <(columns), >(columns)
.endmacro
.macro s_Spawn_FinalBoss
        .byte $27
.endmacro
.macro s_Spawn_PodEscort columns
        .byte $28, <(columns), >(columns)
.endmacro
.macro s_Spawn_Hatch columns
        .byte $29, <(columns), >(columns)
.endmacro
.macro s_Spawn_Boss4Form1ClusterBomber
        .byte $2A
.endmacro
.macro s_Spawn_LaserTurret columns
        .byte $2B, <(columns), >(columns)
.endmacro
.macro s_Spawn_SpinGunner columns
        .byte $2C, <(columns), >(columns)
.endmacro
.macro s_Spawn_DiveBomber columns
        .byte $2D, <(columns), >(columns)
.endmacro
.macro s_Spawn_DiveBomberMirror columns
        .byte $2E, <(columns), >(columns)
.endmacro
.macro s_Spawn_CaltropCarrier columns
        .byte $2F, <(columns), >(columns)
.endmacro
.macro s_Nop30
        .byte $30
.endmacro
.macro s_Spawn_MissileBombSeeker columns
        .byte $31, <(columns), >(columns)
.endmacro
.macro s_Spawn_Dasher columns
        .byte $32, <(columns), >(columns)
.endmacro
.macro s_Spawn_HomingOrbs columns
        .byte $33, <(columns), >(columns)
.endmacro
.macro s_Spawn_BoxBouncer columns
        .byte $34, <(columns), >(columns)
.endmacro
.macro s_Spawn_MissileStrafer xpos, delay
        .byte $35, xpos, delay
.endmacro
.macro s_Spawn_TripleGunship xpos, time
        .byte $36, xpos, time
.endmacro
.macro s_Spawn_SquadLeader
        .byte $37
.endmacro
.macro s_Spawn_BounceDiver columns
        .byte $38, <(columns), >(columns)
.endmacro
.macro s_Spawn_SerpentB
        .byte $39
.endmacro
.macro s_Spawn_LaserWhips
        .byte $3A
.endmacro
.macro s_Spawn_MechBugDropper columns
        .byte $3B, <(columns), >(columns)
.endmacro
.macro s_Spawn_SlalomType2 columns
        .byte $3C, <(columns), >(columns)
.endmacro
.macro s_Spawn_SideArcer columns
        .byte $3D, <(columns), >(columns)
.endmacro
.macro s_Spawn_ArmouredNode columns
        .byte $3E, <(columns), >(columns)
.endmacro
.macro s_Nop3F
        .byte $3F
.endmacro
.macro s_Spawn_Boss2Gunship
        .byte $40
.endmacro
.macro s_Spawn_MiniBoss5Hatch
        .byte $41
.endmacro
.macro s_Spawn_Boss1Arms
        .byte $42
.endmacro
.macro s_Spawn_Boss3LaserWhip
        .byte $43
.endmacro
.macro s_Spawn_MiniBoss6Cannon
        .byte $44
.endmacro
.macro s_Spawn_MiniBoss7Warper
        .byte $45
.endmacro
.macro s_Spawn_Boss4Form2Turrets
        .byte $46
.endmacro
.macro s_Spawn_MiniBoss8Beams
        .byte $47
.endmacro
.macro s_Spawn_MiniBoss10Tentacles
        .byte $48
.endmacro
.macro s_Spawn_MiniBoss9Rammer
        .byte $49
.endmacro
.macro s_Spawn_TbcBoss
        .byte $4A
.endmacro
.macro s_Nop4B
        .byte $4B
.endmacro
.macro s_Nop4C
        .byte $4C
.endmacro
.macro s_Nop4D
        .byte $4D
.endmacro
.macro s_Nop4E
        .byte $4E
.endmacro
.macro s_Nop4F
        .byte $4F
.endmacro
.macro s_Spawn_StaffRoll
        .byte $50
.endmacro
.macro s_Spawn_EndingBeam columns
        .byte $51, <(columns), >(columns)
.endmacro
.macro s_WaitEnemiesGone
        .byte $52
.endmacro
.macro s_Nop53
        .byte $53
.endmacro
.macro s_Nop54
        .byte $54
.endmacro
.macro s_Nop55
        .byte $55
.endmacro
.macro s_Nop56
        .byte $56
.endmacro
.macro s_Nop57
        .byte $57
.endmacro
.macro s_Nop58
        .byte $58
.endmacro
.macro s_Nop59
        .byte $59
.endmacro
.macro s_Nop5A
        .byte $5A
.endmacro
.macro s_Nop5B
        .byte $5B
.endmacro
.macro s_Nop5C
        .byte $5C
.endmacro
.macro s_Nop5D
        .byte $5D
.endmacro
.macro s_Nop5E
        .byte $5E
.endmacro
.macro s_ShowStart
        .byte $5F
.endmacro
.macro s_StatusBarOn
        .byte $60
.endmacro
.macro s_StatusBarOff
        .byte $61
.endmacro
.macro s_ScrollSpeed p0
        .byte $62, p0
.endmacro
.macro s_ScrollStop
        .byte $63
.endmacro
.macro s_KillAll p0
        .byte $64, p0
.endmacro
.macro s_WaitMapEnd
        .byte $65
.endmacro
.macro s_RasterEffect p0
        .byte $66, p0
.endmacro
.macro s_Wait p0
        .byte $67, p0
.endmacro
.macro s_SetPalette0 p0, p1, p2
        .byte $68, p0, p1, p2
.endmacro
.macro s_SetPalette1 p0, p1, p2
        .byte $69, p0, p1, p2
.endmacro
.macro s_SetPalette2 p0, p1, p2
        .byte $6A, p0, p1, p2
.endmacro
.macro s_SetPalette3 p0, p1, p2
        .byte $6B, p0, p1, p2
.endmacro
.macro s_NextLoop
        .byte $6C
.endmacro
.macro s_DemoGameOver
        .byte $6D
.endmacro
.macro s_GotoStage
        .byte $6E
.endmacro
.macro s_SpeedMask p0
        .byte $6F, p0
.endmacro
.macro s_LoopStart p0
        .byte $70, p0
.endmacro
.macro s_LoopEnd
        .byte $71
.endmacro
.macro s_ToggleRun
        .byte $72
.endmacro
.macro s_FadeInTo p0, p1, p2, p3
        .byte $73, p0, p1, p2, p3
.endmacro
.macro s_SolidBackground p0
        .byte $74, p0
.endmacro
.macro s_EndStage
        .byte $75
.endmacro
.macro s_FadeOut p0
        .byte $76, p0
.endmacro
.macro s_FadeIn p0
        .byte $77, p0
.endmacro
.macro s_Call target
        .byte $78, <(target), >(target)
.endmacro
.macro s_Return
        .byte $79
.endmacro
.macro s_Jump target
        .byte $7A, <(target), >(target)
.endmacro
.macro s_PulsePalette p0
        .byte $7B, p0
.endmacro
.macro s_LoadMap p0
        .byte $7C, p0
.endmacro
.macro s_ShowText p0
        .byte $7D, p0
.endmacro
.macro s_PlayMusic p0
        .byte $7E, p0
.endmacro
.macro s_Nop
        .byte $7F
.endmacro
