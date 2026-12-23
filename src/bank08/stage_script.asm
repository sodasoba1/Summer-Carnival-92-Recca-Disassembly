; Stage script, part 1
; bank 8, $97C8-$9FFF

; All modes begin here.
Script_Start:                           ; $97C8
        s_DemoGameOver
        s_PulsePalette $02
        s_PlayMusic MUSIC_INTRO
        s_Wait 4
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
        s_Wait 8
        s_FadeOut $70
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_RasterEffect 0                ; ScrollEffect_None
        s_SpeedMask $07
        s_GotoStage

; Start points for Cmd_GotoStage. Each one falls through to the next.
Sequence_Stage1:                        ; $97FA
        s_Call Stage1_Part1
        s_Call Stage1_Part2

; Entry for start_stage = 1.
Sequence_Stage2:                        ; $9800
        s_Call Stage2_Script

; Entry for start_stage = 2.
Sequence_Stage3:                        ; $9803
        s_Call Stage3_Script

; Entry for start_stage = 3.
Sequence_Stage4:                        ; $9806
        s_Call Stage4_Script

; Entry for start_stage = 11.
Sequence_Ending:                        ; $9809
        s_Jump Ending_Script

; Entry for start_stage = 4.
Sequence_Area1:                         ; $980C
        s_Call Area1_Script

; Entry for start_stage = 5.
Sequence_Area2:                         ; $980F
        s_Call Area2_Script

; Entry for start_stage = 6.
Sequence_Area3:                         ; $9812
        s_Call Area3_Script

; Entry for start_stage = 7.
Sequence_Area4:                         ; $9815
        s_Call Area4_Script

; Entry for start_stage = 8.
Sequence_Area5:                         ; $9818
        s_Call Area5_Script

; Entry for start_stage = 9.
Sequence_Area6:                         ; $981B
        s_Call Area6_Script

; Entry for start_stage = 10.
Sequence_Area7:                         ; $981E
        s_Call Area7_Script
        s_Jump Ending_Script

; Entry for Score Attack and Time Attack.
Sequence_Timed:                         ; $9824
        s_ShowStart

Sequence_TimedLoop:                     ; $9825
        s_Call Timed_Part1
        s_Call Timed_Part2
        s_Jump Sequence_TimedLoop

