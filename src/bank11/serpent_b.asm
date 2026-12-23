; SerpentB
; bank 11, $AD59-$AE04

; Type $39: second serpent; homes, stops to aim, charges.
; Slot 0 is the head and keeps the state; every other part follows the one before it.
; enemy_angle+1 is borrowed for the extra speed of the charge.
SerpentB_Update:                        ; $AD59
        LDA enemy_frame,X
        CMP #FRAME_SERPENT_BODY
        BNE @head
        JMP Enemy_FollowPrevious
@head:
        JSR Enemy_BounceX
        JSR Enemy_BounceY
        LDY enemy_anim
        LDA SerpentB_States,Y
        STA ptr
        LDA SerpentB_StatesHi,Y
        STA ptr+1
        JSR JumpToPointer
        LDA enemy_angle+1               ; speed 3, up to 8 in a charge
        CLC
        ADC #$03                        ; at least 3
        TAY
        JSR Enemy_SetVelocity
        JMP Enemy_FrameFromAngle

; State handlers, low bytes then high bytes.
SerpentB_States:                        ; $AD86
        .lobytes SerpentB_Home, SerpentB_Aim, SerpentB_Charge

SerpentB_StatesHi:                      ; $AD89
        .hibytes SerpentB_Home, SerpentB_Aim, SerpentB_Charge

SerpentB_Home:                          ; $AD8C
        DEC enemy_var
        BNE @steer
        LDA enemy_flags
        ORA #OBJ_STILL|OBJ_COARSE       ; stop to aim
        STA enemy_flags
        LDA #$40                        ; 64 frames
        STA enemy_var
        INC enemy_anim
@steer:
        LDA game_frame
        AND #$03                        ; steer every 4th frame, keep turning in between
        BNE @keep_turning
        LDA enemy_angle,X
        PHA
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        PLA                             ; amount turned = new angle - old angle
        SEC
        SBC enemy_angle,X
        EOR #$FF                        ; negative
        CLC
        ADC #$01
        STA enemy_state,X
        RTS
@keep_turning:
        LDA enemy_angle,X
        CLC
        ADC enemy_state,X
        STA enemy_angle,X
        RTS

SerpentB_Aim:                           ; $ADC7
        DEC enemy_var
        BNE @turn
        LDA enemy_flags
        AND #<~(OBJ_STILL|OBJ_COARSE)   ; go
        STA enemy_flags
        LDA #$40                        ; 64 frames
        STA enemy_var
        LDA #$05                        ; start fast
        STA enemy_angle+1
        INC enemy_anim
@turn:
        LDA #$02                        ; by 2 steps of 1/128 turn
        JMP Enemy_TurnToPlayer

SerpentB_Charge:                        ; $ADE4
        LDA game_frame
        AND #$03                        ; every 4 frames
        BNE @slow_down
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
@slow_down:
        DEC enemy_var
        BNE @exit
        DEC enemy_angle+1
        BNE @again
        LDA #$00
        STA enemy_anim
        RTS
@again:
        LDA #$08                        ; 8 frames
        STA enemy_var
@exit:
        RTS
