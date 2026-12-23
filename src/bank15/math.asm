; Random, decimal and vector maths
; bank 15, $EEB4-$F320

; Random signed offsets in vec_x and vec_y, halved A+1 times. Reads sound tables as noise.
;   In: A = halvings - 1, Y = 0-15
;   Out: vec_x, vec_y (signed 16-bit)
;   Changes: A
RandomOffset:                           ; $EEB4
        STA halvings                    ; page $D0 = sound tables, used as noise
        LDA #$D0                        ; page of the sound tables
        STA ptr+1
        LDA random+1
        STA ptr
        LDA (ptr),Y
        STA vec_y
        LDA random
        STA ptr
        LDA (ptr),Y
        STA vec_x
        LDA #$00
        STA vec_x+1
        STA vec_y+1
@halve:
        LDA vec_x                       ; arithmetic shift right
        CMP #$80                        ; carry = sign
        ROR A
        STA vec_x
        LDA vec_y
        CMP #$80                        ; carry = sign
        ROR A
        STA vec_y
        DEC halvings
        BPL @halve
        LDA vec_x
        BPL @positive_x
        DEC vec_x+1
@positive_x:
        LDA vec_y                       ; sign extension
        BPL @exit
        DEC vec_y+1
@exit:
        RTS

; A to two digit tiles: Y = tens, A = ones.
;   In: A = 0-99
;   Out: Y = tens tile, A = ones tile
ToDecimalTiles:                         ; $EEF1
        LDY #$00
@loop:
        CMP #$0A                        ; count the tens
        BCC @done
        SBC #$0A                        ; count the tens
        INY
        JMP @loop
@done:
        PHA
        TYA
        CLC
        ADC #DIGIT_0
        TAY
        PLA
        CLC
        ADC #DIGIT_0
        RTS

; no reader found: $EF08-$EF16
; Code without a caller: vec_x = 2 x sine(A), then the same with the cosine.
Unused_Sine2:                           ; $EF08
        ASL A
        TAX
        LDA Sine_Table,X
        ASL A
        STA vec_x
        LDA Sine_Table+1,X
        ROL A
        STA vec_x+1
        RTS

; no reader found: $EF17-$EF25
Unused_Cosine2:                         ; $EF17
        ASL A
        TAX
        LDA Cosine_Table,X
        ASL A
        STA vec_x
        LDA Cosine_Table+1,X
        ROL A
        STA vec_x+1
        RTS

; vec_x, vec_y = step along heading A.
;   In: A = angle
;   Out: vec_x, vec_y
;   Changes: A, X
Heading_Offset:                         ; $EF26
        ASL A
        TAX
        LDA Heading_StepTable,X
        STA vec_x
        LDA Heading_StepTable+1,X
        STA vec_x+1
        LDA Heading_StepTableY,X
        STA vec_y
        LDA Heading_StepTableY+1,X
        STA vec_y+1
        RTS

; vec_x = sine(A) x Y.
;   In: A = angle, Y = factor
;   Out: vec_x (signed 8.8)
;   Changes: A, Y
MulSine:                                ; $EF3D
        STY factor
        ASL A
        TAY
        LDA #$00
        STA vec_x
        STA vec_x+1
        LDA Sine_Table,Y
        STA vec_y
        LDA Sine_Table+1,Y
        STA vec_y+1
        LDY #$07                        ; 8 times
@bit_loop:
        LSR factor
        BCC @next_bit
        LDA vec_x
        CLC
        ADC vec_y
        STA vec_x
        LDA vec_x+1
        ADC vec_y+1
        STA vec_x+1
@next_bit:
        ASL vec_y
        ROL vec_y+1
        DEY
        BPL @bit_loop
        RTS

; vec_x = cosine(A) x Y.
;   In: A = angle, Y = factor
;   Out: vec_x (signed 8.8)
;   Changes: A, Y
MulCosine:                              ; $EF6C
        STY factor
        ASL A
        TAY
        LDA #$00
        STA vec_x
        STA vec_x+1
        LDA Cosine_Table,Y
        STA vec_y
        LDA Cosine_Table+1,Y
        STA vec_y+1
        LDY #$07                        ; 8 times
@bit_loop:
        LSR factor
        BCC @next_bit
        LDA vec_x
        CLC
        ADC vec_y
        STA vec_x
        LDA vec_x+1
        ADC vec_y+1
        STA vec_x+1
@next_bit:
        ASL vec_y
        ROL vec_y+1
        DEY
        BPL @bit_loop
        RTS

