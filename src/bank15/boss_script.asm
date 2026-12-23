; Stage script, part 3: boss fights
; bank 15, $FC87-$FE53

; Subroutine: FinalBoss fight.
Fight_FinalBoss:                        ; $FC87
        s_SpeedMask $07
        s_FadeOut $F0
        s_Wait 4
        s_StatusBarOff

        s_LoadMap 16                    ; FinalBoss hatch
        s_PlayMusic MUSIC_BOTSUNE
        s_WaitMapEnd
        s_FadeIn $70
        s_KillAll $00
        s_Wait 7
        s_Spawn_FinalBoss
        s_Wait 16
        s_StatusBarOn
        s_ToggleRun
        s_KillAll $00
        s_SolidBackground $00
        s_FadeOut $70
        s_Wait 3
        s_StatusBarOn
        s_Return

; Subroutine: Boss4Form1ClusterBomber fight.
Fight_Boss4Form1ClusterBomber:          ; $FCA8
        s_FadeOut $F0
        s_SolidBackground $00
        s_Wait 3
        s_PlayMusic MUSIC_CRISIS
        s_RasterEffect 0                ; ScrollEffect_None

        s_LoadMap 17                    ; Boss4Form1ClusterBomber (blank)
        s_WaitMapEnd
        s_FadeIn $70
        s_KillAll $00
        s_StatusBarOff
        s_Wait 3
        s_SolidBackground $01
        s_Spawn_Boss4Form1ClusterBomber
        s_ToggleRun
        s_KillAll $00
        s_FadeOut $70
        s_Wait 4
        s_StatusBarOn
        s_Return

; Subroutine: Boss2Gunship fight.
Fight_Boss2Gunship:                     ; $FCC8
        s_SpeedMask $07
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_FadeOut $70
        s_SolidBackground $00
        s_Wait 2
        s_PlayMusic MUSIC_CRISIS
        s_RasterEffect 0                ; ScrollEffect_None

        s_LoadMap 8                     ; Boss2Gunship
        s_FadeOut $80
        s_WaitMapEnd
        s_FadeIn $70
        s_StatusBarOff
        s_SolidBackground $01
        s_Wait 1
        s_KillAll $00
        s_Spawn_Boss2Gunship
        s_ToggleRun
        s_KillAll $00
        s_FadeOut $70
        s_Wait 4
        s_Return

; Subroutine: MiniBoss5Hatch fight.
Fight_MiniBoss5Hatch:                   ; $FCED
        s_SpeedMask $07
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_FadeOut $70
        s_SolidBackground $00
        s_Wait 2
        s_PlayMusic MUSIC_CRISIS
        s_RasterEffect 0                ; ScrollEffect_None

        s_LoadMap 9                     ; MiniBoss5Hatch (blank; the boss draws itself)
        s_FadeOut $80
        s_StatusBarOff
        s_WaitMapEnd
        s_Spawn_MiniBoss5Hatch
        s_FadeIn $70
        s_Wait 3
        s_SolidBackground $01
        s_ToggleRun
        s_KillAll $00
        s_FadeOut $70
        s_Wait 8
        s_Return

; Subroutine: Boss1Arms fight.
Fight_Boss1Arms:                        ; $FD10
        s_SpeedMask $07
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_FadeOut $70
        s_SolidBackground $00
        s_Wait 2
        s_PlayMusic MUSIC_CRISIS
        s_RasterEffect 0                ; ScrollEffect_None

        s_LoadMap 10                    ; Boss1Arms
        s_FadeOut $80
        s_RasterEffect 10               ; ScrollEffect_Settle
        s_StatusBarOff
        s_FadeIn $70
        s_KillAll $00
        s_Wait 4
        s_RasterEffect 0                ; ScrollEffect_None
        s_Spawn_Boss1Arms
        s_SolidBackground $01
        s_ToggleRun
        s_KillAll $00
        s_FadeOut $70
        s_Wait 4
        s_Return

; Subroutine: Boss3LaserWhip fight.
Fight_Boss3LaserWhip:                   ; $FD38
        s_SpeedMask $07
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_FadeOut $70
        s_SolidBackground $00
        s_Wait 2
        s_PlayMusic MUSIC_CRISIS
        s_RasterEffect 0                ; ScrollEffect_None

        s_LoadMap 11                    ; Boss3LaserWhip
        s_FadeOut $80
        s_FadeIn $70
        s_StatusBarOff
        s_SolidBackground $01
        s_KillAll $00
        s_Wait 2
        s_Spawn_Boss3LaserWhip
        s_ToggleRun
        s_KillAll $00
        s_FadeOut $70
        s_Wait 4
        s_Return

