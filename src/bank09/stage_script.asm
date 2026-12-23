; Stage script, part 2
; bank 9, $A000-$BFFF

        .byte $00, $10
            s_Wait 2
            s_Spawn_Phantom $80, %0001000000000000
            s_Wait 2
        s_LoopEnd
        s_Spawn_ClawArm %0000000000100000
        s_Wait 2
        s_Spawn_LaserWhips
        s_Wait 2
        s_Spawn_Lancer $20, %0000100000010000
        s_Wait 12
        s_Spawn_Lancer $60, %0001000000001000
        s_Wait 12
        s_Spawn_Lancer $80, %1000000000000001
        s_Wait 10
        s_Spawn_CaltropCarrier %0000000100000000
        s_Wait 14
        s_Spawn_MechBugDropper %1000000000000000
        s_Spawn_MechBugDropper %0100000000000000
        s_Spawn_MechBugDropper %0010000000000000
        s_Spawn_MechBugDropper %0001000000000000
        s_Spawn_MechBugDropper %0000100000000000
        s_Spawn_MechBugDropper %0000010000000000
        s_Spawn_MechBugDropper %0000001000000000
        s_Spawn_MechBugDropper %0000000100000000
        s_Wait 10
        s_Spawn_BounceDiver %0000000000000001
        s_Spawn_BounceDiver %0000000000000010
        s_Spawn_BounceDiver %0000000000000100
        s_Spawn_BounceDiver %0000000000001000
        s_Spawn_BounceDiver %0000000000010000
        s_Spawn_BounceDiver %0000000000100000
        s_Spawn_BounceDiver %0000000001000000
        s_Spawn_BounceDiver %0000000010000000
        s_Wait 8
        s_LoopStart 8
            s_Spawn_SweepSpinner %0001000000000000
        s_LoopEnd
        s_Spawn_ScreenSweeperMirror %1000000000000000
        s_Spawn_ScreenSweeperMirror %0100000000000000
        s_Spawn_ScreenSweeperMirror %0010000000000000
        s_Spawn_ScreenSweeperMirror %0001000000000000
        s_Spawn_ScreenSweeperMirror %0000100000000000
        s_Spawn_ScreenSweeperMirror %0000010000000000
        s_Spawn_ScreenSweeperMirror %0000001000000000
        s_Spawn_ScreenSweeperMirror %0000000100000000
        s_Wait 10
        s_Spawn_BounceDiver %1000000000000000
        s_Spawn_BounceDiver %0100000000000000
        s_Spawn_BounceDiver %0010000000000000
        s_Spawn_BounceDiver %0001000000000000
        s_Spawn_BounceDiver %0000100000000000
        s_Spawn_BounceDiver %0000010000000000
        s_Spawn_BounceDiver %0000001000000000
        s_Spawn_BounceDiver %0000000100000000
        s_Wait 10
        s_Jump Fight_Boss3LaserWhip

; Banner "STAGE 3".
Stage3_Script:                          ; $A09B
        s_SpeedMask $07

        s_LoadMap 3                     ; green platform
        s_ScrollSpeed $10
        s_StatusBarOn
        s_ShowText 2                    ; "STAGE 3"
        s_PlayMusic MUSIC_ELM_39
        s_ScrollSpeed $01
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 5
        s_PulsePalette $00

; Also used by Area 3.
Stage3_Common:                          ; $A0B0
        s_Spawn_BoxBouncer %0000000100000000
        s_Spawn_BoxBouncer %0000001000000000
        s_Spawn_BoxBouncer %0000010000000000
        s_Spawn_BoxBouncer %0000100000000000
        s_Spawn_BoxBouncer %0001000000000000
        s_Spawn_BoxBouncer %0010000000000000
        s_Spawn_BoxBouncer %0100000000000000
        s_Spawn_BoxBouncer %1000000000000000
        s_Wait 3
        s_Spawn_BoxBouncer %0000000000010000
        s_Spawn_BoxBouncer %0000000000100000
        s_Spawn_BoxBouncer %0000000001000000
        s_Spawn_BoxBouncer %0000000010000000
        s_Spawn_BoxBouncer %0000000100000000
        s_Spawn_BoxBouncer %0000001000000000
        s_Spawn_BoxBouncer %0000010000000000
        s_Spawn_BoxBouncer %0000100000000000
        s_Nop
        s_Spawn_RevengeSpinner %0000000100010000
        s_Nop
        s_Spawn_RevengeSpinner %0010001000000000
        s_Nop
        s_Spawn_RevengeSpinner %0000000001000100
        s_Nop
        s_Spawn_RevengeSpinner %1000100000000000
        s_Nop
        s_Spawn_RevengeSpinner %0001000000000001
        s_Nop
        s_Spawn_RevengeSpinner %0000001000100000
        s_Nop
        s_Spawn_RevengeSpinner %0100000000000100
        s_Nop
        s_Spawn_RevengeSpinner %0000100010000000
        s_Wait 3
        s_LoopStart 4
            s_Spawn_Dasher %1000000000000000
        s_LoopEnd
        s_Wait 2
        s_LoopStart 6
            s_Spawn_Dasher %0010000000000000
        s_LoopEnd
        s_Wait 2
        s_LoopStart 8
            s_Spawn_Dasher %0000100000000000
        s_LoopEnd
        s_Wait 2
        s_LoopStart 8
            s_Spawn_Dasher %0000000000100000
        s_LoopEnd
        s_Wait 2
        s_Wait 5
        s_LoopStart 8
            s_Spawn_Dasher %0010001000100010
        s_LoopEnd
        s_Wait 2
        s_Wait 3
        s_Spawn_PulseBeamSweeper %1000000000000001
        s_Wait 5
        s_Spawn_LaserCannonShip %0000000000000001
        s_Wait 10
        s_Spawn_LaserCannonShip %0000000000010000
        s_Wait 10
        s_Spawn_LaserCannonShip %0000010000000000
        s_Wait 10
        s_LoopStart 8
            s_Spawn_MechBugDropper %0000000100010000
        s_LoopEnd
        s_Wait 4
        s_Spawn_LaserCannonShip %0000000000100000
        s_Wait 10
        s_Spawn_LaserCannonShip %0000001000000000
        s_Wait 10
        s_Spawn_LaserCannonShip %0000000010000000
        s_Wait 8
        s_Spawn_SlalomType2 %0001000000000000
        s_Spawn_SlalomType2 %0000100000000000
        s_Spawn_SlalomType2 %0000010000000000
        s_Spawn_SlalomType2 %0000001000000000
        s_Spawn_SlalomType2 %0000000100000000
        s_Spawn_SlalomType2 %0000000010000000
        s_Spawn_SlalomType2 %0000000001000000
        s_Spawn_SlalomType2 %0000000000100000
        s_Wait 4
        s_Spawn_MechBugDropper %0000000000001000
        s_Spawn_MechBugDropper %0000000000010000
        s_Spawn_MechBugDropper %0000000000100000
        s_Spawn_MechBugDropper %0000000001000000
        s_Spawn_MechBugDropper %0000000010000000
        s_Spawn_MechBugDropper %0000000100000000
        s_Spawn_MechBugDropper %0000001000000000
        s_Spawn_MechBugDropper %0000010000000000
        s_Spawn_MechBugDropper %0000100000000000
        s_Wait 4
        s_Spawn_CaltropCarrier %0000000000010000
        s_Wait 5
        s_Spawn_SpinGunner %0001000000000000
        s_Wait 8
        s_Wait 5
        s_Wait 4
        s_Spawn_MechBugDropper %0000000000010000
        s_Spawn_MechBugDropper %0000000000100000
        s_Spawn_MechBugDropper %0000000001000000
        s_Spawn_MechBugDropper %0000000010000000
        s_Spawn_MechBugDropper %0000000100000000
        s_Spawn_MechBugDropper %0000001000000000
        s_Spawn_MechBugDropper %0000010000000000
        s_Spawn_MechBugDropper %0000100000000000
        s_Wait 4
        s_Spawn_HeavyRocketer %0001000000001000
        s_LoopStart 16
            s_Spawn_DropRocket %0000001000100000
        s_LoopEnd
        s_Wait 10
        s_Spawn_Slalom %0000000100010000
        s_Spawn_Slalom %0000001000100000
        s_Spawn_Slalom %0000010001000000
        s_Spawn_Slalom %0000100010000000
        s_Spawn_Slalom %0000000100010000
        s_Spawn_Slalom %0000001000100000
        s_Spawn_Slalom %0000010001000000
        s_Spawn_Slalom %0000100010000000
        s_LoopStart 8
            s_Spawn_SlalomType2 %0000000100010000
        s_LoopEnd
        s_Wait 1
        s_Spawn_LaserTurret %0000000000000001
        s_Wait 2
        s_Spawn_LaserTurret %0000000000000100
        s_Wait 2
        s_Spawn_LaserTurret %0000000000010000
        s_Wait 2
        s_Spawn_LaserTurret %0000000001000000
        s_Wait 2
        s_LoopStart 3
            s_Spawn_SlalomType2 %0000000100010000
            s_Spawn_SlalomType2 %0000001000100000
            s_Spawn_DiveBomber %1000000000000000
            s_Spawn_DiveBomber %0100000000000000
        s_LoopEnd
        s_Spawn_OrbitRing %0010000000000010
        s_Wait 5
        s_Spawn_Slalom %0000000100010000
        s_Spawn_Slalom %0000001000100000
        s_Spawn_Slalom %0000010001000000
        s_Spawn_Slalom %0000100010000000
        s_Spawn_Slalom %0001000000001000
        s_Spawn_Slalom %0010000000000100
        s_Spawn_Slalom %0100000000000010
        s_Wait 5
        s_Wait 5
        s_Spawn_HeavyRocketer %0000100000010000
        s_Wait 3
        s_LoopStart 8
            s_Spawn_MechBugDropper %0000000100100000
        s_LoopEnd
        s_Wait 7
        s_LoopStart 8
            s_Spawn_DropRocket %0000001001000000
        s_LoopEnd
        s_Wait 10
        s_Spawn_MechArm %0001000000001000
        s_Wait 4
        s_LoopStart 8
            s_Spawn_HomingOrbs %0000000100010000
        s_LoopEnd
        s_Wait 4
        s_Spawn_MechArm %0000000100010000
        s_Wait 4
        s_LoopStart 8
            s_Spawn_HomingOrbs %0000001000100000
        s_LoopEnd
        s_Spawn_LaserTurret %0000000000000001
        s_Wait 2
        s_Spawn_LaserTurret %0000000000000100
        s_Wait 2
        s_Spawn_LaserTurret %0000000000010000
        s_Wait 2
        s_Spawn_LaserTurret %0000000001000000
        s_Wait 4
        s_Spawn_PulseBeamSweeper %1000000000000001
        s_Spawn_PulseBeamSweeper %0001000000001000
        s_LoopStart 2
            s_Spawn_RevengeSpinner %1000000000000001
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_Dasher %0100000000000100
        s_LoopEnd
        s_Wait 10
        s_LoopStart 4
            s_Spawn_RevengeSpinner %0000010001000000
            s_Spawn_RevengeSpinner %0100000000000100
        s_LoopEnd
        s_Wait 10
        s_LoopStart 8
            s_Spawn_HomingOrbs %1000000000000001
            s_Wait 2
            s_Spawn_HomingOrbs %0000001000100000
        s_LoopEnd
        s_Spawn_DropRocket %1000000000000001
        s_Spawn_DropRocket %1000000000000001
        s_Spawn_HeavyRocketer %0000010001000000
        s_Wait 5
        s_Wait 2
        s_Spawn_SpinGunner %0001000000001000
        s_LoopStart 8
            s_Spawn_Slalom %0000010001000000
        s_LoopEnd
        s_LoopStart 2
            s_Spawn_Harrier %0000100010000000
            s_Spawn_Harrier %0001000000001000
            s_Spawn_Harrier %0010000000000100
            s_Spawn_Harrier %0100000000000010
            s_Spawn_Harrier %1000000000000001
        s_LoopEnd
        s_Wait 10
        s_Spawn_Battleship %0000100000000000
        s_Wait 5
        s_LoopStart 2
            s_Spawn_Splitter %0000000000100000
            s_Spawn_Splitter %0000010000000000
            s_Spawn_Splitter %0001000000000000
            s_Spawn_Splitter %0000000000010000
            s_Spawn_Splitter %0000000000001000
        s_LoopEnd
        s_Wait 4
        s_Spawn_LaserTurret %0000000000000001
        s_Wait 2
        s_Spawn_LaserTurret %0000000000000100
        s_Wait 2
        s_Spawn_LaserTurret %0000000000010000
        s_Wait 2
        s_Spawn_LaserTurret %0000000001000000
        s_Wait 8
        s_Spawn_CaltropCarrier %0001000000001000
        s_Wait 8
        s_Spawn_LaserTurret %0000000000000001
        s_Wait 2
        s_Spawn_LaserTurret %0000000000000100
        s_Wait 2
        s_Spawn_LaserTurret %0000000000010000
        s_Wait 2
        s_Spawn_LaserTurret %0000000001000000
        s_Wait 7
        s_Spawn_BombSprayer %0001000000001000
        s_Wait 5
        s_Spawn_OrbitRing %0000010001000000
        s_Wait 5
        s_Spawn_HeavyRocketer %0100000000000100
        s_LoopStart 6
            s_Spawn_Slalom %0000010001000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_Slalom %1000000000000001
        s_LoopEnd
        s_Spawn_Slalom %1000000000000000
        s_Spawn_Slalom %0100000000000000
        s_Spawn_Slalom %0010000000000000
        s_Spawn_Slalom %0001000000000000
        s_Spawn_Slalom %0000100000000000
        s_Spawn_Slalom %0000010000000000
        s_Spawn_Slalom %0000001000000000
        s_Spawn_Slalom %0000000100000000
        s_Wait 10
        s_Wait 5
        s_LoopStart 4
            s_Spawn_Dasher %0010000000000010
        s_LoopEnd
        s_Spawn_DropGunner %0000010001000000
        s_Wait 10
        s_Call Fight_Boss4Form1ClusterBomber
        s_Jump Fight_Boss4Form2Turrets

