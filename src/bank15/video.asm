; PPU transfers
; bank 15, $E000-$E4D7

        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        INX
        CPX bomb_row_end
        .byte $D0
        .byte <(Bomb_CopyRow - *) - 1
        LDA PPUSTATUS
        LDA #$27                        ; $27C0
        STA PPUADDR
        LDA #$C0                        ; $27C0
        STA PPUADDR
        LDA #$FF                        ; attribute rows 0-7 of the lower screen: palette 3
        LDY #8-1
@fill:
        STA PPUDATA
        STA PPUDATA
        STA PPUDATA
        STA PPUDATA
        STA PPUDATA
        STA PPUDATA
        STA PPUDATA
        STA PPUDATA
        DEY
        BPL @fill
        LDA #MMC3_PRG_A000
        STA MMC3_BANK_SELECT
        LDA prg_r7_shadow
        STA MMC3_BANK_DATA
        RTS

; Copy a 14 x 14 blast picture for enemy 1.
Video_DrawEnemyBlast:                   ; $E088
        LDA #MMC3_PRG_A000
        STA MMC3_BANK_SELECT
        LDA #BANK_BLAST
        STA MMC3_BANK_DATA
        LDA enemy_var+1                 ; the picture follows the time that has passed
        CMP #$0E                        ; the first 14 frames grow
        BCS @in_range
        LDA #$00
@in_range:
        AND #$0E                        ; 8 pictures, 2 bytes each
        TAX
        LDA Blast_Pictures,X
        STA nmi_ptr
        LDA Blast_Pictures+1,X
        STA nmi_ptr+1
        LDY #$00
        LDX #$00
@row:
        LDA PPUSTATUS
        LDA Flash_RowAddrHi,X
        STA PPUADDR
        LDA Flash_RowAddrLo,X
        STA PPUADDR
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        INX
        CPX #14                         ; fourteen rows
        BNE @row
        LDA #MMC3_PRG_A000
        STA MMC3_BANK_SELECT
        LDA prg_r7_shadow
        STA MMC3_BANK_DATA

; Shared RTS.
Return:                                 ; $E11E
        RTS

; 14 x 14 picture per blast step.
Blast_Pictures:                         ; $E11F
        .addr Map_Solid0, Blast_Picture1, Blast_Picture2, Blast_Picture3
        .addr Blast_Picture4, Blast_Picture3, Blast_Picture2, Blast_Picture1

; Copy the pending status row.
Video_CopyStatusRow:                    ; $E12F
        LDA status_row_pending
        BEQ Return                      ; nothing to send
        LDA #>$2700
        STA PPUADDR
        LDA status_row_dest             ; the stack pointer reads fastest: PLA instead of LDA,Y and INY
        STA PPUADDR
        TSX
        STX saved_sp
        LDX #<(status_row+2)
        TXS
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        DEC status_row_pending
        LDX saved_sp
        TXS
        RTS

; Copy palette to the PPU, using the stack as the source.
Video_CopyPalette:                      ; $E1B9
        LDA #$3F                        ; $3F00: palette
        STA PPUADDR
        LDA #$00
        STA PPUADDR
        TSX
        STX saved_sp
        LDX #<palette
        TXS
        LDY palette
        LDA status_bar_on
        BNE @on                         ; bar shown: palette 3 is its own
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA                     ; palette 3 all backdrop
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        LDX #<(palette+12)
        TXS
        BNE @sprites                    ; always taken
@on:
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
@sprites:
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        LDA #$3F                        ; leave the palette, else its colour would show
        STA PPUADDR
        LDA #$00
        STA PPUADDR
        STA PPUADDR
        STA PPUADDR
        LDX saved_sp
        TXS
        RTS

; Copy ppu_count bytes from $0100.
; The buffer is line_ppuctrl, in the stack page.
Video_CopyBuffer:                       ; $E29A
        LDA ppu_dest+1
        STA PPUADDR
        LDA ppu_dest
        STA PPUADDR
        TSX
        STX saved_sp
        LDX #<(line_ppuctrl-1)
        TXS
        LDX ppu_count
@copy:
        PLA
        STA PPUDATA
        DEX
        BNE @copy
        LDX saved_sp
        TXS
        RTS

