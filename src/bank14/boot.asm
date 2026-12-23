; Power-on setup
; bank 14, $D269-$D340

; Hardware setup, then Main.
Boot:                                   ; $D269
        SEI                             ; no interrupts while the hardware is set up
        LDX #$00
        STX MMC3_IRQ_DISABLE
        CLD
        STX MMC3_BANK_SELECT
        STX MMC3_MIRRORING
        STX PPUCTRL
        STX PPUMASK
        DEX
        TXS
        LDA PPUSTATUS
        LDX #$04                        ; four vertical blanks for the PPU to warm up
@wait_vblank1:
        BIT PPUSTATUS
        BPL @wait_vblank1
@wait_vblank2:
        BIT PPUSTATUS
        BMI @wait_vblank2
        DEX
        BNE @wait_vblank1
        LDX #MMC3_PRG_8000              ; banks 4 and 5 for a start
        LDY #BANK_BLAST
        STX MMC3_BANK_SELECT
        STY MMC3_BANK_DATA
        INX
        INY
        STX MMC3_BANK_SELECT
        STY MMC3_BANK_DATA
        LDX #$00
        STX PPUSCROLL
        STX PPUSCROLL
        STX MMC3_IRQ_DISABLE
        STX APU_4010                    ; DMC off
        STX MMC3_MIRRORING
        INX
        LDA #$0F                        ; pulse, triangle and noise on
        STA APU_4015
        LDA #$40                        ; no APU frame IRQ
        STA APU_4017
        STX MMC3_PRG_RAM_PROTECT        ; PRG RAM on, writable
        LDA PPUSTATUS
        LDA #$10                        ; toggle PPU address line A12, which clocks the MMC3 counter
        TAX                             ; 16 times
@clock_mapper:
        STA PPUADDR
        STA PPUADDR
        EOR #$10                        ; A12 up or down
        DEX
        BNE @clock_mapper
        JSR Boot_ClearRam
        LDA #PPUCTRL_PLAYFIELD&$DF
        STA ppuctrl_shadow
        LDA #$0E                        ; background on, sprites off
        STA ppumask_shadow
        LDA #COLOR_BLACK
        LDY #24                         ; 25 times
@palette_loop:
        STA palette,Y
        DEY
        BPL @palette_loop
        JSR Video_CopyPalette
        CLI                             ; music starts from here on
        LDX #BANK_SOUND
        JSR Bank_SetPair
        JSR Sound_Init
        JMP Main

; Clear work RAM; set best scores on a cold boot.
Boot_ClearRam:                          ; $D2F6
        LDA #$00
        TAX
@clear:
        STA snd_request_music,X
        STA snd_note_flags,X
        INX
        CPX #$F0                        ; leaves the last 16 bytes of the page alone: best scores
        BNE @clear
        LDA #WARM_BOOT_MARK
        CMP warm_boot
        BEQ Boot_Return                 ; soft reset: keep the scores
        STA var_01CD
        LDX #7                          ; 7 times
@copy:
        LDA Boot_DefaultScore-1,X
        STA best_score_attack-1,X
        STA best_normal-1,X
        LDA Boot_DefaultTime-1,X
        STA best_time_attack-1,X
        DEX
        BNE @copy
        STX game_mode
        STX best_zanki
        STX demo_state
        STX start_stage
        LDA #4                          ; ten thousands
        STA limit_digit
        LDA #DIGIT_0+1
        STA limit_value

Boot_Return:                            ; $D333
        RTS

Boot_DefaultTime:                       ; $D334
        .byte $20, $25, $20, $20, $20, $20

Boot_DefaultScore:                      ; $D33A
        .byte $20, $21, $23, $29, $27, $20, $20
