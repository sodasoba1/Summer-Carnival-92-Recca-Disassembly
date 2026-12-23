; Stage-script interpreter and its commands
; bank 8, $8000-$87DA

; entry: Script_Run
Script_RunEntry:                        ; $8000
        JMP Script_Run

; entry: Script_Init
Script_InitEntry:                       ; $8003
        JMP Script_Init

; entry: Banner_SpawnEnd
Banner_SpawnEndEntry:                   ; $8006
        JMP Banner_SpawnEnd

; entry: Banner_SpawnTitle
Banner_SpawnTitleEntry:                 ; $8009
        JMP Banner_SpawnTitle

; entry: Enemies_ClearForEnd
Enemies_ClearEntry:                     ; $800C
        JMP Enemies_ClearForEnd

; Point the stage script at Script_Start and reset its state.
Script_Init:                            ; $800F
        LDA #<Script_Start
        STA script_ptr
        LDA #>Script_Start
        STA script_ptr+1
        LDX #$00
        STX script_divider
        STX script_sp
        STX script_wait
        INX
        STX script_running
        RTS

; Once per frame: run stage-script commands until one waits.
Script_Run:                             ; $8023
        LDA script_running              ; halted
        BEQ Script_Return
        LDA paused                      ; paused
        BNE Script_Return
        INC script_divider
        LDA script_divider
        AND script_speed_mask
        BNE Script_Return               ; slower scripts skip frames
        LDA script_wait
        BNE Script_CountWait

; Fetch the next command and jump to its handler (Y = 1 on entry to it).
Script_Next:                            ; $8038
        LDY #$00
        LDA (script_ptr),Y
        INY
        ASL A                           ; command x 2
        TAX
        LDA Script_CommandTable,X
        STA ptr
        LDA Script_CommandTable+1,X
        STA ptr+1
        JMP (ptr)

Script_Return:                          ; $804C
        RTS

; Cmd_Wait: one tick less.
Script_CountWait:                       ; $804D
        DEC script_wait
        RTS

; script_ptr += A.
;   In: A = length of the command
;   Changes: A
Script_Advance:                         ; $8050
        CLC
        ADC script_ptr
        STA script_ptr
        BCC @no_carry
        INC script_ptr+1
@no_carry:
        RTS

; Do nothing.
Cmd_Nop:                                ; $805A
        INC script_ptr
        BNE @exit
        INC script_ptr+1
@exit:
        RTS

