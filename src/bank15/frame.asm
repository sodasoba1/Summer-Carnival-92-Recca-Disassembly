; Frame wait, controller and bank switching
; bank 15, $E4D8-$E602

; Wait X frames.
;   In: X = frames (1-255)
;   Changes: A, X, Y
WaitFrames:                             ; $E4D8
        TXA
        PHA
        JSR WaitFrame
        PLA
        TAX
        DEX
        BNE WaitFrames
        RTS

; Map position A:Y modulo 240 (A = high, Y = low).
;   In: A:Y = map position
;   Out: A = position modulo 240
;   Changes: ptr
; Adds the upper and the lower digit of the row number, since 256 = 16 more than 240.
MapPos_ToScrollY:                       ; $E4E3
        STA low_digit
        AND #$0F                        ; position mod 16
        STA sum
        LDA low_digit
        LSR A
        LSR A
        LSR A
        LSR A
        CLC
        ADC sum
        STA sum
        TYA
        AND #$0F                        ; line within the row
        STA low_digit
        TYA
        LSR A
        LSR A
        LSR A
        LSR A
        CLC
        ADC sum
@loop:
        CMP #15                         ; mod 15: the picture is 15 blocks high
        BCC @done
        SBC #$0F                        ; mod 15: the picture is 15 blocks high
        BPL @loop
@done:
        ASL A
        ASL A
        ASL A
        ASL A
        ORA low_digit
        RTS

; Wait for NMI, set up sprite allocation, read the pad.
;   Out: pad_pressed, pad_held, game_pad_*; oam_cursor and oam_limit for this frame
;   Changes: A, X, Y
WaitFrame:                              ; $E510
        LDA random                      ; stir the random numbers while waiting
        CLC
        ADC #$13                        ; any odd numbers do
        EOR random+1
        STA random
        CLC
        ADC random+1
        ADC #$61                        ; any odd numbers do
        STA random+1
        LDA nmi_done                    ; set by NMI
        BEQ WaitFrame
        LDA #$00
        STA nmi_done
        INC frame_counter
        LDA frame_counter               ; start the sprite list 7 entries further each frame
        ASL A                           ; 7 * frame_counter
        ASL A
        ASL A
        SEC
        SBC frame_counter
        STA oam_cursor
        CLC
        ADC #64                         ; 64 sprites from there on
        STA oam_limit
        JSR Pad_Read
        JMP Input_Update                ; returns through Input_Update

; Read the pad four times; a button counts when three samples agree.
; The four samples land in pad_pressed, pad_held, game_pad_pressed and game_pad_held.
Pad_Read:                               ; $E544
        LDA pad_held
        PHA
        LDX #3                          ; 4 times
@sample_loop:
        JSR Pad_ReadOnce                ; four samples
        STA pad_pressed,X
        DEX
        BPL @sample_loop
        LDX #7                          ; 8 times
@bit_loop:
        LDY #$00                        ; count this button's samples
        LSR pad_pressed
        BCC @not_in1
        INY
@not_in1:
        LSR pad_held
        BCC @not_in2
        INY
@not_in2:
        LSR game_pad_pressed
        BCC @not_in3
        INY
@not_in3:
        LSR game_pad_held
        BCC @not_in4
        INY
@not_in4:
        CPY #$03                        ; pressed in at least three of four
        ROR A
        DEX
        BPL @bit_loop
        STA game_pad_held
        PLA
        EOR #$FF                        ; pressed = held now and not before
        AND game_pad_held
        LDX game_pad_held
        STA pad_pressed
        STX pad_held
        RTS

; Eight times bit 0 or bit 1 (expansion port) into pad_pressed; unrolled.
Pad_ReadOnce:                           ; $E57D
        LDY #$01
        STY APU_4016                    ; strobe
        DEY
        STY APU_4016
        LDA APU_4016
        AND #$03                        ; bit 0: port, bit 1: expansion port
        CMP #$01                        ; carry set if either bit is 1
        ROL pad_pressed
        LDA APU_4016
        AND #$03                        ; bit 0: port, bit 1: expansion port
        CMP #$01
        ROL pad_pressed
        LDA APU_4016
        AND #$03                        ; bit 0: port, bit 1: expansion port
        CMP #$01
        ROL pad_pressed
        LDA APU_4016
        AND #$03                        ; bit 0: port, bit 1: expansion port
        CMP #$01
        ROL pad_pressed
        LDA APU_4016
        AND #$03                        ; bit 0: port, bit 1: expansion port
        CMP #$01
        ROL pad_pressed
        LDA APU_4016
        AND #$03                        ; bit 0: port, bit 1: expansion port
        CMP #$01
        ROL pad_pressed
        LDA APU_4016
        AND #$03                        ; bit 0: port, bit 1: expansion port
        CMP #$01
        ROL pad_pressed
        LDA APU_4016
        AND #$03                        ; bit 0: port, bit 1: expansion port
        CMP #$01
        ROL pad_pressed
        LDA pad_pressed
        RTS

; Map PRG banks X and X+1 at $8000/$A000.
;   In: X = first bank
;   Changes: A, X, Y
Bank_SetPair:                           ; $E5D1
        STX prg_r6_shadow
        INX
        STX prg_r7_shadow
        LDY #$00
@retry:
        STY irq_activity
        LDX #MMC3_PRG_8000
        STX MMC3_BANK_SELECT            ; the select register
        LDA prg_r6_shadow
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA prg_r7_shadow
        STA MMC3_BANK_DATA
        CPY irq_activity                ; did NMI or IRQ run in between?
        BNE @retry
        RTS

; MMC3 register X = A.
;   In: X = MMC3 register, A = bank
;   Changes: Y
Bank_Set:                               ; $E5F2
        STA mmc3_chr_shadow,X
        LDY #$00
@retry:
        STY irq_activity
        STX MMC3_BANK_SELECT
        STA MMC3_BANK_DATA
        CPY irq_activity
        BNE @retry
        RTS