; Banner "STAGE 4": a run of ten bosses with short breaks.
Stage4_Script:                          ; $A349
        s_LoadMap 4                     ; starfield
        s_StatusBarOn
        s_ScrollSpeed $10
        s_ShowText 3                    ; "STAGE 4"
        s_PlayMusic MUSIC_ELM_39
        s_ScrollSpeed $01
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 6
        s_LoopStart 8
            s_Spawn_BounceDiver %0001000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_BounceDiver %0000000000001000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_BounceDiver %0001000000001000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 16
            s_Spawn_BounceDiver %0001000000001000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000010001000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000001000100000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000000100010000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %1000000000000001
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000100010000000
        s_LoopEnd
        s_Call Fight_Boss2Gunship
        s_Call Stage4_Interlude
        s_Spawn_DiveSideSweeper %1000000000000000
        s_Spawn_DiveSideSweeper %0100000000000000
        s_Spawn_DiveSideSweeper %0010000000000000
        s_Spawn_DiveSideSweeper %0001000000000000
        s_Spawn_DiveSideSweeper %0000100000000000
        s_Spawn_DiveSideSweeper %0000010000000000
        s_Spawn_DiveSideSweeper %0000001000000000
        s_Spawn_DiveSideSweeper %0000000100000000
        s_Spawn_DiveSideSweeper %0000000010000000
        s_Spawn_DiveSideSweeper %0000000001000000
        s_Spawn_DiveSideSweeper %0000000000100000
        s_Spawn_DiveSideSweeper %0000000000010000
        s_Spawn_DiveSideSweeper %0000000000001000
        s_Spawn_DiveSideSweeper %0000000000000100
        s_Spawn_DiveSideSweeper %0000000000000010
        s_Spawn_DiveSideSweeper %0000000000000001
        s_Wait 3
        s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_Spawn_DiveSideSweeperMirror %0000000000000100
        s_Spawn_DiveSideSweeperMirror %0000000000000010
        s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_Spawn_DiveSideSweeperMirror %1000000000000000
        s_Spawn_DiveSideSweeperMirror %0100000000000000
        s_Spawn_DiveSideSweeperMirror %0010000000000000
        s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_Wait 3
        s_Spawn_DiveSideSweeperMirror %1000000000000000
        s_Spawn_DiveSideSweeperMirror %0100000000000000
        s_Spawn_DiveSideSweeperMirror %0010000000000000
        s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_Spawn_DiveSideSweeperMirror %0000000000000100
        s_Spawn_DiveSideSweeperMirror %0000000000000010
        s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000000100010000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %1000000000000001
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0001000100010001
        s_LoopEnd
        s_Call Fight_MiniBoss5Hatch
        s_Call Stage4_Interlude
        s_Spawn_SideTurnerL %0100000000000000
        s_Spawn_SideTurnerL %0010000000000000
        s_Spawn_SideTurnerL %0001000000000000
        s_Spawn_SideTurnerL %0000100000000000
        s_Spawn_SideTurnerL %0000010000000000
        s_Spawn_SideTurnerL %0000001000000000
        s_Wait 4
        s_Spawn_SideTurnerR %0000000000000001
        s_Spawn_SideTurnerR %0000000000000010
        s_Spawn_SideTurnerR %0000000000000100
        s_Spawn_SideTurnerR %0000000000001000
        s_Spawn_SideTurnerR %0000000000010000
        s_Spawn_SideTurnerR %0000000000100000
        s_Spawn_SideTurnerR %0000000001000000
        s_Spawn_SideTurnerR %0000000010000000
        s_Wait 4
        s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_Spawn_DiveSideSweeperMirror %0000000000000010
        s_Spawn_DiveSideSweeperMirror %0000000000000100
        s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_Spawn_DiveSideSweeperMirror %0010000000000000
        s_Spawn_DiveSideSweeperMirror %0100000000000000
        s_Spawn_DiveSideSweeperMirror %1000000000000000
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000000100000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000000000010000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_SideTurnerL %0001000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_SideTurnerR %0001000000000000
        s_LoopEnd
        s_Call Fight_Boss1Arms
        s_Call Stage4_Interlude
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0000000000000010
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0100000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0000000000000100
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0010000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0100000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0010000000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000100000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0100000000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000010000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %1000000000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000001000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000001000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0010000000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000010000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0100000000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000100000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %1000000000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000000010000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_Call Fight_Boss3LaserWhip
        s_Call Stage4_Interlude
        s_Spawn_BounceDiver %1000000000000000
        s_Spawn_BounceDiver %0100000000000000
        s_Spawn_BounceDiver %0010000000000000
        s_Spawn_BounceDiver %0001000000000000
        s_Spawn_BounceDiver %0000100000000000
        s_Spawn_BounceDiver %0000010000000000
        s_Spawn_BounceDiver %0000001000000000
        s_Spawn_BounceDiver %0000000100000000
        s_Spawn_BounceDiver %0000000010000000
        s_Spawn_BounceDiver %0000000001000000
        s_Spawn_BounceDiver %0000000000100000
        s_Spawn_BounceDiver %0000000000010000
        s_Wait 4
        s_Spawn_SlalomDropper %0000000100010000
        s_Spawn_SlalomDropper %0000001000100000
        s_Spawn_SlalomDropper %0000010001000000
        s_Spawn_SlalomDropper %0000100010000000
        s_Spawn_SlalomDropper %0001000000000001
        s_Spawn_SlalomDropper %0010000000000010
        s_Wait 4
        s_Spawn_DiveSideSweeper %1000000000000000
        s_Spawn_DiveSideSweeper %0100000000000000
        s_Spawn_DiveSideSweeper %0010000000000000
        s_Spawn_DiveSideSweeper %0001000000000000
        s_Spawn_DiveSideSweeper %0000100000000000
        s_Spawn_DiveSideSweeper %0000010000000000
        s_Spawn_DiveSideSweeper %0000001000000000
        s_Spawn_DiveSideSweeper %0000000100000000
        s_Spawn_DiveSideSweeper %0000000010000000
        s_Wait 4
        s_Spawn_SideTurnerL %0100000000000000
        s_Spawn_SideTurnerL %0010000000000000
        s_Spawn_SideTurnerL %0001000000000000
        s_Spawn_SideTurnerL %0000100000000000
        s_Spawn_SideTurnerL %0000010000000000
        s_Spawn_SideTurnerL %0000001000000000
        s_Wait 4
        s_Spawn_SideTurnerR %0000000000000001
        s_Spawn_SideTurnerR %0000000000000010
        s_Spawn_SideTurnerR %0000000000000100
        s_Spawn_SideTurnerR %0000000000001000
        s_Spawn_SideTurnerR %0000000000010000
        s_Spawn_SideTurnerR %0000000000100000
        s_Spawn_SideTurnerR %0000000001000000
        s_Spawn_SideTurnerR %0000000010000000
        s_Call Fight_MiniBoss6Cannon
        s_Call Stage4_Interlude
        s_LoopStart 2
            s_Spawn_DiveBomber %1000000000000000
            s_Spawn_DiveBomber %0100000000000000
            s_Spawn_DiveBomber %0010000000000000
            s_Spawn_DiveBomber %0001000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 2
            s_Spawn_DiveBomberMirror %1000000000000000
            s_Spawn_DiveBomberMirror %0100000000000000
            s_Spawn_DiveBomberMirror %0010000000000000
            s_Spawn_DiveBomberMirror %0001000000000000
            s_Wait 4
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DiveSideSweeper %1000000000000001
        s_LoopEnd
        s_Wait 4
        s_LoopStart 16
            s_Spawn_DiveSideSweeperMirror %1000000000000001
        s_LoopEnd
        s_Wait 4
        s_LoopStart 16
            s_Spawn_SideTurnerL %0100000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 16
            s_Spawn_SideTurnerR %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_Dasher %0010001000100010
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_HomingOrbs %0010001000100010
        s_LoopEnd
        s_Call Fight_MiniBoss7Warper
        s_Call Stage4_Interlude
        s_Spawn_SideArcer %1000000000000000
        s_Spawn_SideArcer %0100000000000000
        s_Spawn_SideArcer %0010000000000000
        s_Spawn_SideArcer %0001000000000000
        s_Spawn_SideArcer %0000100000000000
        s_Spawn_SideArcer %0000010000000000
        s_Spawn_SideArcer %0000001000000000
        s_Spawn_SideArcer %0000000100000000
        s_Wait 4
        s_Spawn_SideArcer %0000000000000001
        s_Spawn_SideArcer %0000000000000010
        s_Spawn_SideArcer %0000000000000100
        s_Spawn_SideArcer %0000000000001000
        s_Spawn_SideArcer %0000000000010000
        s_Spawn_SideArcer %0000000000100000
        s_Spawn_SideArcer %0000000001000000
        s_Spawn_SideArcer %0000000010000000
        s_Wait 4
        s_Spawn_MechBugDropper %0001000000000000
        s_Spawn_MechBugDropper %0000100000000000
        s_Spawn_MechBugDropper %0000010000000000
        s_Spawn_MechBugDropper %0000001000000000
        s_Spawn_MechBugDropper %0000000100000000
        s_Spawn_MechBugDropper %0000000010000000
        s_Spawn_MechBugDropper %0000000001000000
        s_Spawn_MechBugDropper %0000000000100000
        s_Spawn_MechBugDropper %0000000000010000
        s_Wait 4
        s_Spawn_MechBugDropper %0000000000000001
        s_Spawn_MechBugDropper %0000000000000010
        s_Spawn_MechBugDropper %0000000000000100
        s_Spawn_MechBugDropper %0000000000001000
        s_Spawn_MechBugDropper %0000000000010000
        s_Spawn_MechBugDropper %0000000000100000
        s_Spawn_MechBugDropper %0000000001000000
        s_Spawn_MechBugDropper %0000000010000000
        s_Spawn_MechBugDropper %0000000100000000
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000000100000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000000010000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_LoopEnd
        s_Call Fight_Boss4Form2Turrets
        s_Call Stage4_Interlude
        s_Spawn_DiveSideSweeper %1000000000000000
        s_Spawn_DiveSideSweeper %0100000000000000
        s_Spawn_DiveSideSweeper %0010000000000000
        s_Spawn_DiveSideSweeper %0001000000000000
        s_Spawn_DiveSideSweeper %0000100000000000
        s_Spawn_DiveSideSweeper %0000010000000000
        s_Spawn_DiveSideSweeper %0000001000000000
        s_Spawn_DiveSideSweeper %0000000100000000
        s_Spawn_DiveSideSweeper %0000000010000000
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000000000000001
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000010001000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0001000000001000
        s_LoopEnd
        s_Call Fight_MiniBoss8Beams
        s_Call Stage4_Interlude
        s_LoopStart 2
            s_Spawn_SlalomType2 %0000000100010000
            s_Spawn_SlalomType2 %0000001000100000
            s_Spawn_SlalomType2 %0000010001000000
            s_Spawn_SlalomType2 %0000100010000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_ScreenSweeper %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_ScreenSweeperMirror %0000100000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 6
            s_Spawn_ScreenSweeper %0100000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_ScreenSweeperMirror %0000010000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_ScreenSweeper %0010000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 16
            s_Spawn_ScreenSweeperMirror %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 16
            s_Spawn_ScreenSweeper %0000010000000000
        s_LoopEnd
        s_Call Fight_MiniBoss9Rammer
        s_Call Stage4_Interlude
        s_LoopStart 8
            s_Spawn_BoxBouncer %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_BoxBouncer %0100000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_BoxBouncer %0010000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_BoxBouncer %0001000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_BoxBouncer %0000100000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_BoxBouncer %0000010000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_BoxBouncer %0000001000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_BoxBouncer %0000000100000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 2
            s_Spawn_Slalom %0000000100010000
            s_Spawn_Slalom %0000001000100000
            s_Spawn_Slalom %0000010001000000
            s_Spawn_Slalom %0000100010000000
            s_Spawn_Slalom %0001000000000001
            s_Spawn_Slalom %0010000000000010
            s_Spawn_Slalom %0100000000000100
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %1000000000000001
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %1000000000000001
        s_LoopEnd
        s_Call Fight_MiniBoss10Tentacles
        s_Call Stage4_Interlude
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0010000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0100000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000100000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000010000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000001000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000001000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000010000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0000100000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 2
            s_Spawn_Slalom %0000000100010000
            s_Spawn_Slalom %0000001000100000
            s_Spawn_Slalom %0000010001000000
            s_Spawn_Slalom %0000100010000000
            s_Spawn_Slalom %0001000000000001
            s_Spawn_Slalom %0010000000000010
            s_Spawn_Slalom %0100000000000100
        s_LoopEnd
        s_Wait 4
        s_LoopStart 2
            s_Spawn_SlalomType2 %0000000100010000
            s_Spawn_SlalomType2 %0000001000100000
            s_Spawn_SlalomType2 %0000010001000000
            s_Spawn_SlalomType2 %0000100010000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_ScreenSweeper %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_ScreenSweeperMirror %0000100000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 6
            s_Spawn_ScreenSweeper %0100000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_ScreenSweeperMirror %0000010000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_ScreenSweeper %0010000000000000
        s_LoopEnd
        s_Wait 4
        s_Spawn_BounceDiver %1000000000000000
        s_Spawn_BounceDiver %0100000000000000
        s_Spawn_BounceDiver %0010000000000000
        s_Spawn_BounceDiver %0001000000000000
        s_Spawn_BounceDiver %0000100000000000
        s_Spawn_BounceDiver %0000010000000000
        s_Spawn_BounceDiver %0000001000000000
        s_Spawn_BounceDiver %0000000100000000
        s_Spawn_BounceDiver %0000000010000000
        s_Spawn_BounceDiver %0000000001000000
        s_Spawn_BounceDiver %0000000000100000
        s_Spawn_BounceDiver %0000000000010000
        s_Wait 4
        s_Spawn_SlalomDropper %0000000100010000
        s_Spawn_SlalomDropper %0000001000100000
        s_Spawn_SlalomDropper %0000010001000000
        s_Spawn_SlalomDropper %0000100010000000
        s_Spawn_SlalomDropper %0001000000000001
        s_Spawn_SlalomDropper %0010000000000010
        s_Wait 4
        s_Spawn_SideArcer %1000000000000000
        s_Spawn_SideArcer %0100000000000000
        s_Spawn_SideArcer %0010000000000000
        s_Spawn_SideArcer %0001000000000000
        s_Spawn_SideArcer %0000100000000000
        s_Spawn_SideArcer %0000010000000000
        s_Spawn_SideArcer %0000001000000000
        s_Spawn_SideArcer %0000000100000000
        s_Wait 4
        s_Spawn_SideArcer %0000000000000001
        s_Spawn_SideArcer %0000000000000010
        s_Spawn_SideArcer %0000000000000100
        s_Spawn_SideArcer %0000000000001000
        s_Spawn_SideArcer %0000000000010000
        s_Spawn_SideArcer %0000000000100000
        s_Spawn_SideArcer %0000000001000000
        s_Spawn_SideArcer %0000000010000000
        s_Wait 4
        s_LoopStart 3
            s_Spawn_DiveSideSweeperMirror %0000000000001000
            s_Spawn_DiveSideSweeperMirror %0000000000000100
            s_Spawn_DiveSideSweeperMirror %0000000000000010
            s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_LoopEnd
        s_Wait 3
        s_LoopStart 3
            s_Spawn_DiveSideSweeperMirror %1000000000000000
            s_Spawn_DiveSideSweeperMirror %0100000000000000
            s_Spawn_DiveSideSweeperMirror %0010000000000000
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_Wait 4
        s_Spawn_DiveSideSweeper %1000000000000000
        s_Spawn_DiveSideSweeper %0100000000000000
        s_Spawn_DiveSideSweeper %0010000000000000
        s_Spawn_DiveSideSweeper %0001000000000000
        s_Spawn_DiveSideSweeper %0000100000000000
        s_Spawn_DiveSideSweeper %0000010000000000
        s_Spawn_DiveSideSweeper %0000001000000000
        s_Spawn_DiveSideSweeper %0000000100000000
        s_Spawn_DiveSideSweeper %0000000010000000
        s_Wait 4
        s_LoopStart 4
            s_Spawn_ScreenSweeper %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 4
            s_Spawn_ScreenSweeperMirror %0000100000000000
        s_LoopEnd
        s_Jump Fight_FinalBoss

