; Score and clock
; bank 15, $EDB2-$EEB3

; Add enemy X's score value.
;   In: X = enemy
;   Changes: A
Score_AddEnemy:                         ; $EDB2
        LDA enemy_score,X
        AND #$0F                        ; lower digit: value
        STA score_digit
        LDA enemy_score,X
        LSR A
        LSR A
        LSR A
        LSR A

; Add A to the digit score_digit, with carry; not during demos.
;   In: A = points, score_digit = first digit (0 = ones)
;   Changes: A; X and Y are kept
Score_Add:                              ; $EDC0
        STX save_x
        LDX game_active                 ; no score before the start or after the end
        BEQ @mode_check
        BIT demo_state                  ; nor in a demo
        BMI @mode_check
        LDX score_digit
@loop1:
        CLC                             ; add to one digit tile
        ADC score,X
        STA score,X
        CMP #DIGIT_0+10
        BCC @mode_check
        SBC #10                         ; carry to the next digit
        STA score,X
        LDA #$01
        INX
        CPX #$07                        ; past the seventh digit?
        BNE @loop1
        LDA #DIGIT_0+9                  ; all nines
@loop2:
        STA status_row_pending,X
        DEX
        BNE @loop2
@mode_check:
        LDX game_mode
        LDA Score_ModeTable,X
        STA ptr
        LDA Score_ModeTable+1,X
        STA ptr+1
        LDX save_x

; JMP (ptr). Used as an indirect JSR.
;   In: ptr = target
;   Call with JSR; the target returns to the caller
JumpToPointer:                          ; $EDF6
        JMP (ptr)

; extra check per game_mode after scoring.
Score_ModeTable:                        ; $EDF9
        .addr Return, Return, Score_CheckScoreCap, Return

; Score Attack: stop when the top digit reaches 1.
Score_CheckScoreCap:                    ; $EE01
        LDA score+6
        CMP #DIGIT_0+1
        BNE @exit
        LDA #END_COMPLETE
        STA end_message
        LDA #$00
        STA game_active
@exit:
        RTS

; Called by NMI: advance the clock, then the mode's time check.
Clock_Tick:                             ; $EE11
        LDA a:ship_type                 ; the clock stops on the autopilot
        CMP #SHIP_PLAYER_AUTOPILOT
        BEQ Clock_Return
        LDA game_active
        BEQ Clock_Return
        LDY #DIGIT_0
        LDX #$06                        ; hundredths go up by two per frame
        INC clock-1,X
@loop:
        INC clock-1,X
        LDA clock-1,X
        CMP Clock_DigitLimits-1,X
        BNE @no_carry
        STY clock-1,X
        DEX
        BNE @loop
        LDA #END_TIME_OVER              ; 59:59:99 reached
        STA end_message
        STX game_active
@no_carry:
        LDY game_mode
        LDA Clock_ModeTable,Y
        STA nmi_ptr
        LDA Clock_ModeTable+1,Y
        STA nmi_ptr+1
        JMP (nmi_ptr)

Clock_Return:                           ; $EE46
        RTS

Clock_DigitLimits:                      ; $EE47
        .byte $26, $2A, $26, $2A, $2A, $2A

; time check per game_mode.
Clock_ModeTable:                        ; $EE4D
        .addr Return, Clock_CheckScoreAttack, Clock_CheckTimeAttack, Return

; Score Attack: warning music near the end, stop at two minutes.
Clock_CheckScoreAttack:                 ; $EE55
        LDX #$05                        ; 6 times
@loop:
        LDA clock,X
        CMP Clock_WarningTime,X
        BNE @not_yet
        DEX
        BPL @loop
        LDA #MUSIC_TIME_WARNING
        STA snd_request_music
        STA current_music
@not_yet:
        LDA clock+1
        CMP #DIGIT_0+2
        BNE @exit
        LDA #END_TIME_UP
        STA end_message
        LDA #$00
        STA game_active
@exit:
        RTS

; six clock digits.
Clock_WarningTime:                      ; $EE78
        .byte $20, $21, $23, $20, $20, $20

; Time Attack: at 2 minutes the score limit must have been reached; the run ends at 5 minutes.
Clock_CheckTimeAttack:                  ; $EE7E
        LDA clock+1
        CMP #DIGIT_0+5
        BEQ @time_over
        CMP #DIGIT_0+2
        BNE @exit
        LDX #$06                        ; every digit above the tested one has to be 0
        CPX limit_digit
        BEQ @compare
@loop:
        LDA score,X
        CMP #DIGIT_0
        BNE @exit
        DEX
        CPX limit_digit
        BNE @loop
@compare:
        LDA score,X
        CMP limit_value
        BEQ @exit
        BCS @exit                       ; reached or passed: go on
        BCC @end_run
@time_over:
        LDA #END_TIME_OVER
        STA end_message
@end_run:
        LDA #$00
        STA game_active
        LDA #$FF                        ; marks a run that failed the limit
        STA lives
@exit:
        RTS