; 128 command handlers.
Script_CommandTable:                    ; $8061
        .addr Cmd_Spawn_Turret, Cmd_Spawn_SweepSpinner, Cmd_Spawn_Rebounder, Cmd_Spawn_ItemCarrier ; $00
        .addr Cmd_Spawn_SpiralShooter, Cmd_Spawn_SlalomDropper, Cmd_Spawn_DropGunner, Cmd_Spawn_BombSprayer ; $04
        .addr Cmd_Spawn_HeavyRocketer, Cmd_Spawn_DiveSideSweeper, Cmd_Spawn_DiveSideSweeperMirror, Cmd_Spawn_SideTurnerL ; $08
        .addr Cmd_Spawn_SideTurnerR, Cmd_Spawn_Splitter, Cmd_Spawn_DelayedHomingShip, Cmd_Spawn_DelayedHomingShipMirror ; $0C
        .addr Cmd_Spawn_ParkedFighter, Cmd_Spawn_Phantom, Cmd_Spawn_ScreenSweeper, Cmd_Spawn_ScreenSweeperMirror ; $10
        .addr Cmd_Spawn_TakeoffGunner, Cmd_Spawn_MechSnakeHead, Cmd_Spawn_OrbitRing, Cmd_Spawn_Serpent ; $14
        .addr Cmd_Spawn_BeamStraferShip, Cmd_Spawn_LaserCannonShip, Cmd_Spawn_BeamDropGunnerShip, Cmd_Spawn_LaserOrbJuggler ; $18
        .addr Cmd_Spawn_ClawArm, Cmd_Spawn_MechArm, Cmd_Spawn_Lancer, Cmd_Spawn_Slalom ; $1C
        .addr Cmd_Spawn_Harrier, Cmd_Spawn_RevengeSpinner, Cmd_Spawn_AimedShooter, Cmd_Spawn_PulseBeamSweeper ; $20
        .addr Cmd_Spawn_Turret2, Cmd_Spawn_DropRocket, Cmd_Spawn_Battleship, Cmd_Spawn_FinalBoss ; $24
        .addr Cmd_Spawn_PodEscort, Cmd_Spawn_Hatch, Cmd_Spawn_Boss4Form1ClusterBomber, Cmd_Spawn_LaserTurret ; $28
        .addr Cmd_Spawn_SpinGunner, Cmd_Spawn_DiveBomber, Cmd_Spawn_DiveBomberMirror, Cmd_Spawn_CaltropCarrier ; $2C
        .addr Cmd_Nop, Cmd_Spawn_MissileBombSeeker, Cmd_Spawn_Dasher, Cmd_Spawn_HomingOrbs ; $30
        .addr Cmd_Spawn_BoxBouncer, Cmd_Spawn_MissileStrafer, Cmd_Spawn_TripleGunship, Cmd_Spawn_SquadLeader ; $34
        .addr Cmd_Spawn_BounceDiver, Cmd_Spawn_SerpentB, Cmd_Spawn_LaserWhips, Cmd_Spawn_MechBugDropper ; $38
        .addr Cmd_Spawn_SlalomType2, Cmd_Spawn_SideArcer, Cmd_Spawn_ArmouredNode, Cmd_Nop ; $3C
        .addr Cmd_Spawn_Boss2Gunship, Cmd_Spawn_MiniBoss5Hatch, Cmd_Spawn_Boss1Arms, Cmd_Spawn_Boss3LaserWhip ; $40
        .addr Cmd_Spawn_MiniBoss6Cannon, Cmd_Spawn_MiniBoss7Warper, Cmd_Spawn_Boss4Form2Turrets, Cmd_Spawn_MiniBoss8Beams ; $44
        .addr Cmd_Spawn_MiniBoss10Tentacles, Cmd_Spawn_MiniBoss9Rammer, Cmd_Spawn_TbcBoss, Cmd_Nop ; $48
        .addr Cmd_Nop, Cmd_Nop, Cmd_Nop, Cmd_Nop ; $4C
        .addr Cmd_Spawn_StaffRoll, Cmd_Spawn_EndingBeam, Cmd_WaitEnemiesGone, Cmd_Nop ; $50
        .addr Cmd_Nop, Cmd_Nop, Cmd_Nop, Cmd_Nop ; $54
        .addr Cmd_Nop, Cmd_Nop, Cmd_Nop, Cmd_Nop ; $58
        .addr Cmd_Nop, Cmd_Nop, Cmd_Nop, Cmd_ShowStart ; $5C
        .addr Cmd_StatusBarOn, Cmd_StatusBarOff, Cmd_ScrollSpeed, Cmd_ScrollStop ; $60
        .addr Cmd_KillAll, Cmd_WaitMapEnd, Cmd_RasterEffect, Cmd_Wait ; $64
        .addr Cmd_SetPalette0, Cmd_SetPalette1, Cmd_SetPalette2, Cmd_SetPalette3 ; $68
        .addr Cmd_NextLoop, Cmd_DemoGameOver, Cmd_GotoStage, Cmd_SpeedMask ; $6C
        .addr Cmd_LoopStart, Cmd_LoopEnd, Cmd_ToggleRun, Cmd_FadeInTo ; $70
        .addr Cmd_SolidBackground, Cmd_EndStage, Cmd_FadeOut, Cmd_FadeIn ; $74
        .addr Cmd_Call, Cmd_Return, Cmd_Jump, Cmd_PulsePalette ; $78
        .addr Cmd_LoadMap, Cmd_ShowText, Cmd_PlayMusic, Cmd_Nop ; $7C

; Script command $52: wait until every enemy slot is free
Cmd_WaitEnemiesGone:                    ; $8161
        LDY #ENEMY_SLOTS-1
@next_slot:
        LDA a:enemy_flags,Y
        BMI @exit
        DEY
        BPL @next_slot
        LDA #$01
        JMP Script_Advance
@exit:
        RTS

; Script command $60: show the status bar
Cmd_StatusBarOn:                        ; $8171
        LDA status_bar_on
        BNE @on
        LDY #$02                        ; 3 times
@loop:
        LDA Status_Palette,Y
        STA palette_target+10,Y         ; background palette 3
        DEY
        BPL @loop
        LDA #FADE_START
        STA fade_level+3
        LDA #FADE_IN
        STA fade_state+3
        LSR A                           ; A = 0
        STA scroll_x
        LDY stage_scroll
        LDA stage_scroll+1
        JSR MapPos_ToScrollY
        STA scroll_y
        LDA #$CF                        ; the IRQ cuts the play field at line 208
        STA irq_latch
        LDA #<Irq_PlayfieldEnd
        STA irq_first_handler
        LDA #>Irq_PlayfieldEnd
        STA irq_first_handler+1
@on:
        LDA #$01
        STA status_bar_on
        JMP Script_Advance