; Copy the queued map row (64 tiles) and its attributes.
Video_CopyMapRow:                       ; $E2B7
        TSX
        STX saved_sp
        LDX #<(line_ppuctrl-1)
        TXS
        LDA PPUSTATUS
        LDA ppu_dest+1
        STA PPUADDR
        LDA ppu_dest
        STA PPUADDR
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        LDA attr_dest+1
        STA PPUADDR
        LDA attr_dest
        STA PPUADDR
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        LDX #$00
        STX attr_dest+1                 ; tells Map_BuildAttr that the row is out
        LDX saved_sp
        TXS
        RTS

; no reader found: $E3FC-$E416
; The reverse of Video_CopyBuffer: read ppu_count bytes from the PPU into the buffer. Only a job
; that is never set points here.
Unused_ReadPpuBuffer:                   ; $E3FC
        LDA ppu_dest+1
        STA PPUADDR
        LDA ppu_dest
        STA PPUADDR
        LDA PPUDATA                     ; first read returns old data
        LDX #$00
@copy:
        LDA PPUDATA
        STA line_ppuctrl,X
        INX
        CPX ppu_count
        BNE @copy
        RTS

; Rendering off; copy ppu_count bytes from ptr to ppu_dest.
;   In: ptr, ppu_dest, ppu_count
;   Changes: A, Y. Leaves rendering off
Ppu_CopyBlock:                          ; $E417
        LDA #$00
        STA PPUMASK
        LDA PPUSTATUS
        LDA ppu_dest+1
        STA PPUADDR
        LDA ppu_dest
        STA PPUADDR
        LDY #$00
@copy:
        LDA (ptr),Y
        STA PPUDATA
        INY
        CPY ppu_count
        BNE @copy
        RTS

; Rendering off; copy ptr up to $FF to ppu_dest.
;   In: ptr = text ending in $FF, ppu_dest
;   Changes: A, Y. Leaves rendering off
Ppu_CopyText:                           ; $E436
        LDA #$00
        STA PPUMASK
        LDA PPUSTATUS
        LDA ppu_dest+1
        STA PPUADDR
        LDA ppu_dest
        STA PPUADDR
        LDY #$00
@copy:
        LDA (ptr),Y
        CMP #TEXT_END
        BEQ @exit
        STA PPUDATA
        INY
        BNE @copy
@exit:
        RTS

; Same for the 8x16 font: second row uses tile | 1.
;   In: ptr = text ending in $FF, ppu_dest
;   Changes: A, Y. Leaves rendering off
Ppu_CopyTallText:                       ; $E457
        LDA #$00
        STA PPUMASK
        LDA PPUSTATUS
        LDA ppu_dest+1
        STA PPUADDR
        LDA ppu_dest
        STA PPUADDR
        LDY #$00
@copy1:
        LDA (ptr),Y
        CMP #TEXT_END
        BEQ @second_row
        STA PPUDATA
        INY
        BNE @copy1
@second_row:
        LDA ppu_dest
        CLC
        ADC #$20                        ; next tile row
        PHA
        LDA ppu_dest+1
        ADC #$00
        STA PPUADDR
        PLA
        STA PPUADDR
        LDY #$00
@copy2:
        LDA (ptr),Y
        CMP #TEXT_END
        BEQ @exit
        CMP #$00                        ; blank stays blank
        BEQ @store
        ORA #$01
@store:
        STA PPUDATA
        INY
        BNE @copy2
@exit:
        RTS

; Write A ppu_count times at ppu_dest.
;   In: A = tile, ppu_dest, ppu_count
;   Changes: X
Ppu_Fill:                               ; $E49D
        LDX PPUSTATUS
        LDX ppu_dest+1
        STX PPUADDR
        LDX ppu_dest
        STX PPUADDR
        LDX #$00
@copy:
        STA PPUDATA
        INX
        CPX ppu_count
        BNE @copy
        RTS

; Clear $2000-$27FF.
Ppu_ClearNametables:                    ; $E4B5
        LDX PPUSTATUS
        LDA #>$2000
        JSR Ppu_ClearNametable
        LDA #>$2400

; One name table with its attributes: A = high byte of its address.
Ppu_ClearNametable:                     ; $E4BF
        STA PPUADDR
        LDA #$00
        STA PPUADDR
        TAX
@copy:
        STA PPUDATA
        STA PPUDATA
        STA PPUDATA
        STA PPUDATA
        DEX
        BNE @copy
        RTS