; vec_x = sine(A) x Y, vec_y = cosine(A) x Y. A = heading 0-127.
;   In: A = angle 0-127 (0 = down, 32 = right), Y = speed
;   Out: vec_x, vec_y (signed 8.8)
;   Changes: A; X and Y are kept
PolarToVector:                          ; $EF9B
        CPY #$04                        ; speeds 4 and 8 are used most: shifts only
        BEQ @times4
        CPY #$08                        ; as below
        BEQ @times8
        STX save_xy
        STY factor
        ASL A
        TAX
        TYA
        PHA
        LDA #$00
        STA vec_x
        STA vec_x+1
        STA vec_y
        STA vec_y+1
        LDA Sine_Table,X
        STA mul_x
        LDA Sine_Table+1,X
        STA mul_x+1
        LDA Cosine_Table,X
        STA mul_y
        LDA Cosine_Table+1,X
        STA mul_y+1
        LDY #$07                        ; shift and add for the others
@bit_loop:
        LSR factor
        BCC @next_bit
        LDA vec_x
        CLC
        ADC mul_x
        STA vec_x
        LDA vec_x+1
        ADC mul_x+1
        STA vec_x+1
        LDA vec_y
        CLC
        ADC mul_y
        STA vec_y
        LDA vec_y+1
        ADC mul_y+1
        STA vec_y+1
@next_bit:
        ASL mul_x
        ROL mul_x+1
        ASL mul_y
        ROL mul_y+1
        DEY
        BPL @bit_loop
        PLA
        TAY
        LDX save_xy
        RTS
@times4:
        STY save_xy
        ASL A
        TAY
        LDA Sine_Table+1,Y
        STA vec_x+1
        LDA Sine_Table,Y
        ASL A
        ROL vec_x+1
        ASL A
        ROL vec_x+1
        STA vec_x
        LDA Cosine_Table+1,Y
        STA vec_y+1
        LDA Cosine_Table,Y
        ASL A
        ROL vec_y+1
        ASL A
        ROL vec_y+1
        STA vec_y
        LDY save_xy
        RTS
@times8:
        STY save_xy
        ASL A
        TAY
        LDA Sine_Table+1,Y
        STA vec_x+1
        LDA Sine_Table,Y
        ASL A
        ROL vec_x+1
        ASL A
        ROL vec_x+1
        ASL A
        ROL vec_x+1
        STA vec_x
        LDA Cosine_Table+1,Y
        STA vec_y+1
        LDA Cosine_Table,Y
        ASL A
        ROL vec_y+1
        ASL A
        ROL vec_y+1
        ASL A
        ROL vec_y+1
        STA vec_y
        LDY save_xy
        RTS

; Velocity of enemy X from enemy_angle and speed Y.
;   In: X = enemy, enemy_angle, Y = speed
;   Changes: A
Enemy_SetVelocity:                      ; $F04D
        LDA enemy_angle,X
        JSR PolarToVector
        LDA vec_x
        STA enemy_vx_frac,X
        LDA vec_x+1
        STA enemy_vx,X
        LDA vec_y
        STA enemy_vy_frac,X
        LDA vec_y+1
        STA enemy_vy,X
        RTS

; Velocity of shot Y from heading A, speed 8.
;   In: Y = shot, A = angle
;   Changes: A
Shot_SetVelocity:                       ; $F068
        STX factor
        ASL A
        TAX
        LDA Sine_Table,X
        STA vec_x
        LDA Sine_Table+1,X
        ASL vec_x                       ; times 8
        ROL A
        ASL vec_x
        ROL A
        ASL vec_x
        ROL A
        STA shot_vx,Y
        LDA vec_x
        STA shot_vx_frac,Y
        LDA Cosine_Table,X
        STA vec_y
        LDA Cosine_Table+1,X
        ASL vec_y                       ; times 8
        ROL A
        ASL vec_y
        ROL A
        ASL vec_y
        ROL A
        STA shot_vy,Y
        LDA vec_y
        STA shot_vy_frac,Y
        LDX factor
        RTS

; signed 8.8, 128 steps plus a quarter turn.
Sine_Table:                             ; $F0A1
        .byte $00, $00, $0C, $00, $18, $00, $24, $00, $30, $00, $3E, $00, $4A, $00, $56, $00
        .byte $60, $00, $6C, $00, $78, $00, $82, $00, $8E, $00, $98, $00, $A2, $00, $AA, $00
        .byte $B4, $00, $BC, $00, $C4, $00, $CC, $00, $D4, $00, $DA, $00, $E0, $00, $E6, $00
        .byte $EC, $00, $F0, $00, $F4, $00, $F8, $00, $FA, $00, $FC, $00, $FE, $00, $FE, $00

