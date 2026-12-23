; End-of-run and title letters
; bank 10, $99E7-$9A96

; Bullet type $10, $11, $12, $13, $14.
; The letters spiral in from the centre, spread out, then move up.
BulletTextGameOver_Update:              ; $99E7
        LDA bullet_flags,X
        AND #BULLET_PIERCES             ; spread out already?
        BNE @spread
        LDA bullet_var,X
        SEC
        SBC #$04                        ; bullet_var falls from $F0 by 4: radius and angle
        STA bullet_var,X
        BNE @spiral
        LDA bullet_flags,X
        ORA #BULLET_PIERCES
        STA bullet_flags,X
        LDA Banner_LetterVx,X
        STA bullet_vx,X
        LDA #$00
        STA bullet_vy,X
@spiral:
        LDA bullet_var,X
        LSR A                           ; radius
        TAY
        TXA                             ; slot number = letter; each starts 16 steps further
        ASL A
        ASL A
        ASL A
        ASL A
        ADC bullet_var,X
        JSR PolarToVector
        LDA #$00                        ; whole pixels only
        STA vec_x
        STA vec_y
        JSR Banner_SetX
        JMP Banner_SetY
@spread:
        LDA bullet_var,X
        CMP #$07                        ; seven frames of drifting apart
        BEQ @rise
        INC bullet_var,X
        RTS
@rise:
        LDA bullet_flags,X
        ORA #OBJ_STILL                  ; ...then stay in line
        STA bullet_flags,X
        LDA bullet_y,X
        CMP #64                         ; row 64: stop
        BEQ @exit
        LDA bullet_y,X
        SEC
        SBC #$04                        ; up 4 pixels a frame
        STA bullet_y,X
@exit:
        RTS

; Place a banner letter horizontally.
Banner_SetX:                            ; $9A4C
        LDA vec_x+1                     ; sign into the high byte
        BPL @positive
        DEC vec_x
@positive:
        CLC
        ADC #$80                        ; from the middle of the screen
        PHA
        LDA vec_x
        ADC #$00
        BNE Banner_HideLetterPop
        PLA                             ; hide it when it is off the screen
        CMP #$08                        ; less than 8 pixels from a side
        BCC Banner_HideLetter
        CMP #$F8                        ; less than 8 pixels from a side
        BCS Banner_HideLetter
        STA bullet_x,X
        RTS

; Place a banner letter vertically.
Banner_SetY:                            ; $9A69
        LDA vec_y+1                     ; sign into the high byte
        BPL @positive
        DEC vec_y
@positive:
        CLC
        ADC #$80                        ; from the middle of the screen
        PHA
        LDA vec_y
        ADC #$00
        BNE Banner_HideLetterPop
        PLA
        CMP #$D7                        ; below the play field
        BCS Banner_HideLetter
        STA bullet_y,X
        RTS

Banner_HideLetterPop:                   ; $9A82
        PLA

Banner_HideLetter:                      ; $9A83
        LDA #$80                        ; parked in the middle, not shown
        STA bullet_x,X
        ASL A
        STA bullet_y,X                  ; y = 0
        RTS

; horizontal speed per letter.
Banner_LetterVx:                        ; $9A8D
        .byte $FB, $FC, $FD, $FE, $FF, $00, $01, $02, $03, $04
