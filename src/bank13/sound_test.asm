; Sound test
; bank 13, $8467-$8675

; Sound test; Start leaves.
SoundTest_Run:                          ; $8467
        LDA #$04                        ; Screen_4_Header
        JSR Screen_LoadLeft
        LDA #PPUCTRL_PLAYFIELD
        STA ppuctrl_shadow
        LDA #$1A                        ; backdrop
        STA palette_target
        LDA #<(NAMETABLE0 + 4*ROW_TILES + 11)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 4*ROW_TILES + 11)
        STA ppu_dest+1
        LDA #<Text_SoundTest
        STA ptr
        LDA #>Text_SoundTest
        STA ptr+1
        JSR Ppu_CopyTallText
        LDA #<(NAMETABLE0 + 8*ROW_TILES + 5)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 8*ROW_TILES + 5)
        STA ppu_dest+1
        LDA #<SoundTest_Text1
        STA ptr
        LDA #>SoundTest_Text1
        STA ptr+1
        JSR Ppu_CopyTallText
        LDA #<(NAMETABLE0 + 12*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 12*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<SoundTest_Text2
        STA ptr
        LDA #>SoundTest_Text2
        STA ptr+1
        JSR Ppu_CopyTallText
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<SoundTest_Text3
        STA ptr
        LDA #>SoundTest_Text3
        STA ptr+1
        JSR Ppu_CopyTallText
        LDA #<(NAMETABLE0 + 20*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 20*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<SoundTest_Text4
        STA ptr
        LDA #>SoundTest_Text4
        STA ptr+1
        JSR Ppu_CopyTallText
        LDA #<(NAMETABLE0 + 26*ROW_TILES + 12)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 26*ROW_TILES + 12)
        STA ppu_dest+1
        LDA #<SoundTest_Text5
        STA ptr
        LDA #>SoundTest_Text5
        STA ptr+1
        JSR Ppu_CopyTallText
        LDA #$00
        STA cursor_line
        STA cursor_entry
        STA cursor_entry+1
        JSR SoundTest_DrawCursor
        JSR FadeInEntry
        LDA random                      ; random song
        AND #$0F                        ; 16 entries
        TAY
        LDA SoundTest_RandomSongs,Y
        STA snd_request_music
@next_frame:
        JSR WaitFrame                   ; sound test loop
        JSR SoundTest_ReadPad
        JSR SoundTest_DrawCursor
        LDA pad_pressed
        AND #PAD_START
        BEQ @next_frame
        JSR FadeOutEntry
        RTS

; Up/down pick a list, left/right an entry, A plays it.
SoundTest_ReadPad:                      ; $8513
        LDX cursor_line
        LDA pad_pressed
        STA pad_bits
        LSR pad_bits                    ; carry: PAD_RIGHT
        BCC @not_right
        INC cursor_entry,X
        LDA cursor_entry,X
        CMP SoundTest_ListLengths,X
        BNE @not_right                  ; past the end: wrap
        LDA #$00
        STA cursor_entry,X
@not_right:
        LSR pad_bits                    ; carry: PAD_LEFT
        BCC @not_left
        DEC cursor_entry,X
        BPL @not_left
        LDA SoundTest_ListLengths,X
        SEC
        SBC #$01
        STA cursor_entry,X
@not_left:
        LDA pad_bits
        AND #$03                        ; PAD_DOWN or PAD_UP: there are only two lines
        BEQ @same_line
        LDA cursor_line
        EOR #$01
        STA cursor_line
@same_line:
        LDA pad_pressed                 ; A plays the entry
        BPL @not_a                      ; bit 7 = PAD_A
        LDA SoundTest_ListsLo,X
        STA ptr
        LDA SoundTest_ListsHi,X
        STA ptr+1
        LDY cursor_entry,X
        LDA (ptr),Y
        STA snd_request_music,X         ; X = 0: snd_request_music, 1: snd_request_sfx
@not_a:
        LDA pad_held                    ; hold A, B and Start
        AND #PAD_A|PAD_B|PAD_START
        CMP #PAD_A|PAD_B|PAD_START
        BNE @exit
        LDA pad_pressed                 ; and press Select: next start stage
        AND #PAD_SELECT
        BEQ @exit
        LDX start_stage
        LDA SoundTest_NextStage,X
        STA start_stage