; Script command $61: hide the status bar
Cmd_StatusBarOff:                       ; $81A9
        LDA status_bar_on
        BEQ @off
        LDY #$02                        ; 3 times
        LDA #COLOR_BLACK
@loop:
        STA palette+10,Y
        DEY
        BPL @loop
        LDA #JOB_NONE
        STA split_job
        STA status_bar_on
@off:
        LDA #$01
        JMP Script_Advance

; Script command $62: speed.b: map scroll speed
Cmd_ScrollSpeed:                        ; $81C2
        LDA (script_ptr),Y
        STA scroll_speed
        LDA #$00
        STA scroll_effect               ; a moving map ends every effect
        LDA #$02                        ; command and operands: 2 bytes
        JMP Script_Advance

; Script command $63
Cmd_ScrollStop:                         ; $81CF
        LDA #$00
        STA scroll_speed
        LDA #$01
        JMP Script_Advance

; Script command $64: n.b: kill every enemy
Cmd_KillAll:                            ; $81D8
        LDA (script_ptr),Y
        TAY
        LDA Cmd_KillAll_Handlers,Y
        STA ptr
        LDA Cmd_KillAll_StatesHi,Y
        STA ptr+1
        LDA #$02                        ; step over the command first: the handler does not come back
        JSR Script_Advance
        JMP (ptr)

; Three identical routines, low bytes then high bytes.
Cmd_KillAll_Handlers:                   ; $81ED
        .lobytes Script_KillAll0, Script_KillAll1, Script_KillAll2

Cmd_KillAll_StatesHi:                   ; $81F0
        .hibytes Script_KillAll0, Script_KillAll1, Script_KillAll2

; Script command $65: wait until the map has scrolled to its end
Cmd_WaitMapEnd:                         ; $81F3
        LDA stage_scroll
        ORA stage_scroll+1
        BNE @exit
        LDA #$01
        JMP Script_Advance
@exit:
        RTS

; Script command $66: n.b: raster/background effect, see Raster_Effects
Cmd_RasterEffect:                       ; $81FF
        LDA (script_ptr),Y
        STA scroll_effect
        ASL A                           ; times 5
        ASL A
        ADC scroll_effect
        TAY
        LDA Raster_Effects,Y
        STA irq_latch
        LDA Raster_Effects+1,Y
        STA irq_first_handler
        LDA Raster_Effects+2,Y
        STA irq_first_handler+1
        LDA Raster_Effects+3,Y
        STA effect_level
        LDA Raster_Effects+3,Y          ; reads the level again instead of the fourth value: that one is never used
        STA effect_ready
        LDA #$02                        ; command and operands: 2 bytes
        JMP Script_Advance

; 5 bytes each: IRQ latch, handler, effect level, one byte that no code reads.
Raster_Effects:                         ; $8226
        raster_effect $CF, Irq_PlayfieldEnd, $00, $00 ; 0: ScrollEffect_None
        raster_effect $2F, IrqLine_Wave, $00, $00 ; 1: ScrollEffect_WaveGrow
        raster_effect $2F, IrqLine_Wave, $40, $01 ; 2: ScrollEffect_WaveShrink
        raster_effect $2F, IrqLine_Wave, $00, $00 ; 3: ScrollEffect_ShakeGrow
        raster_effect $2F, IrqLine_Wave, $40, $01 ; 4: ScrollEffect_ShakeShrink
        raster_effect $2F, IrqLine_Wave, $00, $00 ; 5: ScrollEffect_WaveBoss
        raster_effect $CF, Irq_PlayfieldEnd, $00, $00 ; 6: ScrollEffect_Split
        raster_effect $2F, IrqLine_Wave, $00, $00 ; 7: ScrollEffect_WaveBossGrow
        raster_effect $2F, IrqLine_Table, $00, $00 ; 8: ScrollEffect_ScrollTable
        raster_effect $7F, Irq_BossSplit, $00, $00 ; 9: ScrollEffect_None
        raster_effect $57, Irq_BossSplit2, $00, $00 ; 10: ScrollEffect_Settle
        raster_effect $2F, IrqLine_Stretch, $00, $00 ; 11: ScrollEffect_ScrollDown
        raster_effect $2F, IrqLine_StretchWave, $00, $00 ; 12: ScrollEffect_Drift

; Script command $68: 3 colours
Cmd_SetPalette0:                        ; $8267
        LDA #<palette
        STA ptr
        LDA #>palette
        STA ptr+1
        JMP Script_CopyPalette4

; Script command $69: 3 colours
Cmd_SetPalette1:                        ; $8272
        LDA #<(palette+3)
        STA ptr
        LDA #>(palette+3)
        STA ptr+1
        JMP Script_CopyPalette4