Stage4_Interlude:                       ; $A974
        s_LoadMap 4                     ; starfield
        s_StatusBarOn
        s_ScrollSpeed $10
        s_Nop
        s_PlayMusic MUSIC_ELM_39
        s_ScrollSpeed $01
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 6
        s_Return

; Score Attack and Time Attack, first half.
Timed_Part1:                            ; $A985
        s_LoadMap 6                     ; drifting wreckage
        s_ScrollSpeed $10
        s_StatusBarOn
        s_PlayMusic MUSIC_HEINER
        s_ScrollSpeed $01
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 6
        s_LoopStart 8
            s_Spawn_BounceDiver %0000010000000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_BounceDiver %0000000001000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_BounceDiver %0100000000000000
        s_LoopEnd
        s_Wait 2
        s_LoopStart 8
            s_Spawn_BounceDiver %0000000000000100
        s_LoopEnd
        s_Wait 2
        s_Spawn_BombSprayer %0000000000000010
        s_Wait 3
        s_LoopStart 8
            s_Spawn_BounceDiver %0000000100000000
        s_LoopEnd
        s_Wait 10
        s_LoopStart 8
            s_Spawn_Rebounder %0010010000000000
        s_LoopEnd
        s_Wait 10
        s_LoopStart 8
            s_Spawn_BounceDiver %0100000010000000
        s_LoopEnd
        s_Wait 12
        s_Spawn_ItemCarrier %0000000000011000
        s_Wait 2
        s_Spawn_ItemCarrier %0000000000011000
        s_Wait 2
        s_LoopStart 8
            s_Spawn_Rebounder %0010010000000000
        s_LoopEnd
        s_Wait 3
        s_Spawn_ItemCarrier %0000000110000000
        s_Wait 2
        s_Spawn_ItemCarrier %0000000110000000
        s_Wait 2
        s_LoopStart 8
            s_Spawn_Rebounder %0001000000001000
        s_LoopEnd
        s_Wait 3
        s_Spawn_ItemCarrier %0001100000000000
        s_Wait 2
        s_Spawn_ItemCarrier %0001100000000000
        s_Wait 3
        s_LoopStart 8
            s_Spawn_SlalomDropper %0000000010001000
        s_LoopEnd
        s_Wait 8
        s_Spawn_ItemCarrier %0000001000000000
        s_Wait 2
        s_Spawn_ItemCarrier %0000001000000000
        s_Wait 4
        s_LoopStart 8
            s_Spawn_Splitter %0000100000010000
        s_LoopEnd
        s_Wait 3
        s_Spawn_ItemCarrier %0000000001000000
        s_Wait 2
        s_Spawn_ItemCarrier %0000000001000000
        s_Wait 1
        s_LoopStart 8
            s_Spawn_SlalomDropper %0000010000010000
        s_LoopEnd
        s_Wait 3
        s_Spawn_ItemCarrier %0100000000000010
        s_Wait 2
        s_Spawn_ItemCarrier %0100000000000010
        s_Wait 10
        s_Spawn_ItemCarrier %0000000100000000
        s_Nop
        s_Spawn_OrbitRing %1000000000000000
        s_Nop
        s_Spawn_ItemCarrier %0000000010000000
        s_Wait 2
        s_Spawn_ItemCarrier %0000000100000000
        s_Wait 2
        s_Spawn_ItemCarrier %0000000010000000
        s_Wait 2
        s_Spawn_ItemCarrier %0000000100000000
        s_Nop
        s_Spawn_OrbitRing %0000000000000001
        s_Nop
        s_Spawn_ItemCarrier %0000000010000000
        s_Wait 15
        s_LoopStart 1
            s_Spawn_SweepSpinner %1000000000000001
        s_LoopEnd
        s_Wait 5
        s_Wait 5
        s_Spawn_ItemCarrier %0000000110000000
        s_Wait 2
        s_Spawn_ItemCarrier %0000010000100000
        s_Wait 2
        s_Spawn_ItemCarrier %0001000000001000
        s_LoopStart 8
            s_Spawn_DiveBomber %1000000000000000
        s_LoopEnd
        s_Spawn_ItemCarrier %0001000000001000
        s_Wait 2
        s_Spawn_ItemCarrier %0000010000100000
        s_Wait 2
        s_Spawn_ItemCarrier %0000000110000000
        s_LoopStart 8
            s_Spawn_DiveBomberMirror %1000000000000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_DiveBomber %0000010000000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DiveBomberMirror %0000010000000000
        s_LoopEnd
        s_Wait 2
        s_Spawn_ItemCarrier %0000001001000000
        s_Wait 2
        s_Spawn_ItemCarrier %0000100000010000
        s_Wait 2
        s_Spawn_ItemCarrier %0010000000000100
        s_Wait 2
        s_Spawn_ItemCarrier %1000000000000001
        s_Spawn_LaserOrbJuggler %0000000100000000
        s_Wait 2
        s_Spawn_ItemCarrier %0010000000000100
        s_Wait 2
        s_Spawn_ItemCarrier %0000100000010000
        s_Wait 2
        s_Spawn_ItemCarrier %0000001001000000
        s_Wait 18
        s_ScrollSpeed $02
        s_ScrollSpeed $03
        s_ScrollSpeed $04
        s_ScrollSpeed $05
        s_ScrollSpeed $06
        s_ScrollSpeed $07
        s_ScrollSpeed $08
        s_ScrollSpeed $09
        s_ScrollSpeed $0A
        s_LoopStart 1
            s_Spawn_HeavyRocketer %0000001001000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 1
            s_Spawn_DropGunner %0000010000100000
        s_LoopEnd
        s_Wait 10
        s_LoopStart 1
            s_Spawn_LaserCannonShip %0000001001000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000010001000000
        s_LoopEnd
        s_Wait 2
        s_LoopStart 1
            s_Spawn_BeamDropGunnerShip %0000000100000000
        s_LoopEnd
        s_Wait 5
        s_ScrollSpeed $09
        s_ScrollSpeed $08
        s_ScrollSpeed $07
        s_ScrollSpeed $06
        s_ScrollSpeed $05
        s_ScrollSpeed $04
        s_ScrollSpeed $03
        s_ScrollSpeed $02
        s_ScrollSpeed $01
        s_Spawn_TakeoffGunner %0001000000000000
        s_Wait 8
        s_Spawn_TakeoffGunner %0000000000001000
        s_Wait 8
        s_Spawn_ItemCarrier %0100010001000000
        s_Nop
        s_Spawn_ItemCarrier %0100010001000000
        s_Nop
        s_Spawn_ItemCarrier %0100010000000000
        s_Nop
        s_Spawn_ItemCarrier %0100010000000000
        s_Nop
        s_Spawn_ItemCarrier %0100000000000000
        s_Nop
        s_Spawn_ItemCarrier %0100000000000000
        s_SpeedMask $04
        s_Nop
        s_LoopStart 6
            s_Spawn_Splitter %0000000000010000
        s_LoopEnd
        s_Wait 6
        s_LoopStart 6
            s_Spawn_Splitter %0000000000000010
        s_LoopEnd
        s_Wait 4
        s_SpeedMask $07
        s_Wait 20
        s_Spawn_ItemCarrier %0000000000000010
        s_Nop
        s_Spawn_ItemCarrier %0000000000000010
        s_Nop
        s_Spawn_ItemCarrier %0000000000100010
        s_Nop
        s_Spawn_ItemCarrier %0000000000100010
        s_Nop
        s_Spawn_ItemCarrier %0000001000100010
        s_Nop
        s_Spawn_ItemCarrier %0000001000100010
        s_Nop
        s_SpeedMask $04
        s_LoopStart 6
            s_Spawn_Splitter %0000100000000000
        s_LoopEnd
        s_Wait 6
        s_LoopStart 6
            s_Spawn_Splitter %0100000000000000
        s_LoopEnd
        s_SpeedMask $07
        s_Wait 15
        s_Wait 10
        s_Jump Fight_MiniBoss5Hatch

