; MiniBoss8Beams
; bank 11, $BA48-$BBDA

; Type $67: boss: row of white cannons; green beams drawn as background, which hit only at the ship's centre.
; Works directly on the name table, one tile row per frame, so it has to wait for the row before.
MiniBoss8Beams_Update:                  ; $BA48
        LDA attr_dest+1                 ; spin until NMI has sent the previous row
        BNE MiniBoss8Beams_Update
        LDY enemy_anim
        LDA MiniBoss8Beams_States,Y
        STA ptr
        LDA MiniBoss8Beams_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
MiniBoss8Beams_States:                  ; $BA5C
        .lobytes MiniBoss8Beams_PickColumn, MiniBoss8Beams_Move, MiniBoss8Beams_ChargeUp
        .lobytes MiniBoss8Beams_FireBeams

MiniBoss8Beams_StatesHi:                ; $BA60
        .hibytes MiniBoss8Beams_PickColumn, MiniBoss8Beams_Move, MiniBoss8Beams_ChargeUp
        .hibytes MiniBoss8Beams_FireBeams

MiniBoss8Beams_PickColumn:              ; $BA64
        LDA random
        EOR random+1
        AND #$E0                        ; one of 8 columns
        ORA #$10                        ; middle of the 32-pixel column
        STA enemy_var
        CMP enemy_x
        BEQ @next_state
        BCC @go_left
        LDA #$04                        ; 4 pixels per frame toward it
        BNE @store
@go_left:
        LDA #$FC                        ; left at speed 4
@store:
        STA enemy_vx
@next_state:
        INC enemy_anim
        RTS

MiniBoss8Beams_Move:                    ; $BA85
        LDA enemy_var
        CMP enemy_x
        BNE @scroll
        LDA #$00
        STA enemy_vx
        STA enemy_var
        INC enemy_anim
@scroll:
        JMP Boss_ScrollBgX

; Three pictures of 4 frames each, all in the row right below the cannons.
MiniBoss8Beams_ChargeUp:                ; $BA9B
        LDA enemy_var
        SEC
        SBC #$0C                        ; every 12 frames
        BNE @draw
        STA enemy_var
        INC enemy_anim
        RTS
@draw:
        LDA #$00
        STA ppu_dest
        LDA #$21                        ; name table row 8: $2100
        STA ppu_dest+1
        LDA enemy_var
        LSR A
        LSR A
        TAY
        LDA MiniBoss8Beams_FrontTiles,Y
        STA ptr
        CLC                             ; the lower tile row starts 4 bytes on
        ADC #$04                        ; four tiles per row
        STA src2
        LDA MiniBoss8Beams_FrontTilesHi,Y
        STA ptr+1
        ADC #$00
        STA src2+1
        JMP MiniBoss8Beams_DrawRow

MiniBoss8Beams_FrontTiles:              ; $BACE
        .lobytes MiniBoss8Beams_Front0, MiniBoss8Beams_Front1, MiniBoss8Beams_Front2

MiniBoss8Beams_FrontTilesHi:            ; $BAD1
        .hibytes MiniBoss8Beams_Front0, MiniBoss8Beams_Front1, MiniBoss8Beams_Front2

MiniBoss8Beams_Front0:                  ; $BAD4
        .byte $00, $90, $A0, $00, $00, $81, $91, $00

MiniBoss8Beams_Front1:                  ; $BADC
        .byte $82, $92, $89, $99, $83, $93, $8A, $9A

MiniBoss8Beams_Front2:                  ; $BAE4
        .byte $84, $94, $8B, $9B, $85, $95, $8C, $9C

; Frames 0-31 draw the beam downward row by row, 32-63 erase it the same way.
MiniBoss8Beams_FireBeams:               ; $BAEC
        LDA enemy_var
        CMP #$40                        ; 64 frames
        BNE @draw_row
        LDA #$00
        STA enemy_anim
        INC enemy_state                 ; next pattern of beams
        RTS
@below_screen:
        INC enemy_var
        RTS
@draw_row:
        AND #$1F                        ; 32 pointers
        ASL A
        TAY
        LDA MiniBoss8Beams_RowAddrs,Y
        STA ppu_dest
        LDA MiniBoss8Beams_RowAddrs+1,Y
        BEQ @below_screen               ; 0 = no such row
        STA ppu_dest+1
        LDA enemy_var
        LSR A                           ; 0 = beam, 1 = its end
        LSR A
        LSR A
        LSR A
        LSR A
        TAY
        LDA MiniBoss8Beams_BeamTiles,Y
        STA ptr
        CLC
        ADC #$04                        ; four tiles per row
        STA src2
        LDA MiniBoss8Beams_BeamTilesHi,Y
        STA ptr+1
        ADC #$00
        STA src2+1

; Builds two tile rows from (ptr) and (src2) for each cannon that fires, and queues them.
MiniBoss8Beams_DrawRow:                 ; $BB2C
        INC enemy_var
        LDY #$3F                        ; clear both rows
        LDA #$00
@clear:
        STA line_ppuctrl,Y
        DEY
        BPL @clear
        LDA enemy_state                 ; eight patterns in turn, one bit per cannon
        AND #$07                        ; eight patterns
        TAY
        LDA MiniBoss8Beams_Patterns,Y
        STA beam_mask
        TXA
        PHA
        LDA #$04                        ; five cannons, 6 tiles apart
        STA count
        LDX #$02                        ; column of the first cannon
@next_cannon:
        LDA beam_mask
        AND #$01
        STA beam_on
        LSR beam_mask
        LDY #$00
@next_tile:
        LDA beam_on
        BEQ @gap
        LDA (ptr),Y
        STA line_ppuctrl,X
        LDA (src2),Y
        STA line_scroll_x,X
@gap:
        INX
        INY
        CPY #$04                        ; four tiles wide
        BNE @next_tile
        INX
        INX
        DEC count
        BPL @next_cannon
        PLA
        TAX
        LDA #$F8                        ; attributes go to the last, unused table entries
        STA attr_dest
        LDA #$23                        ; $23F8
        STA attr_dest+1
        LDA #JOB_MAP_ROW
        STA vblank_job
        RTS

MiniBoss8Beams_RowAddrs:                ; $BB7F
        .byte $00, $21, $20, $21, $40, $21, $60, $21, $80, $21, $A0, $21, $C0, $21, $E0, $21
        .byte $00, $22, $20, $22, $40, $22, $60, $22, $80, $22, $A0, $22, $C0, $22, $E0, $22
        .byte $00, $23, $20, $23, $40, $23, $60, $23, $80, $23, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

MiniBoss8Beams_BeamTiles:               ; $BBBF
        .lobytes MiniBoss8Beams_BeamBody, MiniBoss8Beams_BeamEnd

MiniBoss8Beams_BeamTilesHi:             ; $BBC1
        .hibytes MiniBoss8Beams_BeamBody, MiniBoss8Beams_BeamEnd

MiniBoss8Beams_BeamEnd:                 ; $BBC3
        .byte $00, $00, $00, $00, $86, $96, $8D, $9D

MiniBoss8Beams_BeamBody:                ; $BBCB
        .byte $87, $97, $8E, $9E, $88, $98, $8F, $9F

MiniBoss8Beams_Patterns:                ; $BBD3
        .byte $04, $0E, $15, $07, $1C, $16, $0D, $1F