; Script command $6A: 3 colours
Cmd_SetPalette2:                        ; $827D
        LDA #<(palette+6)
        STA ptr
        LDA #>(palette+6)
        STA ptr+1
        JMP Script_CopyPalette4

; Script command $6B: 3 colours
Cmd_SetPalette3:                        ; $8288
        LDA #<(palette+9)
        STA ptr
        LDA #>(palette+9)
        STA ptr+1
        JMP Script_CopyPalette4

; Script command $6C: halt after the ending. Reset keeps start_stage, so the
; next normal game begins at Area 1.
Cmd_NextLoop:                           ; $8293
        LDA #$04                        ; Area 1
        STA start_stage
        JMP Cmd_ToggleRun

; Script command $6D: demo only: show "GAME OVER"
Cmd_DemoGameOver:                       ; $829B
        LDA demo_state
        BPL @not_demo                   ; the demo only
        LDX #$01                        ; two halves, in slots 1 and 2
@loop:
        LDA Cmd_DemoGameOver_Flags,X
        STA enemy_flags+1,X
        LDA #ENEMY_DEMO_GAME_OVER
        STA enemy_type+1,X
        LDA #$00
        STA enemy_frame+1,X
        STA enemy_hp+1,X
        LDA Cmd_DemoGameOver_X,X
        STA enemy_x+1,X
        LDA #$60                        ; middle row of the screen
        STA enemy_y+1,X
        DEX
        BPL @loop
@not_demo:
        LDA #$01
        JMP Script_Advance

Cmd_DemoGameOver_Flags:                 ; $82C7
        .byte $AA, $AE

Cmd_DemoGameOver_X:                     ; $82C9
        .byte $68, $98

; Script command $6E: jump to the script for this stage and mode
Cmd_GotoStage:                          ; $82CB
        LDY game_mode
        LDA GotoStage_ModeTable,Y
        STA ptr
        LDA GotoStage_ModeTable+1,Y
        STA ptr+1
        JMP (ptr)

GotoStage_ModeTable:                    ; $82DA
        .addr GotoStage_ByNumber, GotoStage_Timed, GotoStage_Timed, GotoStage_ByNumber

GotoStage_ByNumber:                     ; $82E2
        LDA demo_state                  ; the demo always plays Stage 1
        BMI @first
        LDA start_stage
@first:
        ASL A
        TAY
        LDA GotoStage_Table,Y
        STA script_ptr
        LDA GotoStage_Table+1,Y
        STA script_ptr+1
        JMP Script_Next

GotoStage_Table:                        ; $82F9
        .addr Sequence_Stage1, Sequence_Stage2, Sequence_Stage3, Sequence_Stage4
        .addr Sequence_Area1, Sequence_Area2, Sequence_Area3, Sequence_Area4
        .addr Sequence_Area5, Sequence_Area6, Sequence_Area7, Sequence_Ending

GotoStage_Timed:                        ; $8311
        LDA #<Sequence_Timed
        STA script_ptr
        LDA #>Sequence_Timed
        STA script_ptr+1
        JMP Script_Next

; Copy 3 script bytes to ptr+1 to ptr+3 in the palette.
Script_CopyPalette4:                    ; $831C
        LDA (script_ptr),Y
        STA (ptr),Y
        INY
        CPY #$04                        ; four bytes: backdrop and three colours
        BNE Script_CopyPalette4
        TYA                             ; A = 4: command and three colours
        JMP Script_Advance

; Script command $6F: mask.b: script speed
Cmd_SpeedMask:                          ; $8329
        LDA (script_ptr),Y
        STA script_speed_mask
        LDA #$02                        ; command and operands: 2 bytes
        JMP Script_Advance

; Script command $70: count.b
Cmd_LoopStart:                          ; $8333
        LDX script_sp
        INC script_sp
        LDA (script_ptr),Y
        STA script_loop_count,X
        LDA script_ptr
        CLC
        ADC #$02                        ; the loop body begins after this command
        STA script_ptr
        STA script_stack_lo,X
        LDA script_ptr+1
        ADC #$00
        STA script_ptr+1
        STA script_stack_hi,X
        JMP Script_Next

; Script command $71
Cmd_LoopEnd:                            ; $8352
        LDX script_sp
        DEX
        DEC script_loop_count,X
        BEQ @finished
        LDA script_stack_lo,X
        STA script_ptr
        LDA script_stack_hi,X
        STA script_ptr+1
        JMP Script_Next
@finished:
        DEC script_sp
        LDA #$01
        JSR Script_Advance
        JMP Script_Next

; Script command $72: halt the script until an enemy resumes it
Cmd_ToggleRun:                          ; $8371
        LDA script_running
        BEQ @off
        LDA #$00
        STA script_running
        LDA #$01
        JMP Script_Advance