; Second half; the two halves repeat.
Timed_Part2:                            ; $AB74
        s_LoadMap 7                     ; asteroids and pylons
        s_ScrollSpeed $10
        s_StatusBarOn
        s_PlayMusic MUSIC_GELGOOG
        s_ScrollSpeed $01
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 6
        s_Wait 12
        s_LoopStart 8
            s_Spawn_SideArcer %1000000000000000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 8
            s_Spawn_SideArcer %0000000000000001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 8
            s_Spawn_SideArcer %0000001000000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SideArcer %0000000001000000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 8
            s_Spawn_SideTurnerR %0100000000000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 8
            s_Spawn_SideTurnerL %0100000000000000
        s_LoopEnd
        s_ScrollSpeed $00
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %1000000000000000
        s_LoopEnd
        s_Wait 6
        s_Spawn_Battleship %0100000000000000
        s_Wait 2
        s_Spawn_BeamDropGunnerShip %0000000001000000
        s_Wait 6
        s_Spawn_BeamDropGunnerShip %0000000000000100
        s_Wait 2
        s_Wait 2
        s_ScrollSpeed $01
        s_Wait 12
        s_Spawn_ItemCarrier %0000000000001110
        s_Wait 8
        s_Spawn_ItemCarrier %0111000000000000
        s_Wait 8
        s_ScrollSpeed $02
        s_ScrollSpeed $03
        s_ScrollSpeed $04
        s_ScrollSpeed $05
        s_ScrollSpeed $06
        s_ScrollSpeed $07
        s_ScrollSpeed $08
        s_ScrollSpeed $09
        s_Wait 8
        s_LoopStart 8
            s_Spawn_Slalom %0000100000010000
        s_LoopEnd
        s_Wait 20
        s_Spawn_Lancer $20, %0000100000010000
        s_Wait 6
        s_Spawn_Lancer $40, %0100000000000010
        s_Wait 2
        s_Spawn_Lancer $60, %0010000000000100
        s_Wait 16
        s_ScrollSpeed $08
        s_ScrollSpeed $07
        s_ScrollSpeed $06
        s_ScrollSpeed $05
        s_ScrollSpeed $04
        s_ScrollSpeed $03
        s_ScrollSpeed $02
        s_ScrollSpeed $01
        s_Wait 10
        s_Spawn_ParkedFighter %0001000000000000
        s_Wait 5
        s_Spawn_ParkedFighter %0000000000001000
        s_Wait 8
        s_LoopStart 16
            s_Spawn_Splitter %0100000000000010
        s_LoopEnd
        s_Wait 6
        s_Spawn_ParkedFighter %0001000000000000
        s_Spawn_ItemCarrier %0010000000000000
        s_Wait 5
        s_Spawn_ParkedFighter %0000000000001000
        s_Spawn_ItemCarrier %0000000000000100
        s_Wait 5
        s_Spawn_ParkedFighter %0001000000000000
        s_Spawn_ItemCarrier %0010000000000000
        s_Wait 5
        s_Spawn_ParkedFighter %0000000000001000
        s_Spawn_ItemCarrier %0000000000000100
        s_Wait 5
        s_Spawn_MissileStrafer 128, 64
        s_Wait 5
        s_LoopStart 8
            s_Spawn_DiveBomber %1000000000000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_DiveBomberMirror %1000000000000000
        s_LoopEnd
        s_Wait 8
        s_Spawn_Battleship %0000000000000100
        s_Wait 12
        s_Spawn_ItemCarrier %0000010000100000
        s_Wait 6
        s_Spawn_ItemCarrier %0000010000100000
        s_Wait 8
        s_Spawn_MechArm %0010000000000100
        s_Wait 1
        s_Spawn_ItemCarrier %0000001001000000
        s_Wait 2
        s_Spawn_ItemCarrier %0000001001000000
        s_Wait 2
        s_FadeOut $40
        s_Wait 3
        s_FadeOut $20
        s_Wait 3
        s_FadeOut $10
        s_Wait 3
        s_Spawn_Phantom $20, %0100000000000000
        s_Wait 2
        s_Spawn_Phantom $60, %0000000000010000
        s_Wait 2
        s_Spawn_Phantom $30, %0000000000001000
        s_Wait 2
        s_Spawn_Phantom $50, %0000001000000000
        s_Wait 2
        s_Spawn_Phantom $10, %0010000000000000
        s_Wait 2
        s_Spawn_Phantom $70, %0000000010000000
        s_Wait 2
        s_Spawn_Phantom $40, %0000000000000001
        s_Wait 2
        s_Spawn_Phantom $20, %0000010000000000
        s_Wait 2
        s_Spawn_Phantom $60, %1000000000000000
        s_Wait 2
        s_Spawn_Phantom $30, %0000000001000000
        s_Wait 2
        s_Spawn_Phantom $50, %0000000000000010
        s_Wait 2
        s_Spawn_Phantom $10, %0000000100000000
        s_Wait 2
        s_Spawn_Phantom $70, %0001000000000000
        s_Wait 2
        s_Spawn_Phantom $40, %0000000000100000
        s_Wait 2
        s_Spawn_Phantom $20, %0000000000000100
        s_Wait 2
        s_Spawn_Phantom $60, %0000100000000000
        s_Wait 15
        s_FadeIn $70
        s_Spawn_ItemCarrier %0010000000000100
        s_Wait 8
        s_Spawn_LaserWhips
        s_Spawn_ItemCarrier %0010000000000000
        s_Nop
        s_Spawn_ItemCarrier %0010000000000000
        s_Wait 3
        s_Spawn_ItemCarrier %0000000000000100
        s_Nop
        s_Spawn_ItemCarrier %0000000000000100
        s_Wait 3
        s_Spawn_ItemCarrier %0010000000000000
        s_Nop
        s_Spawn_ItemCarrier %0010000000000000
        s_Wait 3
        s_Spawn_ItemCarrier %0000000000000100
        s_Nop
        s_Spawn_ItemCarrier %0000000000000100
        s_Wait 3
        s_Spawn_ItemCarrier %0010000000000000
        s_Nop
        s_Spawn_ItemCarrier %0010000000000000
        s_Wait 3
        s_Spawn_ItemCarrier %0000000000000100
        s_Nop
        s_Spawn_ItemCarrier %0000000000000100
        s_Wait 8
        s_Spawn_BeamStraferShip 128, 64
        s_Wait 10
        s_LoopStart 8
            s_Spawn_BounceDiver %1000000000000001
        s_LoopEnd
        s_Wait 8
        s_Spawn_ItemCarrier %0010000000000100
        s_Wait 5
        s_Spawn_ItemCarrier %0010000000000100
        s_Wait 5
        s_Spawn_ItemCarrier %0010000000000100
        s_Wait 8
        s_Spawn_HeavyRocketer %0000010000100000
        s_Wait 8
        s_Spawn_ItemCarrier %0010000000000000
        s_Wait 4
        s_Spawn_ItemCarrier %0000000000000100
        s_Wait 4
        s_Spawn_ItemCarrier %0010000000000000
        s_Wait 4
        s_Spawn_ItemCarrier %0000000000000100
        s_Wait 4
        s_Spawn_ItemCarrier %0000000110000000
        s_Wait 1
        s_Spawn_ItemCarrier %0000001001000000
        s_Wait 1
        s_Spawn_ItemCarrier %0000010000100000
        s_Wait 1
        s_Spawn_ItemCarrier %0000100000010000
        s_Wait 1
        s_Spawn_ItemCarrier %0000100000010000
        s_Wait 1
        s_Spawn_ItemCarrier %0000010000100000
        s_Wait 1
        s_Spawn_ItemCarrier %0000001001000000
        s_Wait 1
        s_Spawn_ItemCarrier %0000000110000000
        s_Wait 1
        s_Spawn_CaltropCarrier %0100000000000000
        s_Wait 10
        s_Spawn_CaltropCarrier %0000000000000010
        s_Wait 15
        s_Wait 6
        s_Spawn_BombSprayer %0000000100000000
        s_Wait 8
        s_Spawn_Harrier %1000000000000001
        s_Wait 3
        s_Spawn_Harrier %1000000000000001
        s_Wait 3
        s_Spawn_Harrier %1000000000000001
        s_Wait 8
        s_Wait 20
        s_Jump Fight_MiniBoss10Tentacles

; Staff roll, then on to Area 1.
Ending_Script:                          ; $ADAF
        s_SpeedMask $07
        s_Wait 8
        s_EndStage
        s_Wait 16

        s_LoadMap 21                    ; staff roll (blank)
        s_StatusBarOn
        s_PlayMusic MUSIC_DEATH_TROY
        s_WaitMapEnd
        s_FadeIn $70
        s_Spawn_StaffRoll
        s_ToggleRun
        s_FadeOut $70
        s_Wait 2

        s_LoadMap 22                    ; blue base
        s_FadeIn $70
        s_ScrollSpeed $10
        s_PulsePalette $02
        s_ScrollSpeed $0F
        s_ScrollSpeed $0E
        s_ScrollSpeed $0D
        s_ScrollSpeed $0C
        s_ScrollSpeed $0B
        s_ScrollSpeed $0A
        s_ScrollSpeed $09
        s_ScrollSpeed $08
        s_ScrollSpeed $07
        s_ScrollSpeed $06
        s_ScrollSpeed $05
        s_ScrollSpeed $04
        s_ScrollSpeed $03
        s_ScrollSpeed $02
        s_ScrollSpeed $01
        s_Wait 16
        s_ScrollStop
        s_SpeedMask $03
        s_LoopStart 8
            s_Spawn_EndingBeam %0000001000000000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 8
            s_Spawn_EndingBeam %0000000000000100
        s_LoopEnd
        s_Wait 8
        s_LoopStart 8
            s_Spawn_EndingBeam %0001000001000000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 8
            s_Spawn_EndingBeam %0000010000001000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 8
            s_Spawn_EndingBeam %0001000100000000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 8
            s_Spawn_EndingBeam %0000000010001000
        s_LoopEnd
        s_Wait 8
        s_SpeedMask $07
        s_ScrollSpeed $01
        s_ScrollSpeed $02
        s_ScrollSpeed $03
        s_ScrollSpeed $04
        s_ScrollSpeed $05
        s_ScrollSpeed $06
        s_ScrollSpeed $07
        s_ScrollSpeed $08
        s_ScrollSpeed $09
        s_ScrollSpeed $0A
        s_ScrollSpeed $0B
        s_ScrollSpeed $0C
        s_ScrollSpeed $0D
        s_ScrollSpeed $0E
        s_ScrollSpeed $0F
        s_ScrollSpeed $10
        s_Call Ending_TbcBoss
        s_NextLoop