@exit:
        RTS

SoundTest_RandomSongs:                  ; $8572
        .repeat 5
        .byte MUSIC_LOVIN_YOU, MUSIC_DREAMIN_YOU, MUSIC_THROBBIN_YOU
        .endrepeat
        .byte MUSIC_LOVIN_YOU

SoundTest_ListLengths:                  ; $8582
        .byte $13, $17

SoundTest_ListsLo:                      ; $8584
        .lobytes SoundTest_Songs, SoundTest_Effects

SoundTest_ListsHi:                      ; $8586
        .hibytes SoundTest_Songs, SoundTest_Effects

SoundTest_Songs:                        ; $8588
        .byte $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0A, $0B, $0C, $0D, $0E, $0F
        .byte $10, $11, $28

SoundTest_Effects:                      ; $859B
        .byte $00, $12, $13, $14, $15, $16, $17, $18, $19, $1A, $1B, $1C, $1D, $1E, $1F, $20
        .byte $21, $22, $23, $24, $25, $26, $27

; start_stage cycle (hidden stage select: hold A+B+Start, press Select).
SoundTest_NextStage:                    ; $85B2
        .byte $01, $02, $03, $04, $05, $06, $07, $08, $09, $0A, $0B, $00

; Cursor, both entry numbers and, once it has been changed, the start stage.
SoundTest_DrawCursor:                   ; $85BE
        LDX cursor_line
        LDA SoundTest_CursorY,X
        STA sprite_y
        LDA #$70                        ; left of the numbers
        STA sprite_x
        LDA #$4D                        ; two halves of the arrow
        LDX #$03                        ; sprite palette 3
        JSR Oam_AddSpriteEntry
        LDA #$5D                        ; right half
        JSR Oam_AddSpriteEntry
        LDA #$80                        ; line of the text
        STA sprite_y
        LDA #$D8                        ; right end of the line
        STA sprite_x
        LDA cursor_entry
        JSR Text_DrawNumber
        LDA #$A0                        ; line of the text
        STA sprite_y
        LDA #$D8                        ; right end of the line
        STA sprite_x
        LDA cursor_entry+1
        JSR Text_DrawNumber
        LDA #$C0                        ; line of the text
        STA sprite_y
        LDA #$D8                        ; right end of the line
        STA sprite_x
        LDA start_stage
        BEQ @done                       ; 0 = Stage 1: do not show it
        CLC
        ADC #$01
        JSR Text_DrawNumber
@done:
        JMP Oam_HideRestEntry

SoundTest_CursorY:                      ; $8605
        .byte $80, $A0

; A as two decimal digits, as sprites.
Text_DrawNumber:                        ; $8607
        LDY #$00
@loop:
        CMP #10                         ; count the tens
        BCC @done
        SBC #10                         ; count the tens
        INY
        JMP @loop
@done:
        PHA
        TYA
        JSR Text_DrawDigit
        PLA

; One digit, as a sprite.
; The digits are tiles 1, 3, 5... of the sprite font.
Text_DrawDigit:                         ; $8619
        SEC
        ROL A
        JMP Oam_AddSpriteEntry

Text_SoundTest:                         ; $861E
        .byte $02, $12, $22, $32, $04, $14, $24, $34, $46, $56, $FF

SoundTest_Text1:                        ; $8629
        .byte $4C, $5C, $00, $40, $50, $06, $16, $26, $36, $6A, $7A, $26, $36, $08, $18, $28
        .byte $38, $0A, $1A, $00, $4C, $5C, $FF

SoundTest_Text2:                        ; $8640
        .byte $40, $50, $60, $70, $42, $52, $62, $72, $44, $54, $64, $74, $46, $56, $2A, $3A
        .byte $FF

SoundTest_Text3:                        ; $8651
        .byte $66, $76, $42, $52, $48, $58, $68, $78, $FF

SoundTest_Text4:                        ; $865A
        .byte $4A, $5A, $60, $70, $6A, $7A, $66, $76, $42, $52, $FF

SoundTest_Text5:                        ; $8665
        .byte $0E, $1E, $2E, $3E, $6C, $7C, $24, $34, $6A, $7A, $4E, $5E, $6E, $7E, $42, $52
        .byte $FF