@off:
        LDA #$01
        STA script_running
        JMP Script_Advance              ; A = 1: length of the command

; Script command $74: on.b
Cmd_SolidBackground:                    ; $8385
        LDA (script_ptr),Y
        STA solid_bg_on
        BEQ @no_solid
        LDA #$00                        ; forget an old hit
        STA ship_hit_wall
        LDA #$00
        STA ship_probe+1
@no_solid:
        LDA #$02                        ; command and operands: 2 bytes
        JMP Script_Advance

; Script command $76: mask.b
; Bit 7 stands for palette 3, bit 4 for palette 0.
Cmd_FadeOut:                            ; $839A
        LDA (script_ptr),Y
        STA mask
        LDA #$02                        ; state for all four palettes
        LDX #$03                        ; 4 times
@loop:
        ASL mask
        BCC @next
        STA fade_state,X
@next:
        DEX
        BPL @loop
        JMP Script_Advance

; Script command $73: palette.b, 3 colours
Cmd_FadeInTo:                           ; $83AF
        LDA (script_ptr),Y
        TAX
        LDA #FADE_IN
        STA fade_state,X
        LDA #FADE_START
        STA fade_level,X
        LDA (script_ptr),Y              ; palette * 3
        ASL A
        ADC (script_ptr),Y
        TAX
        INY
        LDA (script_ptr),Y
        STA palette_target+1,X
        INY
        LDA (script_ptr),Y
        STA palette_target+2,X
        INY
        LDA (script_ptr),Y
        STA palette_target+3,X
        LDA #$05                        ; command and operands: 5 bytes
        JMP Script_Advance

; Script command $77: mask.b
; Same mask as above.
Cmd_FadeIn:                             ; $83D9
        LDA (script_ptr),Y
        LDX #$03                        ; 4 times
@loop:
        ASL A
        BCC @next
        PHA
        LDA #FADE_IN
        STA fade_state,X
        LDA #FADE_START
        STA fade_level,X
        PLA
@next:
        DEX
        BPL @loop
        LDA #$02                        ; command and operands: 2 bytes
        JMP Script_Advance

; Script command $78: addr.w
Cmd_Call:                               ; $83F4
        LDX script_sp
        INC script_sp
        LDA script_ptr
        STA script_stack_lo,X
        LDA script_ptr+1
        STA script_stack_hi,X

; Script command $7A: addr.w
Cmd_Jump:                               ; $8402
        LDA (script_ptr),Y
        TAX
        INY
        LDA (script_ptr),Y
        STA script_ptr+1
        STX script_ptr
        JMP Script_Next

; Script command $79
Cmd_Return:                             ; $840F
        DEC script_sp
        LDX script_sp
        LDA script_stack_lo,X
        CLC                             ; behind the call, 3 bytes
        ADC #$03                        ; past the command and its address
        STA script_ptr
        LDA script_stack_hi,X
        ADC #$00
        STA script_ptr+1
        JMP Script_Next

; Script command $7B: palette.b
Cmd_PulsePalette:                       ; $8425
        LDA (script_ptr),Y
        TAX
        LDA #FADE_PULSE
        STA fade_state,X
        LDA #$00
        STA fade_level,X
        LDA #$02                        ; command and operands: 2 bytes
        JMP Script_Advance

; Create the ten letters of the end-of-run banner chosen by end_message.
Banner_SpawnEnd:                        ; $8437
        LDA #$03                        ; CHR bank with the letters
        STA mmc3_chr_shadow+4
        LDY #$09                        ; 10 times
@loop:
        LDA #OBJ_ACTIVE|OBJ_CHR2|OBJ_PAL2
        STA bullet_flags,Y
        LDX end_message
        LDA Banner_EndTypes,X
        STA bullet_type,Y
        TYA
        STA bullet_frame,Y
        LDA #$80                        ; all start in the middle
        STA bullet_x,Y
        STA bullet_y,Y
        LDA #$00
        STA bullet_x_frac,Y
        STA bullet_y_frac,Y
        STA bullet_vx,Y
        STA bullet_vy,Y
        STA bullet_vx_frac,Y
        STA bullet_vy_frac,Y
        LDA #$F0                        ; start of the spiral
        STA bullet_var,Y
        DEY
        BPL @loop
        RTS

; bullet_type per end_message value.
Banner_EndTypes:                        ; $8474
        .byte $10, $12, $13, $14

; Free enemies using CHR slot 2 and every ship slot.
Enemies_ClearForEnd:                    ; $8478
        LDX #ENEMY_SLOTS-1