Area1_Script:                           ; $AE45
        s_LoadMap 6                     ; drifting wreckage
        s_ScrollSpeed $10
        s_StatusBarOn
        s_ShowText 5                    ; "AREA 1"
        s_PlayMusic MUSIC_DAD
        s_ScrollSpeed $01
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 4
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_BounceDiver %0001000000000000
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_BounceDiver %0000000000001000
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_BounceDiver %0100010000000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_BounceDiver %0000000001000100
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 12
                s_Spawn_DiveSideSweeper %0010000000000000
            s_LoopEnd
            s_LoopStart 12
                s_Spawn_DiveSideSweeper %0000000000000100
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_SideTurnerL %0100000000000000
            s_LoopEnd
            s_LoopStart 16
                s_Spawn_SideTurnerR %0100000000000000
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DiveSideSweeper %0010000000000100
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DiveSideSweeper %1000000000000001
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_SweepSpinner %0100000000000100
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_BoxBouncer %0000000000000001
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_BoxBouncer %1000000000000000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_BoxBouncer %0000000000010000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_BoxBouncer %0000100000000000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DiveSideSweeperMirror %0100000000000010
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DiveSideSweeper %0100000000000010
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_Slalom %0000010000100000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_SideTurnerL %0100000000000000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_SideTurnerR %0100000000000000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_BoxBouncer %0010000000000100
        s_LoopEnd
        s_Spawn_HomingOrbs %0001000000000000
        s_Spawn_HomingOrbs %0010000000000000
        s_Spawn_HomingOrbs %0100000000000000
        s_Wait 4
        s_Spawn_MissileBombSeeker %0000100000010000
        s_Wait 4
        s_Spawn_HomingOrbs %0000000000001000
        s_Spawn_HomingOrbs %0000000000000100
        s_Spawn_HomingOrbs %0000000000000010
        s_Wait 4
        s_Spawn_MissileBombSeeker %0000001001000000
        s_Wait 4
        s_LoopStart 4
            s_LoopStart 4
                s_Spawn_SlalomDropper %0010000000000100
            s_LoopEnd
            s_LoopStart 4
                s_Spawn_DiveSideSweeper %0000100000010000
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0000010000100000
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_DiveSideSweeperMirror %0010000000000100
            s_LoopEnd
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_SlalomDropper %0000010000100000
        s_LoopEnd
        s_LoopStart 2
            s_Spawn_BeamDropGunnerShip %0010000000000100
            s_Wait 2
            s_Spawn_BeamDropGunnerShip %0000001001000000
            s_Wait 2
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_Slalom %0000010000100000
        s_LoopEnd
        s_Spawn_BeamDropGunnerShip %0000100000010000
        s_Wait 5
        s_Spawn_BeamDropGunnerShip %0010000000000100
        s_Wait 5
        s_Spawn_BeamDropGunnerShip %0000001001000000
        s_Wait 5
        s_LoopStart 4
            s_Spawn_MechSnakeHead %1000000000000001
            s_Spawn_ItemCarrier %1000000000000001
            s_LoopStart 8
                s_Spawn_SlalomDropper %0000001001000000
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_MechSnakeHead %1000000000000001
            s_Spawn_ItemCarrier %1000000000000001
            s_LoopStart 8
                s_Spawn_Slalom %0000001001000000
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_MechSnakeHead %1000000000000001
            s_Spawn_ItemCarrier %1000000000000001
            s_LoopStart 8
                s_Spawn_RevengeSpinner %0000001001000000
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_MechSnakeHead %1000000000000001
            s_Spawn_ItemCarrier %1000000000000001
            s_LoopStart 8
                s_Spawn_Rebounder %0000001000100000
            s_LoopEnd
        s_LoopEnd
        s_Spawn_HomingOrbs %0001000000001000
        s_Nop
        s_Spawn_HomingOrbs %0010000000000100
        s_Nop
        s_Spawn_HomingOrbs %0100000000000010
        s_Nop
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000010000100000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_SideTurnerL %0000100010000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SideTurnerR %0000100010000000
        s_LoopEnd
        s_Spawn_Harrier %0000001001000000
        s_Spawn_Harrier %0000100000010000
        s_Spawn_Harrier %0010000000000100
        s_Spawn_BeamDropGunnerShip %0000001001000000
        s_Spawn_BeamDropGunnerShip %0000100000010000
        s_Spawn_BeamDropGunnerShip %0010000000000100
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_Rebounder %0000001001000000
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_Rebounder %0010000000000100
            s_LoopEnd
        s_LoopEnd
        s_ScrollStop
        s_PulsePalette $00
        s_PulsePalette $01
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_Wait 2
        s_Spawn_HeavyRocketer %0000001001000000
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0100000000000000
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0000000000000010
            s_LoopEnd
        s_LoopEnd
        s_Wait 2
        s_FadeIn $20
        s_RasterEffect 0                ; ScrollEffect_None
        s_Call Area1_Wave
        s_ScrollSpeed $01
        s_Call Area1_Wave
        s_ScrollSpeed $02
        s_Call Area1_Wave
        s_ScrollSpeed $03
        s_Call Area1_Wave
        s_ScrollSpeed $04
        s_Call Area1_Wave
        s_ScrollSpeed $05
        s_Call Area1_Wave
        s_ScrollSpeed $06
        s_Call Area1_Wave
        s_ScrollSpeed $07
        s_Call Area1_Wave
        s_ScrollSpeed $08
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0100000000000010
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_Splitter %0000010000000000
            s_Spawn_Splitter %0000000000100000
            s_Spawn_Splitter %0100000000000000
            s_Spawn_Splitter %0000000000000010
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_Splitter %0100000000000000
            s_Spawn_Splitter %0000010000000000
            s_Spawn_Splitter %0000000000100000
            s_Spawn_Splitter %0000000000000010
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_Splitter %0000010000000000
            s_Spawn_Splitter %0100000000000000
            s_Spawn_Splitter %0000000000000010
            s_Spawn_Splitter %0000000000100000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_Splitter %0000000000100000
            s_Spawn_Splitter %0000010000000000
            s_Spawn_Splitter %0100000000000000
            s_Spawn_Splitter %0000000000000010
        s_LoopEnd
        s_LoopStart 2
            s_Spawn_DelayedHomingShip %0101000000000000
            s_Spawn_DelayedHomingShip %0000010100000000
            s_Spawn_DelayedHomingShip %0000000001010000
            s_LoopStart 16
                s_Spawn_SlalomDropper %0000000001000000
            s_LoopEnd
            s_Spawn_DelayedHomingShipMirror %0101000000000000
            s_Spawn_DelayedHomingShipMirror %0000010100000000
            s_Spawn_DelayedHomingShipMirror %0000000001010000
            s_LoopStart 16
                s_Spawn_SlalomDropper %0000001000000000
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 2
            s_Spawn_DelayedHomingShip %0101000000000000
            s_Spawn_DelayedHomingShip %0000010100000000
            s_Spawn_DelayedHomingShip %0000000001010000
            s_LoopStart 16
                s_Spawn_BounceDiver %0000000000010000
            s_LoopEnd
            s_Spawn_DelayedHomingShipMirror %0101000000000000
            s_Spawn_DelayedHomingShipMirror %0000010100000000
            s_Spawn_DelayedHomingShipMirror %0000000001010000
            s_LoopStart 16
                s_Spawn_BounceDiver %0000100000000000
            s_LoopEnd
        s_LoopEnd
        s_Spawn_DelayedHomingShip %0101000000000000
        s_Spawn_DelayedHomingShip %0000010100000000
        s_Spawn_DelayedHomingShipMirror %0101000000000000
        s_Spawn_DelayedHomingShipMirror %0000010100000000
        s_LoopStart 16
            s_Spawn_BounceDiver %0000100000010000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0000000110000000
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_Slalom %0100000000000010
            s_LoopEnd
        s_LoopEnd
        s_Spawn_Harrier %0000000110000000
        s_Spawn_Harrier %0000001001000000
        s_Spawn_Harrier %0000010000100000
        s_Spawn_Harrier %0000100000010000
        s_LoopStart 16
            s_Spawn_BoxBouncer %0010000000000100
        s_LoopEnd
        s_Spawn_HeavyRocketer %0000010000100000
        s_LoopStart 32
            s_Spawn_Rebounder %0001000000001000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_HomingOrbs %0001000100010001
            s_Spawn_ItemCarrier %1000000000000001
            s_Spawn_HomingOrbs %0010001000100010
            s_Spawn_ItemCarrier %1000000000000001
            s_Spawn_HomingOrbs %0100010001000100
            s_Spawn_ItemCarrier %1000000000000001
            s_Spawn_HomingOrbs %1000100010001000
            s_Spawn_ItemCarrier %1000000000000001
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_Slalom %0010001001000100
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_Rebounder %0010001001000100
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_BoxBouncer %0010001001000100
        s_LoopEnd
        s_SpeedMask $0F
        s_LoopStart 4
            s_Spawn_HomingOrbs %0001000100010001
            s_Spawn_ItemCarrier %1000000000000001
            s_Spawn_HomingOrbs %0010001000100010
            s_Spawn_ItemCarrier %1000000000000001
            s_Spawn_HomingOrbs %0100010001000100
            s_Spawn_ItemCarrier %1000000000000001
            s_Spawn_HomingOrbs %1000100010001000
            s_Spawn_ItemCarrier %1000000000000001
        s_LoopEnd
        s_SpeedMask $07
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0100000000000010
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %0100000000000010
        s_LoopEnd
        s_Wait 8
        s_LoopStart 8
            s_Spawn_SideTurnerL %0100000000010000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SideTurnerR %0100000000010000
        s_LoopEnd
        s_Wait 8
        s_Spawn_Dasher %0000001001000000
        s_LoopStart 4
            s_LoopStart 8
                s_Spawn_Dasher %0010001001000100
            s_LoopEnd
            s_Spawn_MechSnakeHead %1000000000000001
            s_Wait 3
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DiveSideSweeper %0000001001000000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_SlalomDropper %0010000000000100
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_Slalom %0000001001000000
        s_LoopEnd
        s_Wait 8
        s_Spawn_MissileBombSeeker %0000001001000000
        s_LoopStart 16
            s_Spawn_DiveSideSweeper %0000100000010000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SideTurnerL %0000010010000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SideTurnerR %0000010010000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 6
            s_Spawn_DiveSideSweeper %0000010000100000
        s_LoopEnd
        s_SpeedMask $0F
        s_LoopStart 4
            s_Spawn_BeamDropGunnerShip %0100000000000010
            s_Spawn_BeamDropGunnerShip %0001000000001000
            s_Spawn_BeamDropGunnerShip %0000010000100000
        s_LoopEnd
        s_SpeedMask $07
        s_Wait 4
        s_LoopStart 2
            s_LoopStart 4
                s_Spawn_HomingOrbs %0000001111000000
                s_Spawn_HomingOrbs %0000110000110000
                s_Spawn_HomingOrbs %0011000000001100
                s_Spawn_HomingOrbs %1100000000000011
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_SideTurnerL %0000100000000000
                s_Spawn_SideTurnerR %0000100000000000
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000100000010000
        s_LoopEnd
        s_Spawn_BeamDropGunnerShip %0010000000000100
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %1000000000000001
        s_LoopEnd
        s_Spawn_BeamDropGunnerShip %0010000000000100
        s_LoopStart 8
            s_Spawn_SideTurnerL %0010000000000000
        s_LoopEnd
        s_Spawn_BeamDropGunnerShip %0010000000000100
        s_LoopStart 8
            s_Spawn_SideTurnerR %0010000000000000
        s_LoopEnd
        s_Spawn_BeamDropGunnerShip %0010000000000100
        s_LoopStart 8
            s_Spawn_Slalom %0100000000000010
        s_LoopEnd
        s_Spawn_BeamDropGunnerShip %0010000000000100
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %1000000000000001
        s_LoopEnd
        s_Spawn_BeamDropGunnerShip %0010000000000100
        s_LoopStart 8
            s_Spawn_SweepSpinner %0100000000000010
        s_LoopEnd
        s_Spawn_BeamDropGunnerShip %0100000000000010
        s_Jump Fight_MiniBoss6Cannon

Area1_Wave:                             ; $B1E6
        s_Spawn_HomingOrbs %0000100000010000
        s_Nop
        s_Spawn_HomingOrbs %0001000000001000
        s_Nop
        s_Spawn_HomingOrbs %0010000000000100
        s_Nop
        s_Spawn_HomingOrbs %0100000000000010
        s_Nop
        s_Return