; Banner "STAGE 1".
Stage1_Part1:                           ; $982E
        s_LoadMap 0                     ; starfield
        s_ScrollSpeed $10
        s_StatusBarOn
        s_ShowText 0                    ; "STAGE 1"
        s_PlayMusic MUSIC_JETTER
        s_ScrollSpeed $01
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 4
        s_PulsePalette $00
        s_LoopStart 8
            s_Spawn_BounceDiver %0001000000000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_BounceDiver %0000000000001000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_BounceDiver %0100010000000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_BounceDiver %0000000001000100
        s_LoopEnd
        s_Wait 6
        s_LoopStart 8
            s_Spawn_Rebounder %0000001001000000
            s_Spawn_DiveBomber %1000000000000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_Rebounder %0011000000000110
            s_Spawn_DiveBomberMirror %0001000000000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 6
            s_Spawn_DiveSideSweeper %1000100000000000
        s_LoopEnd
        s_Wait 6
        s_LoopStart 6
            s_Spawn_DiveSideSweeper %0000000000010001
        s_LoopEnd
        s_Wait 5
        s_LoopStart 6
            s_Spawn_DiveSideSweeper %0010001000000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 6
            s_Spawn_DiveSideSweeper %0000000001000100
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SweepSpinner %0000010001000000
        s_LoopEnd
        s_Spawn_DiveSideSweeper %1000000000000001
        s_Spawn_DiveSideSweeper %0000100000010000
        s_Spawn_DiveSideSweeper %0000010000100000
        s_Spawn_DiveSideSweeper %0000001001000000
        s_Spawn_DiveSideSweeper %0000000110000000
        s_Wait 6
        s_LoopStart 8
            s_Spawn_BounceDiver %0100000000000100
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_BounceDiver %0000001000100000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_BounceDiver %0001000000001000
        s_LoopEnd
        s_Spawn_MissileBombSeeker %0000000100000000
        s_Spawn_Battleship %0100000000000000
        s_LoopStart 8
            s_Spawn_SlalomDropper %0000010001000000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_Slalom %1000000000000001
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_SlalomDropper %0001000000001000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_Slalom %0000001000100000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_SlalomDropper %0000000100010000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_Slalom %0100000000000100
        s_LoopEnd
        s_Wait 6
        s_Spawn_DiveSideSweeper %0000000010000000
        s_Spawn_DiveSideSweeper %0000000110000000
        s_Spawn_DiveSideSweeper %0000001001000000
        s_Spawn_DiveSideSweeper %0000010000100000
        s_Spawn_DiveSideSweeper %0000100000110000
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000000110000000
        s_LoopEnd
        s_Spawn_DiveSideSweeper %1000000000000001
        s_Spawn_DiveSideSweeper %0000100000010000
        s_Spawn_DiveSideSweeper %0000010000100000
        s_Spawn_DiveSideSweeper %0000001001000000
        s_Spawn_DiveSideSweeper %0000000110000000
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0001000000001000
        s_LoopEnd
        s_Wait 8
        s_LoopStart 16
            s_Spawn_SlalomDropper %0000010000100000
        s_LoopEnd
        s_Wait 6
        s_LoopStart 8
            s_Spawn_HomingOrbs %0010001000100010
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_SlalomDropper %0010000000000100
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_Slalom %0000001001000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_Slalom %0000010000100000
        s_LoopEnd
        s_Spawn_DropGunner %0010000000000010
        s_Wait 3
        s_Spawn_DropGunner %0000010001000000
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000010000100000
        s_LoopEnd
        s_Wait 4
        s_Spawn_HeavyRocketer %0000010000100000
        s_Spawn_Harrier %0000001001000000
        s_Wait 5
        s_Spawn_Harrier %0000100000010000
        s_Wait 5
        s_Spawn_Harrier %0010000000000100
        s_Wait 5
        s_LoopStart 8
            s_Spawn_Rebounder %0000001001000000
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_Rebounder %0010000000000100
        s_LoopEnd
        s_Jump Fight_Boss1Arms

; no reader found: $9971-$9981
; A script subroutine that nothing calls: s_Spawn_HomingOrbs with the masks $0810, $1008, $2004
; and $4002, an s_Nop after each, then s_Return.
        .byte $33, $10, $08, $7F, $33, $08, $10, $7F, $33, $04, $20, $7F, $33, $02, $40, $7F
        .byte $79

; Ends with Boss1Arms.
Stage1_Part2:                           ; $9982
        s_SpeedMask $07

        s_LoadMap 1                     ; purple nebula, wavy
        s_ScrollSpeed $10
        s_SolidBackground $00
        s_StatusBarOn
        s_PlayMusic MUSIC_MOM
        s_RasterEffect 12               ; ScrollEffect_Drift
        s_FadeIn $70
        s_Wait 6
        s_LoopStart 4
            s_LoopStart 8
                s_Spawn_SlalomDropper %0000010000000000
            s_LoopEnd
            s_Wait 4
            s_LoopStart 8
                s_Spawn_SlalomDropper %0000000000100000
            s_LoopEnd
            s_Wait 4
        s_LoopEnd
        s_LoopStart 2
            s_LoopStart 8
                s_Spawn_SlalomDropper %0010001000000000
            s_LoopEnd
            s_Wait 4
            s_LoopStart 8
                s_Spawn_SlalomDropper %0000000001000100
            s_LoopEnd
            s_Wait 4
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
        s_Spawn_BeamDropGunnerShip %0000000010001000
        s_Wait 4
        s_Spawn_BeamDropGunnerShip %1000100000000000
        s_Wait 4
        s_LoopStart 16
            s_Spawn_MechBugDropper %0000010000000000
        s_LoopEnd
        s_Wait 8
        s_Spawn_BeamDropGunnerShip %0001000100000000
        s_LoopStart 16
            s_Spawn_MechBugDropper %0000000000100000
        s_LoopEnd
        s_Wait 8
        s_Wait 8
        s_SpeedMask $01
        s_LoopStart 4
            s_Spawn_MechBugDropper %0000100000010000
            s_LoopStart 7
                s_Spawn_MechBugDropper %0000100000010000
                s_Nop
            s_LoopEnd
        s_LoopEnd
        s_SpeedMask $03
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
        s_LoopStart 24
            s_Spawn_MechBugDropper %0000100000010000
            s_Nop
        s_LoopEnd
        s_SpeedMask $03
        s_LoopStart 3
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
        s_LoopStart 2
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
        s_Jump Fight_Boss2Gunship