@next_slot:
        LDA enemy_flags,X
        AND #OBJ_CHR_MASK
        CMP #OBJ_CHR2                   ; the letters need that CHR slot
        BNE @next
        STA enemy_flags,X
@next:
        DEX
        BPL @next_slot
        LDX #SHIP_SLOTS-1
@loop:
        LSR ship_flags,X
        DEX
        BPL @loop
        RTS

; Clear all bullets and create the ten title letters.
Banner_SpawnTitle:                      ; $848F
        LDX #BULLET_SLOTS-1
@loop1:
        LSR bullet_flags,X
        DEX
        BPL @loop1
        LDY #$09                        ; 10 times
@loop2:
        LDA #OBJ_ACTIVE|OBJ_PAL3
        STA bullet_flags,Y
        LDA #BULLET_TEXT_NAXATSOFT
        STA bullet_type,Y
        TYA
        STA bullet_frame,Y
        LDA #$80                        ; fly in from the middle
        STA bullet_x,Y
        STA bullet_y,Y
        LDA #$00
        STA bullet_x_frac,Y
        STA bullet_y_frac,Y
        STA bullet_vx,Y
        STA bullet_vy,Y
        STA bullet_vx_frac,Y
        STA bullet_vy_frac,Y
        LDA #$F0                        ; start of the spiral
        STA bullet_var,Y
        DEY
        BPL @loop2
        RTS

; Script command $7D: n.b: large text object
Cmd_ShowText:                           ; $84CC
        LDA game_active
        BEQ @run_over
        LDA #$03                        ; CHR bank with the letters
        STA mmc3_chr_shadow+2
        LDA (script_ptr),Y
        STA enemy_frame                 ; which text
        LDA #OBJ_ACTIVE|OBJ_STILL|OBJ_PAL2
        STA enemy_flags
        LDA #ENEMY_STAGE_BANNER
        STA enemy_type
        LDA #$00
        STA enemy_hp
        LDA #$80                        ; for 128 frames, in the middle
        STA enemy_var
        STA enemy_x
        LSR A
        STA enemy_y
@run_over:
        LDA #$02                        ; command and operands: 2 bytes
        JMP Script_Advance

; Script command $75: end of stage for this mode
Cmd_EndStage:                           ; $84F8
        LDA game_active
        BEQ @run_over
        LDY game_mode
        LDA EndStage_ModeTable,Y
        STA ptr
        LDA EndStage_ModeTable+1,Y
        STA ptr+1
        JSR JumpToPointer
@run_over:
        LDA #$01
        JMP Script_Advance

EndStage_ModeTable:                     ; $8510
        .addr EndStage_Normal, EndStage_Return, EndStage_Return, EndStage_Zanki

EndStage_Normal:                        ; $8518
        LDA #$03                        ; CHR bank with the letters
        STA mmc3_chr_shadow+2
        LDA #OBJ_ACTIVE|OBJ_STILL|OBJ_PAL2
        STA a:enemy_flags
        LDA #ENEMY_COMPLETE_BANNER
        STA enemy_type
        LDA #$40                        ; row 64
        STA enemy_y                     ; row 64
        ASL A                           ; column 128, for 128 frames
        STA enemy_x
        STA enemy_var
        ASL A
        STA enemy_hp
        STA enemy_frame
        LDA #SHIP_PLAYER_AUTOPILOT
        STA a:ship_type
        STA a:ship_flags+3              ; the charge glow goes out

EndStage_Return:                        ; $8541
        RTS

; Zanki Attack has only one stage: the run is complete.
EndStage_Zanki:                         ; $8542
        LDY #$00
        STY script_running
        STY game_active
        INY
        STY end_message
        RTS

; Script command $7E: sound.b
Cmd_PlayMusic:                          ; $854D
        LDA game_active
        BEQ @run_over
        LDA current_music
        CMP #MUSIC_TIME_WARNING
        BEQ @run_over
        CMP #MUSIC_OVER
        BEQ @run_over
        LDA (script_ptr),Y
        STA snd_request_music
        STA current_music
@run_over:
        LDA #$02                        ; command and operands: 2 bytes
        JMP Script_Advance

; Script command $67: n.b: wait n script ticks
Cmd_Wait:                               ; $8568
        LDA (script_ptr),Y
        STA script_wait
        LDA #$02                        ; command and operands: 2 bytes
        JMP Script_Advance