Area2_Script:                           ; $B1F7
        s_SpeedMask $07

        s_LoadMap 24                    ; purple nebula, wavy
        s_ScrollSpeed $10
        s_StatusBarOn
        s_ShowText 6                    ; "AREA 2"
        s_PlayMusic MUSIC_TERA
        s_RasterEffect 12               ; ScrollEffect_Drift
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 5
        s_PulsePalette $01
        s_LoopStart 4
            s_LoopStart 8
                s_Spawn_SlalomDropper %0000010000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_SlalomDropper %0000000000100000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_SlalomDropper %0010001000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_SlalomDropper %0000000001000100
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_Slalom %0001000000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_Slalom %0000000000001000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 32
            s_Spawn_Slalom %0001000000001000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 2
            s_Spawn_BeamDropGunnerShip %0000000010001000
            s_LoopStart 16
                s_Spawn_MechBugDropper %0000010000000000
            s_LoopEnd
            s_Wait 8
            s_Spawn_BeamDropGunnerShip %0001000100000000
            s_LoopStart 16
                s_Spawn_MechBugDropper %0000000000100000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_Wait 8
        s_SpeedMask $01
        s_LoopStart 4
            s_Spawn_MechBugDropper %0000100000010000
            s_Spawn_BeamDropGunnerShip %0000001001000000
            s_LoopStart 7
                s_Spawn_MechBugDropper %0000100000010000
                s_Nop
            s_LoopEnd
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 4
            s_Spawn_RevengeSpinner %0010000000000100
            s_Spawn_BeamDropGunnerShip %0000001001000000
            s_LoopStart 3
                s_Spawn_RevengeSpinner %0010000000000100
                s_Nop
            s_LoopEnd
        s_LoopEnd
        s_Wait 8
        s_SpeedMask $1F
        s_LoopStart 4
            s_Spawn_BeamDropGunnerShip %0000001001000000
            s_Spawn_BeamDropGunnerShip %0000100000010000
            s_Spawn_BeamDropGunnerShip %0010000000000100
            s_Spawn_BeamDropGunnerShip %1000000000000001
        s_LoopEnd
        s_Spawn_CaltropCarrier %0000100000010000
        s_LoopStart 6
            s_Spawn_PulseBeamSweeper %0000010000000000
            s_Spawn_PulseBeamSweeper %0000000000100000
        s_LoopEnd
        s_SpeedMask $01
        s_LoopStart 4
            s_Spawn_MechBugDropper %0001000000001000
            s_Spawn_PulseBeamSweeper %0000010000000000
            s_LoopStart 7
                s_Spawn_MechBugDropper %0001000000001000
                s_Nop
            s_LoopEnd
            s_Spawn_MechBugDropper %0001000000001000
            s_Spawn_PulseBeamSweeper %0000000000100000
            s_LoopStart 7
                s_Spawn_MechBugDropper %0001000000001000
                s_Nop
            s_LoopEnd
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 4
            s_Spawn_SlalomDropper %0010000000000100
            s_Spawn_PulseBeamSweeper %0000010000000000
            s_LoopStart 3
                s_Spawn_SlalomDropper %0010000000000100
                s_Nop
            s_LoopEnd
            s_Spawn_SlalomDropper %0010000000000100
            s_Spawn_PulseBeamSweeper %0000000000100000
            s_LoopStart 3
                s_Spawn_SlalomDropper %0010000000000100
                s_Nop
            s_LoopEnd
        s_LoopEnd
        s_SpeedMask $0F
        s_LoopStart 2
            s_Spawn_PulseBeamSweeper %0000010000000000
            s_Spawn_PulseBeamSweeper %0000000000100000
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 16
            s_Spawn_SlalomType2 %0010000000000100
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 8
            s_Spawn_MechBugDropper %0000100000010000
            s_Nop
        s_LoopEnd
        s_Spawn_MechBugDropper %0000100000010000
        s_Spawn_CaltropCarrier %0010000000000100
        s_LoopStart 24
            s_Spawn_MechBugDropper %0000100000010000
            s_Nop
        s_LoopEnd
        s_Spawn_MechBugDropper %0000100000010000
        s_Spawn_CaltropCarrier %0000001001000000
        s_LoopStart 24
            s_Spawn_MechBugDropper %0000100000010000
            s_Nop
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 8
            s_LoopStart 3
                s_Spawn_SlalomType2 %0010000000000100
                s_Nop
            s_LoopEnd
            s_Spawn_SlalomType2 %0010000000000100
            s_Spawn_PulseBeamSweeper %0010000000000100
        s_LoopEnd
        s_SpeedMask $07
        s_LoopStart 8
            s_Spawn_SlalomType2 %0001000000001000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SlalomType2 %0000100000010000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SlalomType2 %0000010000100000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SlalomType2 %0000001001000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SlalomType2 %0000000110000000
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 32
            s_Spawn_SlalomType2 %0000000110000000
            s_Spawn_MechBugDropper %0000100000010000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_RevengeSpinner %0000000110000000
            s_Spawn_MechBugDropper %0000100000010000
        s_LoopEnd
        s_SpeedMask $07
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_ScreenSweeper %1000100000000000
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_ScreenSweeperMirror %1000100000000000
            s_LoopEnd
        s_LoopEnd
        s_Wait 8
        s_Spawn_CaltropCarrier %0000001001000000
        s_LoopStart 16
            s_Spawn_ScreenSweeper %1000100000000000
            s_Spawn_ScreenSweeperMirror %1000100000000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_PulseBeamSweeper %1000000000000001
            s_Wait 2
        s_LoopEnd
        s_Spawn_CaltropCarrier %0010000000000100
        s_LoopStart 32
            s_Spawn_SlalomType2 %0000010000100000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_PulseBeamSweeper %1000000000000001
            s_Wait 2
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 8
            s_Spawn_RevengeSpinner %1000000000000001
            s_Spawn_SlalomType2 %0000001001000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0100000000000010
            s_Spawn_SlalomType2 %0000001001000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0010000000000100
            s_Spawn_SlalomType2 %0000001001000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0001000000001000
            s_Spawn_SlalomType2 %0000001001000000
        s_LoopEnd
        s_SpeedMask $1F
        s_LoopStart 4
            s_Spawn_BeamDropGunnerShip %1000000000000001
            s_Spawn_BeamDropGunnerShip %0010000000000100
            s_Spawn_BeamDropGunnerShip %0000100000010000
            s_Spawn_BeamDropGunnerShip %0000001001000000
        s_LoopEnd
        s_SpeedMask $07
        s_Spawn_CaltropCarrier %0010000000000100
        s_LoopStart 8
            s_Spawn_MechBugDropper %0000000110000000
        s_LoopEnd
        s_Spawn_CaltropCarrier %0000010000100000
        s_LoopStart 48
            s_Spawn_MechBugDropper %0000000110000000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0010000000000100
        s_LoopStart 8
            s_Spawn_RevengeSpinner %1000000000000001
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0010000000000100
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0100000000000010
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0010000000000100
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0010000000000100
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0010000000000100
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0001000000001000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0010000000000100
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0000100000010000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0010000000000100
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0000010000100000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0010000000000100
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0000001001000000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0010000000000100
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0000000110000000
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 16
            s_Spawn_PulseBeamSweeper %0000010000000001
            s_Spawn_MechBugDropper %0000001001000000
            s_LoopStart 3
                s_Nop
                s_Spawn_MechBugDropper %0000001001000000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %1000000000100000
            s_Spawn_MechBugDropper %0000001001000000
            s_LoopStart 3
                s_Nop
                s_Spawn_MechBugDropper %0000001001000000
            s_LoopEnd
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_Slalom %0001000000010000
            s_LoopEnd
            s_Wait 4
            s_LoopStart 16
                s_Spawn_Slalom %0000100000001000
            s_LoopEnd
            s_Wait 4
        s_LoopEnd
        s_LoopStart 32
            s_Spawn_Slalom %0001000110001000
        s_LoopEnd
        s_Wait 4
        s_SpeedMask $07
        s_LoopStart 2
            s_Spawn_BeamDropGunnerShip %0000010000000100
            s_LoopStart 8
                s_Spawn_SlalomType2 %0010000000100000
            s_LoopEnd
            s_Spawn_BeamDropGunnerShip %0010000000100000
            s_LoopStart 8
                s_Spawn_SlalomType2 %0000010000000100
            s_LoopEnd
        s_LoopEnd
        s_Jump Fight_MiniBoss5Hatch

Area3_Script:                           ; $B488
        s_SpeedMask $07

        s_LoadMap 3                     ; green platform
        s_ScrollSpeed $10
        s_StatusBarOn
        s_ShowText 7                    ; "AREA 3"
        s_PlayMusic MUSIC_MOM
        s_ScrollSpeed $01
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 5
        s_PulsePalette $00
        s_Jump Stage3_Common

Area4_Script:                           ; $B4A0
        s_LoadMap 23                    ; starfield
        s_ScrollSpeed $10
        s_StatusBarOn
        s_ShowText 8                    ; "AREA 4"
        s_PlayMusic MUSIC_DEEPSPACE
        s_ScrollSpeed $10
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 6
        s_SpeedMask $03
        s_LoopStart 4
            s_LoopStart 16
                s_Spawn_BounceDiver %0000100000000000
            s_LoopEnd
            s_Wait 16
            s_LoopStart 16
                s_Spawn_BounceDiver %0000000000010000
            s_LoopEnd
            s_Wait 16
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_BounceDiver %0100010000000000
            s_LoopEnd
            s_Wait 16
            s_LoopStart 16
                s_Spawn_BounceDiver %0000000000100010
            s_LoopEnd
            s_Wait 16
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_DiveBomber %0001000000000000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %1000000000000001
            s_LoopStart 16
                s_Spawn_DiveBomberMirror %0001000000000000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %1000000000000001
        s_LoopEnd
        s_Wait 16
        s_SpeedMask $01
        s_LoopStart 32
            s_Spawn_DiveBomber %0001000000000000
            s_Spawn_DiveBomberMirror %0001000000000000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %1000000000000001
        s_SpeedMask $03
        s_LoopStart 8
            s_Spawn_DropRocket %1000000000000001
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DropRocket %0100000000000010
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DropRocket %0010000000000100
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DropRocket %0001000000001000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DropRocket %0000100000010000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DropRocket %0000010000100000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DropRocket %0000001001000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DropRocket %0000000110000000
        s_LoopEnd
        s_SpeedMask $01
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0000100000000000
                s_Spawn_DiveSideSweeperMirror %0000000000010000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 16
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0000000000010000
                s_Spawn_DiveSideSweeperMirror %0000100000000000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 16
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %1000000000000000
                s_Spawn_DiveSideSweeperMirror %0000000000000001
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 16
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0000000000000001
                s_Spawn_DiveSideSweeperMirror %1000000000000000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 16
        s_LoopEnd
        s_SpeedMask $03
        s_Wait 8
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_ScreenSweeper %1000100000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_ScreenSweeperMirror %1000100000000000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 4
            s_LoopStart 4
                s_Spawn_SlalomDropper %0000001000000000
                s_Spawn_DropRocket %1001000000001001
            s_LoopEnd
            s_LoopStart 4
                s_Spawn_SlalomDropper %0000000001000000
                s_Spawn_DropRocket %1001000000001001
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_SweepSpinner %1000000000000001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_BoxBouncer %1000000000000000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0100000000000010
        s_LoopStart 16
            s_Spawn_BoxBouncer %0000100000000000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0100000000000010
        s_LoopStart 16
            s_Spawn_BoxBouncer %0000000010000000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0100000000000010
        s_LoopStart 16
            s_Spawn_BoxBouncer %0000000000001000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0100000000000010

        s_LoadMap 23                    ; starfield
        s_SpeedMask $03
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_BounceDiver %0100010000000000
            s_LoopEnd
            s_Spawn_BeamDropGunnerShip %0000000000100010
            s_Wait 8
            s_LoopStart 8
                s_Spawn_BounceDiver %0000000000100010
            s_LoopEnd
            s_Spawn_BeamDropGunnerShip %0100010000000000
            s_Wait 8
        s_LoopEnd
        s_LoopStart 32
            s_Spawn_BounceDiver %0100000000000010
            s_Spawn_BounceDiver %0000010000100000
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_DropRocket %1000100000010001
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_DropRocket %0100010000100010
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_DropRocket %0010001001000100
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_DropRocket %0001000110001000
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_BoxBouncer %1000000000000001
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0100000000000010
        s_LoopStart 8
            s_Spawn_BoxBouncer %0000100000010000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0100000000000010
        s_LoopStart 8
            s_Spawn_BoxBouncer %0100000000000010
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0100000000000010
        s_LoopStart 8
            s_Spawn_BoxBouncer %0000010000100000
        s_LoopEnd
        s_Spawn_PulseBeamSweeper %0100000000000010
        s_SpeedMask $01
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0001000000000000
                s_Spawn_DiveSideSweeperMirror %0000000000001000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 16
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0000000000001000
                s_Spawn_DiveSideSweeperMirror %0001000000000000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 16
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0000000100000000
                s_Spawn_DiveSideSweeperMirror %0000000010000000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 16
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0000000010000000
                s_Spawn_DiveSideSweeperMirror %0000000100000000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 16
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 16
            s_Spawn_DropRocket %1000100000010001
            s_Nop
            s_Spawn_DropRocket %0100010000100010
            s_Spawn_SlalomDropper %0000000100000000
            s_Spawn_DropRocket %1000100000010001
            s_Nop
            s_Spawn_DropRocket %0100010000100010
            s_Spawn_SlalomDropper %0000000010000000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_SweepSpinner %0000100000010000
        s_LoopEnd
        s_Wait 8
        s_SpeedMask $01
        s_LoopStart 16
            s_Spawn_ScreenSweeper %1000000000000000
            s_Spawn_ScreenSweeperMirror %1000000000000000
        s_LoopEnd
        s_SpeedMask $01
        s_LoopStart 32
            s_Spawn_DiveBomber %0001000000000000
            s_Spawn_DropRocket %0000001001000000
            s_Spawn_DiveBomberMirror %0001000000000000
            s_Spawn_DropRocket %0000100000010000
        s_LoopEnd
        s_LoopStart 32
            s_Spawn_SlalomDropper %0000000000000100
            s_Spawn_DropRocket %0000001001000000
            s_Spawn_SlalomDropper %0010000000000000
            s_Spawn_DropRocket %0000100000010000
        s_LoopEnd
        s_LoopStart 8
            s_LoopStart 3
                s_Spawn_SlalomDropper %0000000000000100
                s_Nop
                s_Spawn_SlalomDropper %0010000000000000
                s_Nop
            s_LoopEnd
            s_Spawn_SlalomDropper %0000000000000100
            s_Nop
            s_Spawn_SlalomDropper %0010000000000000
            s_Spawn_BeamDropGunnerShip %0000010000100000
        s_LoopEnd
        s_LoopStart 8
            s_LoopStart 3
                s_Spawn_DropRocket %1010000000000101
                s_Nop
                s_Spawn_DropRocket %1010000000000101
                s_Nop
            s_LoopEnd
            s_Spawn_DropRocket %1010000000000101
            s_Nop
            s_Spawn_DropRocket %1010000000000101
            s_Spawn_BeamDropGunnerShip %0000010000100000
        s_LoopEnd

        s_LoadMap 23                    ; starfield
        s_SpeedMask $03
        s_LoopStart 16
            s_Spawn_DropRocket %1010100000010101
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DropRocket %0010101001010100
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DropRocket %0000101111010000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DropRocket %0000011111100000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DropRocket %0000101111010000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DropRocket %0010101001010100
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DropRocket %1010100000010101
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_SlalomDropper %0000100000000000
                s_Spawn_BounceDiver %0000000000010000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_SlalomDropper %0000000000010000
                s_Spawn_BounceDiver %0000100000000000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SlalomDropper %0000001001000000
            s_Spawn_BounceDiver %0100000000000010
        s_LoopEnd
        s_Wait 16
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_SweepSpinner %0000010000000000
                s_Spawn_ScreenSweeper %0001000000000000
            s_LoopEnd
            s_LoopStart 16
                s_Spawn_SweepSpinner %0000000001000000
                s_Spawn_ScreenSweeperMirror %0001000000000000
            s_LoopEnd
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %1000100000000000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 8
            s_LoopStart 8
                s_Spawn_DiveSideSweeper %0000000000010001
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 8
            s_LoopStart 8
                s_Spawn_DiveSideSweeperMirror %1000100000000000
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 8
            s_LoopStart 8
                s_Spawn_DiveSideSweeperMirror %0000000000010001
            s_LoopEnd
            s_Spawn_PulseBeamSweeper %0100000000000010
            s_Wait 8
        s_LoopEnd
        s_Jump Fight_Boss3LaserWhip

