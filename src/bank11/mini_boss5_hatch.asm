; MiniBoss5Hatch
; bank 11, $B0A9-$B187

; Type $61: boss: spiral of bullets, then it opens and fires eight beams down; repeats (picture copied to VRAM frame by frame).
MiniBoss5Hatch_Update:                  ; $B0A9
        JSR Boss_ScrollBgX
        LDA #JOB_BOSS_20X10             ; redraw the boss picture during this frame's IRQ
        STA split_job
        LDA enemy_hp
        BPL @run_state                  ; invulnerable until the script stops for the fight
        LDA script_running
        BNE MiniBoss5Hatch_Return
        LDA #$40                        ; 64 hit points
        STA enemy_hp
@run_state:
        LDY enemy_state
        LDA MiniBoss5Hatch_States,Y
        STA ptr
        LDA MiniBoss5Hatch_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
MiniBoss5Hatch_States:                  ; $B0CE
        .lobytes MiniBoss5Hatch_PickSide, MiniBoss5Hatch_FireSpiral, MiniBoss5Hatch_Open
        .lobytes MiniBoss5Hatch_FireBeams
        .lobytes MiniBoss5Hatch_Close

MiniBoss5Hatch_StatesHi:                ; $B0D3
        .hibytes MiniBoss5Hatch_PickSide, MiniBoss5Hatch_FireSpiral, MiniBoss5Hatch_Open
        .hibytes MiniBoss5Hatch_FireBeams
        .hibytes MiniBoss5Hatch_Close

MiniBoss5Hatch_PickSide:                ; $B0D8
        LDA #$30                        ; drift toward the player for 48 frames
        STA enemy_var
        LDA enemy_x
        CMP ship_x
        BCS @go_left
        INC enemy_vx
        BNE MiniBoss5Hatch_NextState
@go_left:
        DEC enemy_vx

MiniBoss5Hatch_NextState:               ; $B0ED
        INC enemy_state

MiniBoss5Hatch_Return:                  ; $B0F0
        RTS

MiniBoss5Hatch_FireSpiral:              ; $B0F1
        DEC enemy_var
        BNE @fire
        INC enemy_state
        LDA #$50                        ; length of the beam attack
        STA enemy_var
        LDA #$00
        STA enemy_vx
@fire:
        LDA #$04                        ; turn 4 steps and shoot, every frame
        JSR Enemy_TurnAndShoot
        JMP Enemy_ReverseVx

MiniBoss5Hatch_Open:                    ; $B10B
        LDA #$34                        ; frames 0-3, 5 ticks each
        JSR Enemy_AnimLoop
        BNE @animating
        INC enemy_state
@animating:
        RTS

MiniBoss5Hatch_Close:                   ; $B116
        LDA #$04                        ; back to frame 0, 5 ticks each
        JSR Enemy_AnimBack
        BNE @animating
        LDA #$00
        STA enemy_state
@animating:
        RTS

MiniBoss5Hatch_FireBeams:               ; $B123
        DEC enemy_var
        BEQ MiniBoss5Hatch_NextState
        LDA enemy_var
        CMP #$60                        ; 96 frames
        BCS @exit
        LDA game_frame
        AND #$0F                        ; eight beams every 16 frames
        BNE @exit
        LDA #$08                        ; eight beams or none
        JSR FindFreeBullets
        BMI @exit
        LDX #$08                        ; 8 times
@loop:
        LDY slot_list,X
        LDA enemy_x
        CLC
        ADC MiniBoss5Hatch_BeamOffsetX-1,X
        STA bullet_x,Y
        LDA #$00
        ADC MiniBoss5Hatch_BeamOffsetXHi-1,X ; skip a beam that is off the side
        BNE @next
        LDA MiniBoss5Hatch_BeamY-1,X
        STA bullet_y,Y
        LDA #OBJ_ACTIVE|BULLET_PIERCES|OBJ_COARSE|OBJ_CHR3|OBJ_PAL2
        STA bullet_flags,Y
        LDA #BULLET_HATCH_BEAM
        STA bullet_type,Y
        STA bullet_vy,Y                 ; the type number doubles as the speed: 10 pixels down
        LDA #$00
        STA bullet_vx,Y
        STA bullet_frame,Y
@next:
        DEX
        BNE @loop
@exit:
        RTS

MiniBoss5Hatch_BeamOffsetX:             ; $B170
        .byte $C0, $D0, $E0, $F0, $10, $20, $30, $40

MiniBoss5Hatch_BeamOffsetXHi:           ; $B178
        .byte $FF, $FF, $FF, $FF, $00, $00, $00, $00

MiniBoss5Hatch_BeamY:                   ; $B180
        .byte $40, $50, $30, $60, $60, $30, $50, $40