; Script command $7C: map.b
; See map_header in include/script.inc for the 15 descriptor bytes.
Cmd_LoadMap:                            ; $8571
        LDA (script_ptr),Y
        ASL A                           ; two bytes per entry
        TAY
        LDA StageMap_Table,Y
        STA ptr
        LDA StageMap_Table+1,Y
        STA ptr+1
        LDY #$00
        LDA (ptr),Y
        STA map_bank
        LDX #MMC3_PRG_A000
        JSR Bank_Set
        LDY #$01
        LDA (ptr),Y
        STA map_pages
        INY
        LDA (ptr),Y
        STA map_pages+1
        INY
        LDA (ptr),Y
        STA map_blocks
        INY
        LDA (ptr),Y
        STA map_blocks+1
        INY
        LDA (ptr),Y
        STA map_block_tiles
        INY
        LDA (ptr),Y
        STA map_block_tiles+1
        INY
        LDA (ptr),Y
        STA map_block_attrs
        INY
        LDA (ptr),Y
        STA map_block_attrs+1
        INY
        LDA (ptr),Y
        STA map_solid
        INY
        LDA (ptr),Y
        STA map_solid+1
        INY
        LDA (ptr),Y
        STA mmc3_chr_shadow
        INY
        LDA (ptr),Y
        STA mmc3_chr_shadow+1
        INY
        LDA #$00
        STA stage_scroll
        STA scroll_x
        LDA ppuctrl_shadow
        AND #$FE                        ; left name table
        STA ppuctrl_shadow
        LDA (ptr),Y
        STA stage_scroll+1
        INY
        LDA (ptr),Y
        STA src2
        INY
        LDA (ptr),Y
        STA src2+1
        LDY #$08                        ; 9 times
@palette_loop:
        LDA (src2),Y
        STA palette_target+1,Y
        DEY
        BPL @palette_loop
        LDA #$10                        ; one row at once
        STA scroll_speed
        LDA #$02                        ; command and operands: 2 bytes
        JMP Script_Advance

; descriptor per map number.
StageMap_Table:                         ; $85F5
        .addr StageMap_00, StageMap_01, StageMap_02, StageMap_03 ; $00
        .addr StageMap_04, StageMap_05, StageMap_06, StageMap_07 ; $04
        .addr StageMap_08, StageMap_09, StageMap_10, StageMap_11 ; $08
        .addr StageMap_12, StageMap_13, StageMap_14, StageMap_15 ; $0C
        .addr StageMap_16, StageMap_17, StageMap_18, StageMap_19 ; $10
        .addr StageMap_20, StageMap_21, StageMap_22, StageMap_23 ; $14
        .addr StageMap_24, StageMap_25, StageMap_26 ; $18

; Map 0: starfield.
StageMap_00:                            ; $862B
        map_header 0, Map00_Pages, Map00_Blocks, Map00_BlockTiles, Map00_BlockAttrs, Map_Solid0, $40, $42, 255, Map00_Palette

; Map 1: purple nebula, wavy.
StageMap_01:                            ; $863B
        map_header 0, Map_Solid0, Map01_Blocks, Map01_BlockTiles, Map_Solid0, Map_Solid0, $76, $52, 1, Map01_Palette

; Map 2: corridor.
StageMap_02:                            ; $864B
        map_header 1, Map02_Pages, Map02_Blocks, Map02_BlockTiles, Map02_BlockAttrs, Map_Solid0, $54, $56, 99, Map02_Palette

; Map 3: green platform.
StageMap_03:                            ; $865B
        map_header 1, Map03_Pages, Map03_Blocks, Map03_BlockTiles, Map03_BlockAttrs, Map_Solid0, $5C, $5E, 32, Map03_Palette

; Map 4: starfield.
StageMap_04:                            ; $866B
        map_header 0, Map00_Pages, Map00_Blocks, Map00_BlockTiles, Map00_BlockAttrs, Map_Solid0, $40, $42, 64, Map00_Palette

; Map 5: blue nebula.
StageMap_05:                            ; $867B
        map_header 0, Map_Solid0, Map01_Blocks, Map01_BlockTiles, Map_Solid0, Map_Solid0, $76, $52, 1, Map05_Palette

; Map 6: drifting wreckage.
StageMap_06:                            ; $868B
        map_header 3, Map06_Pages, Map06_Blocks, Map06_BlockTiles, Map06_BlockAttrs, Map_Solid0, $44, $46, 255, Map06_Palette

; Map 7: asteroids and pylons.
StageMap_07:                            ; $869B
        map_header 3, Map07_Pages, Map07_Blocks, Map07_BlockTiles, Map07_BlockAttrs, Map_Solid0, $48, $4A, 240, Map07_Palette

; Map 23: starfield.
StageMap_23:                            ; $86AB
        map_header 0, Map00_Pages, Map00_Blocks, Map00_BlockTiles, Map00_BlockAttrs, Map_Solid0, $40, $42, 255, Map00_Palette

