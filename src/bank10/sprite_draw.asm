; Metasprite renderer
; bank 10, $9B6E-$9C59

; Draw one picture of an object.
;   In: ptr = frame list, Y = 2 x frame, draw_x, draw_y, A = object flags
;   Changes: A, Y; X is kept
; Data: a size byte (bits 6-3 columns - 1, bits 2-0 rows - 1), then one byte per 8x16 cell,
; left to right and top to bottom: 0 = nothing, bits 5-0 tile, bits 7-6 flips.
Sprite_Draw:                            ; $9B6E
        STX save_x                      ; X is needed again by the caller
        AND #$0F                        ; CHR slot and palette
        TAX                             ; CHR bank and palette from the flags
        LDA Sprite_ChrBits,X
        STA chr_bits
        LDA Sprite_Palette,X
        STA palette_bits
        LDA (ptr),Y
        STA sprite_ptr
        INY
        LDA (ptr),Y
        STA sprite_ptr+1
        LDY #$00
        LDA (sprite_ptr),Y              ; size byte
        BPL @visible                    ; bit 7: empty picture
        LDX save_x
        RTS
@visible:
        LSR A                           ; columns - 1
        LSR A
        LSR A
        STA columns
        TAX
        LDA Sprite_StartOffsetX,X       ; centre it: left edge = x - 4 * columns
        CLC
        ADC draw_x
        STA left_x
        LDA #$FF                        ; the offset is negative: sign byte
        ADC #$00
        STA left_x+1
        LDA (sprite_ptr),Y
        AND #$07                        ; bits 2-0: rows
        STA rows_left
        TAX
        LDA Sprite_StartOffsetY,X       ; top edge = y - 8 * rows
        CLC
        ADC draw_y
        STA row_y
        LDA #$FF                        ; the offset is negative: sign byte
        ADC #$00
        STA row_y+1
        INY                             ; first cell
@row_loop:
        LDA row_y+1                     ; row off screen?
        BNE @skip_row
        LDA row_y
        CMP #$D0                        ; below the play field?
        BCS @skip_row
        LDA columns
        STA cells_left
        LDA left_x
        STA cell_x
        LDA left_x+1
        STA cell_x+1
@cell_loop:
        LDA cell_x+1                    ; cell off screen?
        BNE @next_cell
        LDA oam_cursor
        CMP oam_limit                   ; no sprites left?
        BEQ @out_of_sprites
        ASL A                           ; 4 bytes per sprite
        ASL A
        TAX
        LDA #$EF                        ; off the screen
        STA oam,X
        LDA (sprite_ptr),Y              ; hidden until the rest is written
        BEQ @next_cell                  ; empty cell
        AND #$3F                        ; bits 5-0: tile
        ORA chr_bits
        STA oam+1,X
        LDA (sprite_ptr),Y
        AND #$C0                        ; bits 7-6: flips
        ORA palette_bits
        STA oam+2,X
        LDA cell_x
        STA oam+3,X
        LDA row_y
        STA oam,X
        INC oam_cursor
@next_cell:
        INY                             ; next column
        LDA cell_x
        CLC
        ADC #$08                        ; next column
        STA cell_x
        BCC @no_carry1
        INC cell_x+1
@no_carry1:
        DEC cells_left
        BPL @cell_loop
@next_row:
        LDA row_y                       ; next row
        CLC
        ADC #$10                        ; a sprite is 16 lines high
        STA row_y
        BCC @no_carry2
        INC row_y+1
@no_carry2:
        DEC rows_left
        BPL @row_loop
@out_of_sprites:
        LDX save_x
        RTS
@skip_row:
        TYA                             ; skip the cells of a hidden row
        SEC                             ; carry adds one: the cells of the row
        ADC columns
        TAY
        BNE @next_row

; start X for each width.
Sprite_StartOffsetX:                    ; $9C2A
        .byte $FC, $F8, $F4, $F0, $EC, $E8, $E4, $E0

; start Y for each height.
Sprite_StartOffsetY:                    ; $9C32
        .byte $F8, $F0, $E8, $E0, $D8, $D0, $C8, $C0

; tile-number bits for the object's CHR bank.
Sprite_ChrBits:                         ; $9C3A
        .byte $00, $00, $00, $00, $40, $40, $40, $40, $80, $80, $80, $80, $C0, $C0, $C0, $C0

; attribute bits for the object's palette.
Sprite_Palette:                         ; $9C4A
        .byte $00, $01, $02, $03, $00, $01, $02, $03, $00, $01, $02, $03, $00, $01, $02, $03