; Banner "STAGE 2".
Stage2_Script:                          ; $9A7D
        s_SpeedMask $07

        s_LoadMap 2                     ; corridor
        s_ScrollSpeed $10
        s_StatusBarOn
        s_ShowText 1                    ; "STAGE 2"
        s_PlayMusic MUSIC_HYDE
        s_ScrollSpeed $04
        s_FadeIn $70
        s_SolidBackground $00
        s_Wait 5
        s_PulsePalette $01
        s_Spawn_SlalomDropper %0000000000010000
        s_Nop
        s_Spawn_SlalomDropper %0000000000100000
        s_Nop
        s_Spawn_SlalomDropper %0000000001000000
        s_Nop
        s_Spawn_SlalomDropper %0000000010000000
        s_Nop
        s_Spawn_SlalomDropper %0000000100000000
        s_Nop
        s_Spawn_SlalomDropper %0000001000000000
        s_Nop
        s_Spawn_SlalomDropper %0000010000000000
        s_Nop
        s_Spawn_SlalomDropper %0000100000000000
        s_Nop
        s_Spawn_SlalomDropper %0001000000000000
        s_LoopStart 8
            s_Spawn_Rebounder %0000000000010000
        s_LoopEnd
        s_LoopStart 6
            s_Spawn_DiveSideSweeper %1000000000000000
        s_LoopEnd
        s_Wait 6
        s_LoopStart 6
            s_Spawn_Slalom %0000000000010000
        s_LoopEnd
        s_Wait 10
        s_Spawn_DiveSideSweeper %0000000000000001
        s_Spawn_DiveSideSweeper %0000000000000010
        s_Spawn_DiveSideSweeper %0000000000000100
        s_Spawn_DiveSideSweeper %0000000000001000
        s_Spawn_DiveSideSweeper %0000000000010000
        s_Spawn_DiveSideSweeper %0000000000100000
        s_Spawn_DiveSideSweeper %0000000001000000
        s_Spawn_DiveSideSweeper %0000000010000000
        s_Spawn_DiveSideSweeper %0000000100000000
        s_Spawn_Rebounder %0001000000000000
        s_Spawn_Rebounder %0000100000000000
        s_Spawn_Rebounder %0000010000000000
        s_Spawn_Rebounder %0000001000000000
        s_Spawn_Rebounder %0000000100000000
        s_Spawn_Rebounder %0000000010000000
        s_Spawn_Rebounder %0000000001000000
        s_Spawn_Rebounder %0000000000100000
        s_Spawn_Rebounder %0000000000010000
        s_Spawn_Rebounder %0000000000001000
        s_Wait 10
        s_LoopStart 8
            s_Spawn_ScreenSweeper %0110000000000000
        s_LoopEnd
        s_Wait 3
        s_LoopStart 8
            s_Spawn_ScreenSweeperMirror %0110000000000000
        s_LoopEnd
        s_Wait 5
        s_Spawn_SpinGunner %0000000010000000
        s_LoopStart 8
            s_Spawn_SideArcer %0000000000000010
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_SideArcer %0100000000000000
        s_LoopEnd
        s_Wait 5
        s_Spawn_TakeoffGunner %0000000000010000
        s_Wait 4
        s_Spawn_Hatch %0000100000000000
        s_Wait 4
        s_Spawn_TakeoffGunner %0000000010000000
        s_Wait 4
        s_Spawn_TakeoffGunner %0000100000010000
        s_Wait 4
        s_Wait 5
        s_Spawn_MechArm %0001000000000000
        s_Wait 3
        s_Spawn_Hatch %0000000000001000
        s_Wait 10
        s_Spawn_MissileStrafer 128, 64
        s_Wait 6
        s_Spawn_Harrier %1000000000000001
        s_Nop
        s_Spawn_Harrier %0010000000000100
        s_Nop
        s_Spawn_Harrier %0000001000100000
        s_Spawn_PulseBeamSweeper %0000001000100000
        s_Spawn_CaltropCarrier %0000010000100000
        s_Wait 8
        s_Spawn_MechBugDropper %1000000000000000
        s_Spawn_MechBugDropper %0100000000000000
        s_Spawn_MechBugDropper %0010000000000000
        s_Spawn_MechBugDropper %0001000000000000
        s_Spawn_MechBugDropper %0000100000000000
        s_Spawn_MechBugDropper %0000010000000000
        s_Spawn_MechBugDropper %0000001000000000
        s_Wait 4
        s_Spawn_MechBugDropper %0000000000000001
        s_Spawn_MechBugDropper %0000000000000010
        s_Spawn_MechBugDropper %0000000000000100
        s_Spawn_MechBugDropper %0000000000001000
        s_Spawn_MechBugDropper %0000000000010000
        s_Spawn_MechBugDropper %0000000000100000
        s_Spawn_MechBugDropper %0000000001000000
        s_Wait 6
        s_Spawn_MissileBombSeeker %1000000000000000
        s_Wait 3
        s_Spawn_MissileBombSeeker %0000000000000001
        s_Wait 5
        s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_Spawn_DiveSideSweeperMirror %0000000000000010
        s_Spawn_DiveSideSweeperMirror %0000000000000100
        s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_Wait 2
        s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_Spawn_DiveSideSweeperMirror %0010000000000000
        s_Spawn_DiveSideSweeperMirror %0100000000000000
        s_Spawn_DiveSideSweeperMirror %1000000000000000
        s_Wait 2
        s_Spawn_RevengeSpinner %0000001001000000
        s_Spawn_RevengeSpinner %0000010000100000
        s_Spawn_RevengeSpinner %0000100000010000
        s_Spawn_RevengeSpinner %0001000000000001
        s_Wait 5
        s_LoopStart 4
            s_Spawn_Slalom %0000010000100000
            s_Spawn_Slalom %0000100000010000
        s_LoopEnd
        s_Wait 3
        s_LoopStart 6
            s_Spawn_DiveSideSweeper %0000001000100000
        s_LoopEnd
        s_LoopStart 4
            s_Spawn_DiveBomberMirror %1000100000000000
            s_Spawn_Splitter %0000001000100000
            s_Wait 1
            s_Spawn_DiveBomber %1000100000000000
            s_Spawn_Splitter %0000100010000000
            s_Wait 1
        s_LoopEnd
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000000000010000
        s_LoopEnd
        s_Wait 6
        s_Spawn_LaserOrbJuggler %0001000000000000
        s_Spawn_DiveBomberMirror %0001100000000000
        s_Wait 3
        s_Spawn_TripleGunship 224, 128
        s_Wait 3
        s_Spawn_DiveBomber %0001100000000000
        s_Wait 3
        s_Spawn_DiveBomberMirror %0001100000000000
        s_Wait 3
        s_Spawn_DiveBomber %0001100000000000
        s_Wait 3
        s_Spawn_DiveBomberMirror %0001100000000000
        s_Spawn_Dasher %0000010000000000
        s_Spawn_Dasher %0000001000000000
        s_Spawn_Dasher %0000000100000000
        s_Spawn_Dasher %0000000010000000
        s_Spawn_Dasher %0000000001000000
        s_Spawn_Dasher %0000000000100000
        s_Spawn_DiveBomber %0001100000000000
        s_Spawn_DiveBomberMirror %0001100000000000
        s_Wait 6
        s_Spawn_MechSnakeHead %1000000000000000
        s_Wait 3
        s_Spawn_DiveBomber %0001100000000000
        s_Spawn_DiveBomberMirror %0001100000000000
        s_Wait 3
        s_LoopStart 2
            s_Spawn_DiveSideSweeperMirror %1000000000000000
            s_Spawn_DiveSideSweeperMirror %0100000000000000
            s_Spawn_DiveSideSweeperMirror %0010000000000000
        s_LoopEnd
        s_Wait 3
        s_Spawn_DiveBomber %0001100000000000
        s_Spawn_DiveBomberMirror %0001100000000000
        s_Wait 3
        s_Wait 3
        s_Spawn_LaserOrbJuggler %0000000100000000
        s_Wait 6
        s_Spawn_MechSnakeHead %0001000000000000
        s_Wait 10
        s_Spawn_SpinGunner %0000000000010000
        s_Wait 3
        s_LoopStart 2
            s_Spawn_DiveSideSweeperMirror %1000000000000000
            s_Spawn_DiveSideSweeperMirror %0100000000000000
            s_Spawn_DiveSideSweeperMirror %0010000000000000
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_Rebounder %0000001000000000
        s_LoopEnd
        s_Wait 5
        s_Spawn_Harrier %1000000000000000
        s_Spawn_Harrier %0010000000000000
        s_Wait 5
        s_LoopStart 16
            s_Spawn_SweepSpinner %0000000000001000
        s_LoopEnd
        s_Wait 5
        s_Spawn_Harrier %0000100000000000
        s_Spawn_Harrier %0000000100000000
        s_Wait 6
        s_Spawn_LaserCannonShip %0000000000000001
        s_Wait 5
        s_Wait 25
        s_LoopStart 8
            s_Spawn_SideTurnerL %0100000000000000
        s_LoopEnd
        s_Wait 6
        s_LoopStart 8
            s_Spawn_SideTurnerR %0000100000000000
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_DiveSideSweeper %0000000000010000
        s_LoopEnd
        s_Spawn_BeamDropGunnerShip %0100000000000000
        s_Wait 6
        s_Spawn_BeamDropGunnerShip %0000010000000000
        s_Wait 6
        s_Spawn_BeamDropGunnerShip %0000000001000000
        s_Wait 6
        s_Spawn_BeamDropGunnerShip %0000000000000100
        s_Wait 6
        s_LoopStart 4
            s_Spawn_DiveSideSweeper %0001000000001000
            s_Wait 2
        s_LoopEnd
        s_Wait 1
        s_Spawn_ItemCarrier %0000000010000000
        s_Spawn_ItemCarrier %0000000100000000
        s_Spawn_ItemCarrier %0000000010000000
        s_Wait 1
        s_Spawn_SpiralShooter %0010000000000000
        s_Wait 1
        s_Spawn_ItemCarrier %0000000100000000
        s_Spawn_ItemCarrier %0000000010000000
        s_Spawn_ItemCarrier %0000000100000000
        s_Wait 1
        s_Spawn_ItemCarrier %0000000010000000
        s_Spawn_ItemCarrier %0000000100000000
        s_Spawn_ItemCarrier %0000000010000000
        s_Wait 1
        s_Spawn_ItemCarrier %0000000100000000
        s_Spawn_ItemCarrier %0000000010000000
        s_Spawn_ItemCarrier %0000000100000000
        s_Wait 1
        s_Spawn_ItemCarrier %0000000010000000
        s_Spawn_ItemCarrier %0000000100000000
        s_Spawn_ItemCarrier %0000000010000000
        s_Wait 1
        s_Spawn_SpiralShooter %0000000000000010
        s_Wait 6
        s_LoopStart 8
            s_Spawn_SweepSpinner %0010000000000100
        s_LoopEnd
        s_Spawn_BeamStraferShip 48, 24
        s_Wait 1
        s_Wait 6
        s_Spawn_SideTurnerL %1000000000000000
        s_Spawn_SideTurnerL %0100000000000000
        s_Spawn_SideTurnerL %0010000000000000
        s_Spawn_SideTurnerL %0001000000000000
        s_Spawn_SideTurnerL %0000100000000000
        s_Spawn_SideTurnerL %0000010000000000
        s_Spawn_SideTurnerL %0000001000000000
        s_Spawn_SideTurnerL %0000000100000000
        s_Wait 5
        s_Spawn_SideTurnerR %1000000000000000
        s_Spawn_SideTurnerR %0100000000000000
        s_Spawn_SideTurnerR %0010000000000000
        s_Spawn_SideTurnerR %0001000000000000
        s_Spawn_SideTurnerR %0000100000000000
        s_Spawn_SideTurnerR %0000010000000000
        s_Spawn_SideTurnerR %0000001000000000
        s_Spawn_SideTurnerR %0000000100000000
        s_Wait 5
        s_Spawn_DiveSideSweeper %1000000000000000
        s_Spawn_DiveSideSweeper %0100000000000000
        s_Spawn_DiveSideSweeper %0010000000000000
        s_Spawn_DiveSideSweeper %0001000000000000
        s_Spawn_DiveSideSweeper %0000100000000000
        s_Spawn_DiveSideSweeper %0000010000000000
        s_Spawn_DiveSideSweeper %0000001000000000
        s_Spawn_DiveSideSweeper %0000000100000000
        s_Wait 5
        s_Spawn_SideTurnerL %1000000000000000
        s_Spawn_SideTurnerL %0100000000000000
        s_Spawn_SideTurnerL %0010000000000000
        s_Spawn_SideTurnerL %0001000000000000
        s_Wait 5
        s_Spawn_SideTurnerR %1000000000000000
        s_Spawn_SideTurnerR %0100000000000000
        s_Spawn_SideTurnerR %0010000000000000
        s_Spawn_SideTurnerR %0001000000000000
        s_Wait 5
        s_LoopStart 2
            s_Spawn_DiveSideSweeperMirror %0000000000001000
            s_Spawn_DiveSideSweeperMirror %0000000000000100
            s_Spawn_DiveSideSweeperMirror %0000000000000010
            s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_LoopEnd
        s_Wait 5
        s_Spawn_SideTurnerL %0001000000000000
        s_Spawn_SideTurnerL %0010000000000000
        s_Spawn_SideTurnerL %0100000000000000
        s_Spawn_SideTurnerL %1000000000000000
        s_RasterEffect 1                ; ScrollEffect_WaveGrow
        s_Wait 5
        s_Spawn_DiveSideSweeper %0000000000000001
        s_Spawn_DiveSideSweeper %0000000000000010
        s_Spawn_DiveSideSweeper %0000000000000100
        s_Spawn_DiveSideSweeper %0000000000001000
        s_Spawn_DiveSideSweeper %0000000000010000
        s_Spawn_DiveSideSweeper %0000000000100000
        s_Spawn_DiveSideSweeper %0000000001000000
        s_Spawn_DiveSideSweeper %0000000010000000
        s_Wait 5
        s_Spawn_SideTurnerR %0001000000000000
        s_Spawn_SideTurnerR %0010000000000000
        s_Spawn_SideTurnerR %0100000000000000
        s_Spawn_SideTurnerR %1000000000000000
        s_Wait 5
        s_LoopStart 2
            s_Spawn_DiveSideSweeperMirror %0000000000000001
            s_Spawn_DiveSideSweeperMirror %0000000000000010
            s_Spawn_DiveSideSweeperMirror %0000000000000100
            s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_LoopEnd
        s_Wait 18
        s_WaitEnemiesGone
        s_Spawn_Serpent
        s_ToggleRun
        s_RasterEffect 2                ; ScrollEffect_WaveShrink
        s_LoopStart 16
            s_Spawn_DiveSideSweeper %1000000000000001
        s_LoopEnd
        s_LoopStart 16
            s_Spawn_SideTurnerL %1000000001000000
            s_Spawn_SideTurnerR %1000000001000000
        s_LoopEnd
        s_Wait 8
        s_RasterEffect 0                ; ScrollEffect_None
        s_ScrollSpeed $FF
        s_ScrollSpeed $FE
        s_ScrollSpeed $FD
        s_ScrollSpeed $FC
        s_ScrollSpeed $FB
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %1000000000000000
        s_LoopEnd
        s_Wait 5
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %0000000000000001
        s_LoopEnd
        s_Spawn_RevengeSpinner %0001000100000000
        s_Wait 8
        s_Spawn_RevengeSpinner %0000100010000000
        s_Wait 8
        s_Spawn_RevengeSpinner %0000010001000000
        s_Wait 8
        s_Spawn_RevengeSpinner %0000000000100010
        s_Wait 2
        s_Spawn_TakeoffGunner %0100000000000100
        s_Wait 5
        s_Spawn_DropRocket %0000000000010000
        s_Spawn_DropRocket %0000000000001000
        s_Spawn_DropRocket %0000000000000100
        s_Spawn_DropRocket %0000000000000010
        s_Wait 4
        s_Spawn_DropRocket %0000000010000000
        s_Spawn_DropRocket %0000000100000000
        s_Spawn_DropRocket %0000001000000000
        s_Spawn_DropRocket %0000010000000000
        s_Spawn_DropGunner %0000000100000000
        s_Wait 4
        s_Spawn_DelayedHomingShip %0001000000000000
        s_Spawn_DelayedHomingShip %0000100000000000
        s_Spawn_DelayedHomingShip %0000010000000000
        s_Spawn_DelayedHomingShip %0000001000000000
        s_Spawn_DelayedHomingShip %0000000100000000
        s_Spawn_DelayedHomingShip %0000000010000000
        s_Spawn_DelayedHomingShip %0000000001000000
        s_Wait 5
        s_Spawn_DelayedHomingShipMirror %0001000000000000
        s_Spawn_DelayedHomingShipMirror %0000100000000000
        s_Spawn_DelayedHomingShipMirror %0000010000000000
        s_Spawn_DelayedHomingShipMirror %0000001000000000
        s_Spawn_DelayedHomingShipMirror %0000000100000000
        s_Spawn_DelayedHomingShipMirror %0000000010000000
        s_Spawn_DelayedHomingShipMirror %0000000001000000
        s_Wait 5
        s_Spawn_TakeoffGunner %0000010000100000
        s_Wait 4
        s_Spawn_Battleship %0100000000000000
        s_Wait 4
        s_Spawn_ScreenSweeperMirror %1000000000000000
        s_Spawn_ScreenSweeperMirror %1000000000000000
        s_Spawn_ScreenSweeperMirror %1000000000000000
        s_Spawn_ScreenSweeperMirror %1000000000000000
        s_Spawn_ScreenSweeperMirror %1000000000000000
        s_Spawn_ScreenSweeperMirror %1000000000000000
        s_Spawn_ScreenSweeperMirror %1000000000000000
        s_Spawn_ScreenSweeperMirror %1000000000000000
        s_Wait 3
        s_Spawn_ScreenSweeper %1000000000000000
        s_Spawn_ScreenSweeper %1000000000000000
        s_Spawn_ScreenSweeper %1000000000000000
        s_Spawn_ScreenSweeper %1000000000000000
        s_Spawn_ScreenSweeper %1000000000000000
        s_Spawn_ScreenSweeper %1000000000000000
        s_Spawn_ScreenSweeper %1000000000000000
        s_Spawn_ScreenSweeper %1000000000000000
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %0100000000000100
        s_LoopEnd
        s_ScrollSpeed $FA
        s_ScrollSpeed $F8
        s_ScrollSpeed $F6
        s_ScrollSpeed $F4
        s_ScrollSpeed $F2
        s_ScrollSpeed $F0
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_Wait 3
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_LoopEnd
        s_Wait 7
        s_Wait 15
        s_Spawn_CaltropCarrier %0000000010000000
        s_Wait 6
        s_LoopStart 8
            s_Spawn_DiveSideSweeperMirror %1000000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 8
            s_Spawn_DiveSideSweeper %0000000000000001
        s_LoopEnd
        s_Wait 4
        s_Spawn_DiveSideSweeper %0000000000000001
        s_Spawn_DiveSideSweeper %0000000000000010
        s_Spawn_DiveSideSweeper %0000000000000100
        s_Spawn_DiveSideSweeper %0000000000001000
        s_Spawn_DiveSideSweeper %0000000000010000
        s_Spawn_DiveSideSweeper %0000000000100000
        s_Spawn_DiveSideSweeper %0000000001000000
        s_Spawn_DiveSideSweeper %0000000010000000
        s_Wait 4
        s_Spawn_DiveSideSweeper %1000000000000000
        s_Spawn_DiveSideSweeper %0100000000000000
        s_Spawn_DiveSideSweeper %0010000000000000
        s_Spawn_DiveSideSweeper %0001000000000000
        s_Spawn_DiveSideSweeper %0000100000000000
        s_Spawn_DiveSideSweeper %0000010000000000
        s_Spawn_DiveSideSweeper %0000001000000000
        s_Spawn_DiveSideSweeper %0000000100000000
        s_Wait 4
        s_LoopStart 2
            s_Spawn_DiveSideSweeperMirror %1000000000000000
            s_Spawn_DiveSideSweeperMirror %0100000000000000
            s_Spawn_DiveSideSweeperMirror %0010000000000000
            s_Spawn_DiveSideSweeperMirror %0001000000000000
        s_LoopEnd
        s_Wait 4
        s_LoopStart 2
            s_Spawn_DiveSideSweeperMirror %0000000000000001
            s_Spawn_DiveSideSweeperMirror %0000000000000010
            s_Spawn_DiveSideSweeperMirror %0000000000000100
            s_Spawn_DiveSideSweeperMirror %0000000000001000
        s_LoopEnd
        s_Wait 5
        s_ScrollSpeed $F2
        s_ScrollSpeed $F4
        s_ScrollSpeed $F6
        s_ScrollSpeed $F8
        s_ScrollSpeed $FA
        s_ScrollSpeed $FC
        s_ScrollSpeed $FE
        s_ScrollStop
        s_RasterEffect 3                ; ScrollEffect_ShakeGrow
        s_Wait 18
        s_WaitEnemiesGone
        s_Spawn_SerpentB
        s_ToggleRun
        s_RasterEffect 4                ; ScrollEffect_ShakeShrink
        s_Wait 32
        s_RasterEffect 0                ; ScrollEffect_None
        s_ScrollSpeed $01
        s_Spawn_HeavyRocketer %0000000000010000
        s_ScrollSpeed $02
        s_ScrollSpeed $03
        s_ScrollSpeed $04
        s_ScrollSpeed $05
        s_Wait 2
        s_Spawn_TripleGunship 32, 160
        s_Wait 8
        s_Spawn_SlalomDropper %0000000100000000
        s_Nop
        s_Spawn_SlalomDropper %0000100000000000
        s_Nop
        s_Spawn_SlalomDropper %0000000000010000
        s_Nop
        s_Spawn_SlalomDropper %0000001000000000
        s_Nop
        s_Spawn_SlalomDropper %0000000001000000
        s_Nop
        s_Spawn_SlalomDropper %0000100000000000
        s_Nop
        s_Spawn_SlalomDropper %0000000001000000
        s_Nop
        s_Spawn_SlalomDropper %0000100000000000
        s_Wait 2
        s_Spawn_SlalomDropper %0000100000000000
        s_Wait 2
        s_Spawn_SlalomDropper %0000100000000000
        s_Wait 2
        s_Spawn_SlalomDropper %0000100000000000
        s_Wait 2
        s_Spawn_SlalomDropper %0000100000000000
        s_Wait 4
        s_Spawn_SpiralShooter %0000000000100000
        s_Wait 2
        s_Spawn_SlalomDropper %0000100000000000
        s_Wait 2
        s_Spawn_SlalomDropper %0000100000000000
        s_Wait 2
        s_Spawn_SlalomDropper %0000100000000000
        s_Wait 2
        s_Spawn_SlalomDropper %0000100000000000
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
        s_Spawn_ScreenSweeper %1000000000000000
        s_Spawn_ScreenSweeper %0100000000000000
        s_Spawn_ScreenSweeper %0010000000000000
        s_Spawn_ScreenSweeper %0001000000000000
        s_Spawn_ScreenSweeper %0000100000000000
        s_Spawn_ScreenSweeper %0000010000000000
        s_Spawn_ScreenSweeper %0000001000000000
        s_Spawn_ScreenSweeper %0000000100000000
        s_Wait 4
        s_Spawn_SpiralShooter %0000001000000000
        s_Wait 4
        s_LoopStart 2
            s_Spawn_Phantom $20, %0001000000000000
            s_Wait 2
            s_Spawn_Phantom $40, %0001000000000000
            s_Wait 2
        .byte $11, $60