Area5_Script:                           ; $B782
        s_SpeedMask $07

        s_LoadMap 1                     ; purple nebula, wavy
        s_StatusBarOn
        s_SolidBackground $00
        s_ShowText 9                    ; "AREA 5"
        s_PlayMusic MUSIC_JETTER
        s_RasterEffect 11               ; ScrollEffect_ScrollDown
        s_Wait 2
        s_FadeIn $70
        s_Wait 6
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_SideArcer %1000000000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_SideArcer %0000000000000001
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_SideArcer %1000000000000001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_SlalomType2 %0000100000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_SlalomType2 %0000000000010000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_SlalomType2 %0000100000010000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 8
            s_Spawn_PodEscort %0000100000010000
            s_Wait 2
        s_LoopEnd
        s_Wait 16
        s_Spawn_HeavyRocketer %0000000001000000
        s_Wait 8
        s_LoopStart 16
            s_Spawn_Splitter %0001000000000000
        s_LoopEnd
        s_Wait 8
        s_Spawn_SpinGunner %0001000000000000
        s_Wait 8
        s_Spawn_HeavyRocketer %0000001000000000
        s_Wait 8
        s_LoopStart 16
            s_Spawn_Splitter %0000000000001000
        s_LoopEnd
        s_Wait 8
        s_Spawn_SpinGunner %0000000000001000
        s_Wait 8
        s_Spawn_HeavyRocketer %0000001001000000
        s_Wait 8
        s_LoopStart 16
            s_Spawn_Splitter %0001000000001000
        s_LoopEnd
        s_Wait 8
        s_Spawn_SpinGunner %0001000000001000
        s_Wait 8
        s_SpeedMask $3F
        s_Spawn_Battleship %0100000000000000
        s_Spawn_BeamDropGunnerShip %0010001000100010
        s_Spawn_OrbitRing %0000000000000001
        s_Spawn_Battleship %0000000000000010
        s_Spawn_BeamDropGunnerShip %0100010001000100
        s_Spawn_OrbitRing %1000000000000000
        s_Spawn_Lancer $40, %0000000000001111
        s_Spawn_MechSnakeHead %1000000000000001
        s_Spawn_BombSprayer %0000010000100000
        s_Spawn_Lancer $40, %1111000000000000
        s_Spawn_MechSnakeHead %1000000000000001
        s_Spawn_BombSprayer %0010000000000100
        s_Spawn_Lancer $40, %0000001111000000
        s_Spawn_LaserCannonShip %0001000000001000
        s_Spawn_LaserCannonShip %0000010000100000
        s_LoopStart 4
            s_Spawn_BeamDropGunnerShip %0100010001000100
            s_Spawn_BeamDropGunnerShip %0001000100010001
        s_LoopEnd
        s_Spawn_LaserOrbJuggler %0001000000000000
        s_Spawn_Lancer $50, %0000000000001111
        s_Spawn_HeavyRocketer %0010001000000000
        s_Spawn_BombSprayer %0010001000000000
        s_Spawn_Lancer $40, %0000000011110000
        s_Spawn_CaltropCarrier %0010001000000000
        s_Spawn_LaserOrbJuggler %0000000000001000
        s_Spawn_Lancer $50, %1111000000000000
        s_Spawn_HeavyRocketer %0000000001000100
        s_Spawn_BombSprayer %0000000001000100
        s_Spawn_Lancer $40, %0000111100000000
        s_Spawn_CaltropCarrier %0000000001000100
        s_Spawn_Battleship %0001000000001000
        s_Spawn_PulseBeamSweeper %1000100000010001
        s_Spawn_MechArm %1000000000000000
        s_Spawn_LaserCannonShip %0001000000000100
        s_Spawn_Lancer $20, %1111000000001111
        s_Spawn_HeavyRocketer %0000001001000000
        s_Spawn_CaltropCarrier %0010000000000100
        s_Spawn_BombSprayer %0000001001000000
        s_Spawn_OrbitRing %0010000000000100
        s_SpeedMask $07
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_SlalomType2 %0010100000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_SlalomType2 %0000000000010100
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_SlalomType2 %0010100000010100
        s_LoopEnd
        s_Wait 8
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_SideArcer %1000100000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_SideArcer %0000000000010001
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_SideArcer %1000100000010001
        s_LoopEnd
        s_Wait 8
        s_Call Fight_Boss4Form1ClusterBomber
        s_SpeedMask $07

        s_LoadMap 5                     ; blue nebula
        s_ScrollSpeed $10
        s_SolidBackground $00
        s_StatusBarOn
        s_PlayMusic MUSIC_MOM
        s_RasterEffect 12               ; ScrollEffect_Drift
        s_Wait 2
        s_FadeIn $70
        s_Wait 6
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_Dasher %0000100000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_Dasher %0000000000010000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_Dasher %0000100000010000
        s_LoopEnd
        s_Wait 8
        s_SetPalette0 $33, $13, $03
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_MechBugDropper %0000100000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_MechBugDropper %0000000000010000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_MechBugDropper %0000100000010000
        s_LoopEnd
        s_Wait 8
        s_SetPalette0 $35, $15, $05
        s_SpeedMask $0F
        s_LoopStart 8
            s_Spawn_PulseBeamSweeper %0001000000000001
            s_Spawn_PulseBeamSweeper %1000000000001000
        s_LoopEnd
        s_SetPalette0 $37, $17, $07
        s_SpeedMask $3F
        s_Spawn_Lancer $20, %0010100000010100
        s_Spawn_MissileBombSeeker %0000100000010000
        s_Spawn_Lancer $20, %0000010110100000
        s_Spawn_MissileBombSeeker %0000001001000000
        s_Spawn_Lancer $20, %1001000000001001
        s_Spawn_MissileBombSeeker %0010000000000100
        s_Spawn_Lancer $20, %0100001001000010
        s_SetPalette0 $39, $19, $09
        s_Spawn_Lancer $60, %0010100000010100
        s_Spawn_HeavyRocketer %0000100000010000
        s_Spawn_Lancer $60, %0000010110100000
        s_Spawn_BombSprayer %0000001001000000
        s_Spawn_Lancer $60, %1001000000001001
        s_Spawn_HeavyRocketer %0010000000000100
        s_Spawn_Lancer $60, %0100001001000010
        s_SetPalette0 $3B, $1B, $0B
        s_Spawn_Lancer $40, %0010100000010100
        s_Spawn_BombSprayer %0000100000010000
        s_Spawn_Lancer $40, %0000010110100000
        s_Spawn_HeavyRocketer %0000001001000000
        s_Spawn_Lancer $40, %1001000000001001
        s_Spawn_BombSprayer %0010000000000100
        s_Spawn_Lancer $40, %0100001001000010
        s_SetPalette0 $32, $12, $02
        s_SpeedMask $0F
        s_LoopStart 8
            s_Spawn_PulseBeamSweeper %0000100000000010
            s_Spawn_PulseBeamSweeper %0100000000010000
        s_LoopEnd
        s_SetPalette0 $34, $14, $04
        s_LoopStart 2
            s_Spawn_BeamDropGunnerShip %0000100010001000
            s_Spawn_BeamDropGunnerShip %0000010001000100
            s_Spawn_BeamDropGunnerShip %0010001000100000
            s_Spawn_BeamDropGunnerShip %0001000100010000
        s_LoopEnd
        s_SetPalette0 $34, $14, $04
        s_SpeedMask $3F
        s_LoopStart 2
            s_Spawn_BeamStraferShip 32, 48
            s_Spawn_Lancer $10, %1111000000000000
            s_Spawn_BeamStraferShip 80, 80
            s_Spawn_Lancer $10, %0000111100000000
            s_Spawn_BeamStraferShip 128, 112
            s_Spawn_Lancer $10, %0000000011110000
            s_Spawn_BeamStraferShip 176, 144
            s_Spawn_Lancer $10, %0000000000001111
        s_LoopEnd
        s_Wait 4
        s_SetPalette0 $36, $16, $06
        s_SpeedMask $0F
        s_LoopStart 2
            s_Spawn_LaserCannonShip %0000000010000000
            s_Spawn_LaserCannonShip %0000000000100000
            s_Spawn_LaserCannonShip %0000000000001000
            s_Spawn_LaserCannonShip %0000000100000000
            s_Spawn_LaserCannonShip %0000010000000000
            s_Spawn_LaserCannonShip %0001000000000000
            s_Spawn_HeavyRocketer %0000001001000000
            s_Wait 4
            s_Spawn_CaltropCarrier %0000100000010000
            s_Wait 4
            s_Spawn_BombSprayer %0010000000000100
            s_Wait 4
        s_LoopEnd
        s_Spawn_LaserCannonShip %0000000110000000
        s_Spawn_LaserCannonShip %0000010000100000
        s_Spawn_LaserCannonShip %0001000000001000
        s_WaitEnemiesGone
        s_SpeedMask $03
        s_SetPalette0 $36, $16, $06
        s_Spawn_Lancer $10, %1000000000000001
        s_Spawn_Lancer $10, %0100000000000010
        s_Spawn_Lancer $10, %0010000000000100
        s_Spawn_Lancer $10, %0001000000001000
        s_Spawn_Lancer $10, %0000100000010000
        s_Spawn_Lancer $10, %0000010000100000
        s_Spawn_Lancer $10, %0000001001000000
        s_Spawn_Lancer $10, %0000000110000000
        s_Spawn_Lancer $30, %0000000110000000
        s_Spawn_Lancer $30, %0000001001000000
        s_Spawn_Lancer $30, %0000010000100000
        s_Spawn_Lancer $30, %0000100000010000
        s_Spawn_Lancer $30, %0001000000001000
        s_Spawn_Lancer $30, %0010000000000100
        s_Spawn_Lancer $30, %0100000000000010
        s_Spawn_Lancer $30, %1000000000000001
        s_WaitEnemiesGone
        s_SetPalette0 $38, $18, $08
        s_Spawn_MissileStrafer 32, 32
        s_Spawn_MissileStrafer 224, 64
        s_Spawn_MissileStrafer 64, 96
        s_Spawn_MissileStrafer 192, 128
        s_WaitEnemiesGone
        s_SetPalette0 $3A, $1A, $0A
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_MechBugDropper %0001001000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_MechBugDropper %0000000001001000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 32
            s_Spawn_MechBugDropper %0001001001001000
        s_LoopEnd
        s_Wait 8
        s_SetPalette0 $31, $11, $01
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_Dasher %0001001000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_Dasher %0000000001001000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 32
            s_Spawn_Dasher %0001001001001000
        s_LoopEnd
        s_Wait 8
        s_Jump Fight_MiniBoss7Warper