; Map 24: purple nebula, wavy.
StageMap_24:                            ; $86BB
        map_header 0, Map_Solid0, Map01_Blocks, Map01_BlockTiles, Map_Solid0, Map_Solid0, $76, $52, 1, Map01_Palette

; Map 25: starfield.
StageMap_25:                            ; $86CB
        map_header 0, Map00_Pages, Map00_Blocks, Map00_BlockTiles, Map00_BlockAttrs, Map_Solid0, $40, $42, 64, Map00_Palette

; Map 26: purple towers.
StageMap_26:                            ; $86DB
        map_header 5, Map26_Pages, Map26_Blocks, Map26_BlockTiles, Map26_BlockAttrs, Map_Solid0, $38, $3A, 255, Map26_Palette

; Map 8: Boss2Gunship.
StageMap_08:                            ; $86EB
        map_header 0, Map_Solid0, Map08_Blocks, Map08_BlockTiles, Map08_BlockAttrs, Map08_Solid, $76, $76, 1, Map08_Palette

; Map 9: MiniBoss5Hatch (blank; the boss draws itself).
StageMap_09:                            ; $86FB
        map_header 0, Map_Solid0, Map_Solid0, Map_Solid0, Map_Solid0, Map09_Solid, $62, $66, 1, Map09_Palette

; Map 10: Boss1Arms.
StageMap_10:                            ; $870B
        map_header 1, Map_Solid0, Map10_Blocks, Map10_BlockTiles, Map_Solid0, Map10_Solid, $74, $76, 1, Map10_Palette

; Map 11: Boss3LaserWhip.
StageMap_11:                            ; $871B
        map_header 1, Map_Solid0, Map11_Blocks, Map11_BlockTiles, Map11_BlockAttrs, Map11_Solid, $78, $7A, 1, Map11_Palette

; Map 12: MiniBoss6Cannon.
StageMap_12:                            ; $872B
        map_header 2, Map_Solid0, Map12_Blocks, Map12_BlockTiles, Map12_BlockAttrs, Map12_Solid, $70, $72, 1, Map12_Palette

; Map 13: MiniBoss7Warper.
StageMap_13:                            ; $873B
        map_header 2, Map_Solid0, Map13_Blocks, Map13_BlockTiles, Map13_BlockAttrs, Map13_Solid, $64, $66, 1, Map13_Palette

; Map 14: Boss4Form2Turrets.
StageMap_14:                            ; $874B
        map_header 4, Map_Solid0, Map14_Blocks, Map14_BlockTiles, Map14_BlockAttrs, Map14_Solid, $6C, $6E, 1, Map14_Palette

; Map 15: MiniBoss8Beams.
StageMap_15:                            ; $875B
        map_header 4, Map_Solid0, Map15_Blocks, Map15_BlockTiles, Map15_BlockAttrs, Map15_Solid, $68, $6A, 1, Map15_Palette

; Map 18: MiniBoss10Tentacles.
StageMap_18:                            ; $876B
        map_header 4, Map_Solid0, Map18_Blocks, Map18_BlockTiles, Map18_BlockAttrs, Map18_Solid, $34, $36, 1, Map18_Palette

; Map 19: MiniBoss9Rammer.
StageMap_19:                            ; $877B
        map_header 4, Map_Solid0, Map19_Blocks, Map19_BlockTiles, Map19_BlockAttrs, Map19_Solid, $60, $62, 1, Map19_Palette

; Map 20: TbcBoss.
StageMap_20:                            ; $878B
        map_header 4, Map20_Pages, Map20_Blocks, Map20_BlockTiles, Map20_BlockAttrs, Map_Solid0, $7C, $7E, 2, Map20_Palette

; Map 16: FinalBoss hatch.
StageMap_16:                            ; $879B
        map_header 4, Map_Solid0, Map16_Blocks, Map16_BlockTiles, Map16_BlockAttrs, Map_Solid0, $74, $18, 1, Map16_Palette

; Map 17: Boss4Form1ClusterBomber (blank).
StageMap_17:                            ; $87AB
        map_header 4, Map_Solid0, Map_Solid0, Map_Solid0, Map_Solid0, Map17_Solid, $4C, $4E, 1, Map17_Palette

; Map 21: staff roll (blank).
StageMap_21:                            ; $87BB
        map_header 0, Map_Solid0, Map_Solid0, Map_Solid0, Map_Solid0, Map_Solid0, $00, $02, 1, Map21_Palette

; Map 22: blue base.
StageMap_22:                            ; $87CB
        map_header 2, Map22_Pages, Map22_Blocks, Map22_BlockTiles, Map22_BlockAttrs, Map_Solid0, $40, $42, 18, Map22_Palette
