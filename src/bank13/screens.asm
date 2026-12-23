; Full-screen pictures
; bank 13, $8676-$9FFF

; Load screen A into nametable $2000.
;   In: A = screen 0-8
;   Changes: A, X, Y
Screen_LoadLeft:                        ; $8676
        JSR Screen_LoadHeader
        LDA #<(NAMETABLE0)
        STA ppu_dest
        LDA #>(NAMETABLE0)
        STA ppu_dest+1
        JSR Screen_Draw
        RTS

; Load screen A into nametable $2800.
;   In: A = screen 0-8
;   Changes: A, X, Y
Screen_LoadRight:                       ; $8685
        JSR Screen_LoadHeader
        LDA #$00
        STA ppu_dest
        LDA #$28                        ; $2800
        STA ppu_dest+1
        JSR Screen_Draw
        RTS

; Read screen A's descriptor: map pointers, CHR banks, palette.
Screen_LoadHeader:                      ; $8694
        ASL A
        TAY
        LDA Screen_Table,Y
        STA ptr
        LDA Screen_Table+1,Y
        STA ptr+1
        LDY #$00
        STY scroll_x
        STY scroll_y
        STY irq_enable
        LDA (ptr),Y
        STA map_bank                    ; map bank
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
        STA src2
        INY
        LDA (ptr),Y
        STA src2+1
        INY
        LDA (ptr),Y
        STA mmc3_chr_shadow
        INY
        LDA (ptr),Y
        STA mmc3_chr_shadow+1
        INY
        LDA (ptr),Y
        STA mmc3_chr_shadow+2
        INY
        LDA (ptr),Y
        STA mmc3_chr_shadow+3
        LDX #MMC3_PRG_A000
        LDA a:map_bank
        JSR Bank_Set
        LDY #$17                        ; 24 times
@loop:
        LDA (src2),Y
        STA palette_target+1,Y
        STA palette+1,Y
        DEY
        BPL @loop
        LDA #$0F                        ; black
        STA palette_target
        LDA #$06                        ; rendering off, left column shown
        STA ppumask_shadow
        LDA #$88                        ; NMI on, sprites from $1000
        STA ppuctrl_shadow
        JSR Oam_ClearEntry
        RTS

; descriptor per screen.
Screen_Table:                           ; $870E
        .addr Screen_0_Header, Screen_1_Header, Screen_2_Header, Screen_3_Header ; $00
        .addr Screen_4_Header, Screen_5_Header, Screen_6_Header, Screen_7_Header ; $04
        .addr Screen_8_Header           ; $08

; Screen $00.
Screen_0_Header:                        ; $8720
        screen_header 5, Screen_0_Map, Screen_0_BlockTiles, Screen_0_BlockAttrs, Screen_0_Palette, $3C, $3E, $00, $00

; Screen $01.
Screen_1_Header:                        ; $872D
        screen_header 5, Screen_1_Map, Screen_1_BlockTiles, Screen_1_BlockAttrs, Screen_1_Palette, $50, $52, $00, $00

; Screen $02.
Screen_2_Header:                        ; $873A
        screen_header 5, Screen_2_Map, Screen_1_BlockTiles, Screen_1_BlockAttrs, Screen_1_Palette, $50, $52, $00, $00

; Screen $03.
Screen_3_Header:                        ; $8747
        screen_header 5, Screen_3_Map, Screen_1_BlockTiles, Screen_1_BlockAttrs, Screen_1_Palette, $50, $52, $00, $00

; Screen $04.
Screen_4_Header:                        ; $8754
        screen_header 5, Screen_4_Map, Screen_4_BlockTiles, Screen_4_BlockAttrs, Screen_4_Palette, $24, $20, $03, $25

; Screen $05.
Screen_5_Header:                        ; $8761
        screen_header 5, Map_Solid0, Map_Solid0, Map_Solid0, Screen_5_Palette, $6A, $6A, $01, $05

; Screen $06.
Screen_6_Header:                        ; $876E
        screen_header 5, Map_Solid0, Map_Solid0, Map_Solid0, Screen_1_Palette, $00, $02, $00, $00

; Screen $07.
Screen_7_Header:                        ; $877B
        screen_header 5, Screen_7_Map, Screen_7_BlockTiles, Screen_7_BlockAttrs, Screen_0_Palette, $3C, $3E, $00, $00

; Screen $08.
Screen_8_Header:                        ; $8788
        screen_header 5, Screen_0_Map, Screen_0_BlockTiles, Screen_0_BlockAttrs, Screen_8_Palette, $3C, $3E, $00, $00