; Subroutine: MiniBoss6Cannon fight.
Fight_MiniBoss6Cannon:                  ; $FD5C
        s_SpeedMask $07
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_FadeOut $70
        s_SolidBackground $00
        s_Wait 2
        s_PlayMusic MUSIC_CRISIS
        s_RasterEffect 0                ; ScrollEffect_None

        s_LoadMap 12                    ; MiniBoss6Cannon
        s_FadeOut $80
        s_FadeIn $70
        s_StatusBarOff
        s_SolidBackground $01
        s_KillAll $00
        s_Wait 2
        s_Spawn_MiniBoss6Cannon
        s_ToggleRun
        s_KillAll $00
        s_FadeOut $70
        s_Wait 4
        s_Return

; Subroutine: MiniBoss7Warper fight.
Fight_MiniBoss7Warper:                  ; $FD80
        s_SpeedMask $07
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_FadeOut $70
        s_SolidBackground $00
        s_Wait 2
        s_PlayMusic MUSIC_CRISIS
        s_RasterEffect 0                ; ScrollEffect_None

        s_LoadMap 13                    ; MiniBoss7Warper
        s_FadeOut $80
        s_KillAll $00
        s_StatusBarOff
        s_Wait 2
        s_Spawn_MiniBoss7Warper
        s_FadeIn $70
        s_ToggleRun
        s_RasterEffect 7                ; ScrollEffect_WaveBossGrow
        s_KillAll $00
        s_FadeOut $70
        s_Wait 4
        s_RasterEffect 0                ; ScrollEffect_None
        s_Return

; Subroutine: Boss4Form2Turrets fight.
Fight_Boss4Form2Turrets:                ; $FDA6
        s_SpeedMask $07
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_FadeOut $70
        s_SolidBackground $00
        s_Wait 2
        s_PlayMusic MUSIC_CRISIS
        s_RasterEffect 0                ; ScrollEffect_None

        s_LoadMap 14                    ; Boss4Form2Turrets
        s_WaitMapEnd
        s_RasterEffect 6                ; ScrollEffect_Split
        s_FadeOut $80
        s_FadeIn $70
        s_KillAll $00
        s_StatusBarOff
        s_Spawn_Boss4Form2Turrets
        s_ToggleRun
        s_KillAll $00
        s_FadeOut $70
        s_Wait 4
        s_Return

; Subroutine: MiniBoss8Beams fight.
Fight_MiniBoss8Beams:                   ; $FDC9
        s_SpeedMask $07
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_FadeOut $70
        s_SolidBackground $00
        s_Wait 2
        s_PlayMusic MUSIC_CRISIS
        s_RasterEffect 0                ; ScrollEffect_None

        s_LoadMap 15                    ; MiniBoss8Beams
        s_FadeOut $80
        s_WaitMapEnd
        s_FadeIn $70
        s_SolidBackground $01
        s_KillAll $00
        s_StatusBarOff
        s_Wait 2
        s_Spawn_MiniBoss8Beams
        s_ToggleRun
        s_KillAll $00
        s_FadeOut $70
        s_Wait 4
        s_Return

; Subroutine: MiniBoss10Tentacles fight.
Fight_MiniBoss10Tentacles:              ; $FDEE
        s_SpeedMask $07
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_FadeOut $70
        s_SolidBackground $00
        s_Wait 2
        s_PlayMusic MUSIC_CRISIS
        s_RasterEffect 0                ; ScrollEffect_None

        s_LoadMap 18                    ; MiniBoss10Tentacles
        s_WaitMapEnd
        s_FadeIn $70
        s_SolidBackground $01
        s_KillAll $00
        s_Wait 2
        s_Spawn_MiniBoss10Tentacles
        s_ToggleRun
        s_Wait 2
        s_KillAll $00
        s_FadeOut $70
        s_Wait 4
        s_Return

; Subroutine: MiniBoss9Rammer fight.
Fight_MiniBoss9Rammer:                  ; $FE12
        s_SpeedMask $07
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_FadeOut $70
        s_SolidBackground $00
        s_Wait 2
        s_PlayMusic MUSIC_CRISIS
        s_RasterEffect 0                ; ScrollEffect_None

        s_LoadMap 19                    ; MiniBoss9Rammer
        s_FadeOut $80
        s_WaitMapEnd
        s_FadeIn $70
        s_SolidBackground $01
        s_KillAll $00
        s_StatusBarOff
        s_Wait 2
        s_Spawn_MiniBoss9Rammer
        s_ToggleRun
        s_Wait 2
        s_KillAll $00
        s_FadeOut $70
        s_Wait 4
        s_Return

Ending_TbcBoss:                         ; $FE39
        s_SpeedMask $07
        s_RasterEffect 8                ; ScrollEffect_ScrollTable
        s_FadeOut $70
        s_SolidBackground $00
        s_Wait 2
        s_PlayMusic MUSIC_CRISIS

        s_LoadMap 20                    ; TbcBoss
        s_RasterEffect 9                ; ScrollEffect_None
        s_ScrollSpeed $01
        s_FadeIn $30
        s_WaitMapEnd
        s_Wait 4
        s_Spawn_TbcBoss
        s_FadeIn $40
        s_Return