Cosine_Table:                           ; $F0E1
        .byte $00, $01, $FE, $00, $FE, $00, $FC, $00, $FA, $00, $F8, $00, $F4, $00, $F0, $00
        .byte $EC, $00, $E6, $00, $E0, $00, $DA, $00, $D4, $00, $CC, $00, $C4, $00, $BC, $00
        .byte $B4, $00, $AA, $00, $A2, $00, $98, $00, $8E, $00, $82, $00, $78, $00, $6C, $00
        .byte $60, $00, $56, $00, $4A, $00, $3E, $00, $30, $00, $24, $00, $18, $00, $0C, $00
        .byte $00, $00, $F4, $FF, $E8, $FF, $DC, $FF, $D0, $FF, $C2, $FF, $B6, $FF, $AA, $FF
        .byte $A0, $FF, $94, $FF, $88, $FF, $7E, $FF, $72, $FF, $68, $FF, $5E, $FF, $56, $FF
        .byte $4C, $FF, $44, $FF, $3C, $FF, $34, $FF, $2C, $FF, $26, $FF, $20, $FF, $1A, $FF
        .byte $14, $FF, $10, $FF, $0C, $FF, $08, $FF, $06, $FF, $04, $FF, $02, $FF, $02, $FF
        .byte $00, $FF, $02, $FF, $02, $FF, $04, $FF, $06, $FF, $08, $FF, $0C, $FF, $10, $FF
        .byte $14, $FF, $1A, $FF, $20, $FF, $26, $FF, $2C, $FF, $34, $FF, $3C, $FF, $44, $FF
        .byte $4C, $FF, $56, $FF, $5E, $FF, $68, $FF, $72, $FF, $7E, $FF, $88, $FF, $94, $FF
        .byte $A0, $FF, $AA, $FF, $B6, $FF, $C2, $FF, $D0, $FF, $DC, $FF, $E8, $FF, $F4, $FF
        .byte $00, $00, $0C, $00, $18, $00, $24, $00, $30, $00, $3E, $00, $4A, $00, $56, $00
        .byte $60, $00, $6C, $00, $78, $00, $82, $00, $8E, $00, $98, $00, $A2, $00, $AA, $00
        .byte $B4, $00, $BC, $00, $C4, $00, $CC, $00, $D4, $00, $DA, $00, $E0, $00, $E6, $00
        .byte $EC, $00, $F0, $00, $F4, $00, $F8, $00, $FA, $00, $FC, $00, $FE, $00, $FE, $00

; offsets for the turn test.
Heading_StepTable:                      ; $F1E1
        .byte $00, $00, $80, $01, $00, $03, $80, $04, $00, $06, $C0, $07, $40, $09, $C0, $0A
        .byte $00, $0C, $80, $0D, $00, $0F, $40, $10, $C0, $11, $00, $13, $40, $14, $40, $15
        .byte $80, $16, $80, $17, $80, $18, $80, $19, $80, $1A, $40, $1B, $00, $1C, $C0, $1C
        .byte $80, $1D, $00, $1E, $80, $1E, $00, $1F, $40, $1F, $80, $1F, $C0, $1F, $C0, $1F

Heading_StepTableY:                     ; $F221
        .byte $00, $20, $C0, $1F, $C0, $1F, $80, $1F, $40, $1F, $00, $1F, $80, $1E, $00, $1E
        .byte $80, $1D, $C0, $1C, $00, $1C, $40, $1B, $80, $1A, $80, $19, $80, $18, $80, $17
        .byte $80, $16, $40, $15, $40, $14, $00, $13, $C0, $11, $40, $10, $00, $0F, $80, $0D
        .byte $00, $0C, $C0, $0A, $40, $09, $C0, $07, $00, $06, $80, $04, $00, $03, $80, $01
        .byte $00, $00, $80, $FE, $00, $FD, $80, $FB, $00, $FA, $40, $F8, $C0, $F6, $40, $F5
        .byte $00, $F4, $80, $F2, $00, $F1, $C0, $EF, $40, $EE, $00, $ED, $C0, $EB, $C0, $EA
        .byte $80, $E9, $80, $E8, $80, $E7, $80, $E6, $80, $E5, $C0, $E4, $00, $E4, $40, $E3
        .byte $80, $E2, $00, $E2, $80, $E1, $00, $E1, $C0, $E0, $80, $E0, $40, $E0, $40, $E0
        .byte $00, $E0, $40, $E0, $40, $E0, $80, $E0, $C0, $E0, $00, $E1, $80, $E1, $00, $E2
        .byte $80, $E2, $40, $E3, $00, $E4, $C0, $E4, $80, $E5, $80, $E6, $80, $E7, $80, $E8
        .byte $80, $E9, $C0, $EA, $C0, $EB, $00, $ED, $40, $EE, $C0, $EF, $00, $F1, $80, $F2
        .byte $00, $F4, $40, $F5, $C0, $F6, $40, $F8, $00, $FA, $80, $FB, $00, $FD, $80, $FE
        .byte $00, $00, $80, $01, $00, $03, $80, $04, $00, $06, $C0, $07, $40, $09, $C0, $0A
        .byte $00, $0C, $80, $0D, $00, $0F, $40, $10, $C0, $11, $00, $13, $40, $14, $40, $15
        .byte $80, $16, $80, $17, $80, $18, $80, $19, $80, $1A, $40, $1B, $00, $1C, $C0, $1C
        .byte $80, $1D, $00, $1E, $80, $1E, $00, $1F, $40, $1F, $80, $1F, $C0, $1F, $C0, $1F