; Banner "AREA 6": the bosses again.
Area6_Script:                           ; $BA90
        s_LoadMap 4                     ; starfield
        s_StatusBarOn
        s_ScrollSpeed $10
        s_ShowText 10                   ; "AREA 6"
        s_PlayMusic MUSIC_HYDE
        s_ScrollSpeed $01
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 6
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_DiveSideSweeper %0000010000100000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_DiveSideSweeper %0100000000000010
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_BounceDiver %0001010100000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_BounceDiver %0000000010101000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_Call Fight_Boss2Gunship
        s_Call Area6_Interlude
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_SlalomDropper %0001010100000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_SlalomDropper %0000000010101000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_Rebounder %0001010100000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_Rebounder %0000000010101000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_Call Fight_MiniBoss5Hatch
        s_Call Area6_Interlude
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_ScreenSweeper %1000100010000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_ScreenSweeperMirror %1000100010000000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_DiveSideSweeperMirror %0000000000000001
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_DiveSideSweeperMirror %1000000000000000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DiveSideSweeperMirror %1000000000000001
        s_LoopEnd
        s_Call Fight_Boss1Arms
        s_Call Area6_Interlude
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_Slalom %1000100010000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_Slalom %0000000100010001
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_DiveBomber %0001000000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_DiveBomberMirror %0001000000000000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_Call Fight_Boss3LaserWhip
        s_Call Area6_Interlude
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_SideTurnerL %1000100010000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_SideTurnerR %1000100010000000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_Call Fight_MiniBoss6Cannon
        s_Call Area6_Interlude
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_Dasher %1000100010000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_Dasher %0000000100010001
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_HomingOrbs %0010001000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_HomingOrbs %0000000001000100
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_Call Fight_MiniBoss7Warper
        s_Call Area6_Interlude
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_BoxBouncer %1000100010001000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_BoxBouncer %0001000100010001
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_MechBugDropper %0000100010001000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_MechBugDropper %0001000100010000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_Call Fight_Boss4Form2Turrets
        s_Call Area6_Interlude
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_SlalomType2 %0010001000100000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_SlalomType2 %0000010001000100
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_SideArcer %1001001000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_SideArcer %0000000001001001
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_Call Fight_MiniBoss8Beams
        s_Call Area6_Interlude
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_Splitter %0001001001000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_Splitter %0000001001001000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_DropRocket %0001001001000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_DropRocket %0000001001001000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_Call Fight_MiniBoss9Rammer
        s_Call Area6_Interlude
        s_LoopStart 16
            s_Spawn_DiveSideSweeper %0100010000100010
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_BounceDiver %0001010000101000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_ScreenSweeper %1000100010000000
            s_Spawn_ScreenSweeperMirror %1000100010000000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_DiveSideSweeperMirror %1001000000001001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_Slalom %1000100000010001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_DiveBomber %0001000000000000
            s_Spawn_DiveBomberMirror %0001000000000000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_SideTurnerL %1000100010000000
            s_Spawn_SideTurnerR %1000100010000000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_Dasher %1000100000010001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_HomingOrbs %1000100000010001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_BoxBouncer %1000100000010001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_MechBugDropper %0010001001000100
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_SlalomType2 %0010001001000100
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_SideArcer %1000100000010001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_DropRocket %1010101010101010
            s_Spawn_DropRocket %0101010101010101
        s_LoopEnd
        s_Jump Fight_MiniBoss10Tentacles

Area6_Interlude:                        ; $BC9B
        s_LoadMap 4                     ; starfield
        s_StatusBarOn
        s_ScrollSpeed $10
        s_Nop
        s_PlayMusic MUSIC_HYDE
        s_ScrollSpeed $01
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 6
        s_Return

Area7_Script:                           ; $BCAC
        s_SpeedMask $07

        s_LoadMap 2                     ; corridor
        s_ScrollSpeed $10
        s_StatusBarOn
        s_ShowText 11                   ; "AREA 7"
        s_PlayMusic MUSIC_RECCA
        s_ScrollSpeed $04
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 6
        s_PulsePalette $01
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_BoxBouncer %0000100000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_BoxBouncer %0000000000010000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_BoxBouncer %0000100000010000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_SweepSpinner %0000000000000001
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_SweepSpinner %1000000000000000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_BoxBouncer %1000100000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_BoxBouncer %0000000000010001
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_SweepSpinner %0000000000010001
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_SweepSpinner %1000100000000000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 4
                s_Spawn_SpiralShooter %0000000000010000
                s_Nop
            s_LoopEnd
            s_Wait 8
            s_LoopStart 4
                s_Spawn_SpiralShooter %0000100000000000
                s_Nop
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_SweepSpinner %0000000010000000
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_SweepSpinner %0000000100000000
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_TakeoffGunner %0000000000010000
            s_Wait 3
            s_Spawn_TakeoffGunner %0000100000000000
            s_Wait 3
        s_LoopEnd
        s_Wait 16
        s_LoopStart 64
            s_Spawn_SweepSpinner %0010001001000100
        s_LoopEnd
        s_Wait 8
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_BoxBouncer %0001000100010001
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_BoxBouncer %1000100010001000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_AimedShooter %0000100000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 16
                s_Spawn_AimedShooter %0000000000010000
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_AimedShooter %0100100000000000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_AimedShooter %0000000000010010
        s_LoopEnd
        s_Wait 8
        s_WaitMapEnd
        s_RasterEffect 1                ; ScrollEffect_WaveGrow
        s_SpeedMask $00
        s_Spawn_TripleGunship 240, 64
        s_Spawn_TripleGunship 16, 64
        s_Wait 64
        s_Spawn_TripleGunship 208, 96
        s_Spawn_TripleGunship 48, 96
        s_Wait 64
        s_Spawn_TripleGunship 176, 128
        s_Spawn_TripleGunship 80, 128
        s_Wait 64
        s_Spawn_TripleGunship 144, 160
        s_Spawn_TripleGunship 112, 160
        s_SpeedMask $07
        s_LoopStart 16
            s_Spawn_AimedShooter %0100000000000010
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_AimedShooter %0001000000001000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_AimedShooter %0000010000100000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_AimedShooter %0000000110000000
        s_LoopEnd
        s_Wait 8
        s_WaitEnemiesGone
        s_Spawn_Serpent
        s_ToggleRun
        s_RasterEffect 2                ; ScrollEffect_WaveShrink
        s_LoopStart 16
            s_Spawn_SpiralShooter %1000100000010001
            s_Nop
        s_LoopEnd
        s_RasterEffect 0                ; ScrollEffect_None
        s_ScrollSpeed $FF
        s_LoopStart 8
            s_Spawn_Turret2 %0001000000001000
            s_Wait 3
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_Turret2 %0001000000001000
            s_Spawn_SpiralShooter %1000000000000001
            s_Nop
            s_Spawn_SpiralShooter %1000000000000001
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_Turret2 %0001000000001000
            s_Spawn_SpiralShooter %0010000000000100
            s_Nop
            s_Spawn_SpiralShooter %0010000000000100
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_Turret2 %0001000000001000
            s_Spawn_SpiralShooter %0000100000010000
            s_Nop
            s_Spawn_SpiralShooter %0000100000010000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_Turret2 %0001000000001000
            s_Spawn_SpiralShooter %0000001001000000
            s_Nop
            s_Spawn_SpiralShooter %0000001001000000
        s_LoopEnd
        s_Wait 8
        s_Spawn_DropGunner %0000010000100000
        s_Wait 3
        s_Spawn_DropGunner %0001000000001000
        s_Wait 3
        s_Spawn_DropGunner %0100000000000010
        s_Wait 3
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_Harrier %0000010000000000
            s_LoopEnd
            s_Spawn_DropGunner %0000010000100000
            s_Wait 3
            s_Spawn_DropGunner %0001000000001000
            s_Wait 3
            s_Spawn_DropGunner %0100000000000010
            s_Wait 3
            s_LoopStart 8
                s_Spawn_Harrier %0000000000100000
            s_LoopEnd
            s_Spawn_DropGunner %0000010000100000
            s_Wait 3
            s_Spawn_DropGunner %0001000000001000
            s_Wait 3
            s_Spawn_DropGunner %0100000000000010
            s_Wait 3
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_Harrier %0000010000100000
        s_LoopEnd
        s_Wait 16
        s_LoopStart 2
            s_LoopStart 16
                s_Spawn_RevengeSpinner %0100100000000000
            s_LoopEnd
            s_LoopStart 16
                s_Spawn_RevengeSpinner %0000000000010010
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_ParkedFighter %0001000000001000
            s_Wait 3
        s_LoopEnd
        s_LoopStart 32
            s_Spawn_ParkedFighter %0001000000001000
            s_Spawn_MechSnakeHead %1000000000000001
            s_Spawn_ItemCarrier %0001000000001000
            s_Spawn_MechSnakeHead %1000000000000001
        s_LoopEnd
        s_Wait 16
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_ScrollSpeed $FE
        s_ScrollSpeed $FC
        s_ScrollSpeed $FA
        s_ScrollSpeed $F8
        s_ScrollSpeed $F6
        s_ScrollSpeed $F4
        s_ScrollSpeed $F2
        s_ScrollSpeed $F0
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_BoxBouncer %1000000000000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_BoxBouncer %0000000000000001
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_BoxBouncer %1000000000000001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_SpiralShooter %0001001001001000
        s_LoopEnd
        s_ScrollSpeed $F2
        s_ScrollSpeed $F4
        s_ScrollSpeed $F6
        s_ScrollSpeed $F8
        s_ScrollSpeed $FA
        s_ScrollSpeed $FC
        s_ScrollSpeed $FE
        s_ScrollSpeed $FF
        s_RasterEffect 0                ; ScrollEffect_None
        s_ScrollStop
        s_RasterEffect 3                ; ScrollEffect_ShakeGrow
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0101000000001010
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0001010000101000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_RevengeSpinner %0000010110100000
        s_LoopEnd
        s_Wait 4
        s_WaitEnemiesGone
        s_Spawn_SerpentB
        s_ToggleRun
        s_RasterEffect 4                ; ScrollEffect_ShakeShrink
        s_LoopStart 8
            s_Spawn_AimedShooter %0100000000000010
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_AimedShooter %0101000000001010
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_AimedShooter %0001010000101000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_AimedShooter %0000010110100000
        s_LoopEnd
        s_RasterEffect 0                ; ScrollEffect_None
        s_ScrollSpeed $01
        s_SpeedMask $1F
        s_LoopStart 8
            s_Spawn_LaserTurret %0001000000001000
            s_Nop
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_LaserTurret %0001000000001000
            s_Spawn_MechSnakeHead %1000000000000001
        s_LoopEnd
        s_SpeedMask $07
        s_Wait 16
        s_ScrollSpeed $02
        s_ScrollSpeed $03
        s_ScrollSpeed $04
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_Harrier %0000010000000000
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_Harrier %0000000000100000
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_Harrier %0100000000000000
            s_LoopEnd
            s_LoopStart 8
                s_Spawn_Harrier %0000000000000010
            s_LoopEnd
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_TakeoffGunner %0010000000100000
            s_Wait 3
            s_Spawn_TakeoffGunner %0000010000000100
            s_Wait 3
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_AimedShooter %1000000010000000
            s_Spawn_AimedShooter %0100000001000000
            s_Spawn_AimedShooter %0010000000100000
            s_Spawn_AimedShooter %0001000000010000
            s_Spawn_AimedShooter %0000100000001000
            s_Spawn_AimedShooter %0000010000000100
            s_Spawn_AimedShooter %0000001000000010
            s_Spawn_AimedShooter %0000000100000001
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_RevengeSpinner %1000000010000000
            s_Spawn_RevengeSpinner %0100000001000000
            s_Spawn_RevengeSpinner %0010000000100000
            s_Spawn_RevengeSpinner %0001000000010000
            s_Spawn_RevengeSpinner %0000100000001000
            s_Spawn_RevengeSpinner %0000010000000100
            s_Spawn_RevengeSpinner %0000001000000010
            s_Spawn_RevengeSpinner %0000000100000001
        s_LoopEnd
        s_Spawn_SquadLeader
        s_Wait 64
        s_ScrollSpeed $04
        s_ScrollSpeed $03
        s_ScrollSpeed $02
        s_ScrollSpeed $01
        s_Spawn_ClawArm %0001000000000000
        s_Nop
        s_Spawn_ClawArm %0000000000001000
        s_Nop
        s_Spawn_ClawArm %0000000100000000
        s_Nop
        s_ScrollStop
        s_LoopStart 16
            s_Spawn_SweepSpinner %1000000010000000
            s_Spawn_SweepSpinner %0000000100000001
        s_LoopEnd
        s_Wait 8
        s_LoopStart 4
            s_LoopStart 5
                s_Spawn_RevengeSpinner %0100010000100010
            s_LoopEnd
            s_KillAll $00
        s_LoopEnd
        s_Wait 7
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_BoxBouncer %1000100010000000
            s_LoopEnd
            s_Wait 8
            s_LoopStart 8
                s_Spawn_BoxBouncer %0000000100010001
            s_LoopEnd
            s_Wait 8
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_Harrier %0100000000000000
                s_Spawn_AimedShooter %0000010000000000
            s_LoopEnd
            s_Wait 16
            s_LoopStart 8
                s_Spawn_Harrier %0000000000000010
                s_Spawn_AimedShooter %0000000000100000
            s_LoopEnd
            s_Wait 16
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_Harrier %0100000000000010
                s_Spawn_AimedShooter %0000010000100000
            s_LoopEnd
            s_Wait 16
        s_LoopEnd
        s_Wait 64
        s_Jump Fight_FinalBoss

; no reader found: $BFE7-$BFFF
; Loose script bytes: two jumps to an old address, then pieces of commands.
        .byte $7A, $81, $FC, $7A, $81, $FC, $80, $80, $01, $01, $01, $71, $67, $08, $70, $04
        .byte $70, $05, $21, $22, $44, $71, $64, $00, $71