; Expand 15 rows of 16 blocks, then the attributes, to ppu_dest.
Screen_Draw:                            ; $8795
        LDA #$00                        ; increment 1, NMI off
        STA PPUCTRL
        LDX #MMC3_PRG_A000
        LDA a:map_bank
        JSR Bank_Set
        LDA PPUSTATUS
        LDA ppu_dest+1
        STA PPUADDR
        LDA ppu_dest
        STA PPUADDR
        LDA #$00
        STA block_row
@copy1:
        LDA #$00
        STA block_column
@loop1:
        LDA block_row                   ; block at row, column
        ASL A
        ASL A
        ASL A
        ASL A
        ORA block_column
        TAY
        LDA (map_blocks),Y
        JSR Screen_GetBlock
        LDA block_column
        ASL A
        TAX
        LDY #$00
        LDA (ptr),Y
        STA line_ppuctrl,X
        INY
        LDA (ptr),Y
        STA line_ppuctrl+1,X
        INY
        LDA (ptr),Y
        STA line_scroll_x,X
        INY
        LDA (ptr),Y
        STA line_scroll_x+1,X
        INC block_column
        LDA block_column
        CMP #$10                        ; a screen is 16 x 15 blocks
        BNE @loop1
        LDX #$00                        ; two rows of tiles
@copy2:
        LDA line_ppuctrl,X
        STA PPUDATA
        INX
        CPX #$40                        ; 64 tiles
        BNE @copy2
        INC block_row
        LDA block_row
        CMP #$0F                        ; a screen is 16 x 15 blocks
        BNE @copy1
        LDA #$00
        STA block_row
@copy3:
        LDA #$00
        STA block_column
@loop2:
        LDX block_column
        LDA block_row
        ASL A
        ASL A
        ASL A
        ASL A
        ASL A
        ORA block_column
        TAY
        LDA (map_blocks),Y
        STA line_ppuctrl,X
        INC block_column
        LDA block_column
        CMP #$20                        ; two block rows
        BNE @loop2
        LDX #$00
@copy4:
        LDY line_ppuctrl+17,X           ; pack four palettes per byte
        LDA (map_block_attrs),Y
        ASL A
        ASL A
        LDY line_ppuctrl+16,X
        ORA (map_block_attrs),Y
        ASL A
        ASL A
        LDY line_ppuctrl+1,X
        ORA (map_block_attrs),Y
        ASL A
        ASL A
        LDY line_ppuctrl,X
        ORA (map_block_attrs),Y
        STA PPUDATA
        INX
        INX
        CPX #$10                        ; eight attribute bytes
        BNE @copy4
        INC block_row
        LDA block_row
        CMP #$08                        ; eight attribute rows
        BNE @copy3
        RTS

; ptr = address of block A's four tiles.
Screen_GetBlock:                        ; $884E
        PHA
        LDA #$00
        STA ptr+1
        PLA
        ASL A
        ROL ptr+1
        ASL A
        ROL ptr+1
        CLC
        ADC map_block_tiles
        STA ptr
        LDA ptr+1
        ADC map_block_tiles+1
        STA ptr+1
        RTS

; no reader found: $8866-$8889
; Texts of an earlier results screen in the 8x8 font.
Unused_ResultTexts:                     ; $8866
        ; "SCORE"
        .byte $13, $03, $0F, $12, $05, TEXT_END
        ; "HI-SC"
        .byte $08, $09, $2A, $13, $03, TEXT_END
        ; "GAME OVER"
        .byte $07, $01, $0D, $05, $00, $0F, $16, $05, $12, TEXT_END
        ; "TIME"
        .byte $14, $09, $0D, $05, TEXT_END
        ; "TOP"
        .byte $14, $0F, $10, TEXT_END
        ; "LEFT"
        .byte $0C, $05, $06, $14, TEXT_END

Text_ChangeLimit:                       ; $888A
        ; "CHANGE LIMIT"
        .byte $03, $08, $01, $0E, $07, $05, $00, $0C, $09, $0D, $09, $14
        .byte $FF

; no reader found: $8897-$89D5
; An older version of the end of this bank: the end of Screen_Draw, Screen_GetBlock and the texts.
        .incbin "bank13/Unused_8897.bin"

; no reader found: $89D6-$8B7A
; Table of 210 pointers to the sprite layouts below, for a bank at $A000. See docs/LEFTOVERS.md.
        .incbin "bank13/Unused_89D6.bin"

; no reader found: $8B7B-$9FFF
; 310 sprite layouts in a format Recca has no reader for, then zeros from $9F29.
        .incbin "bank13/Unused_8B7B.bin"
