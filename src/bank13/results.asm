; Results screens
; bank 13, $80F1-$8466

; Results screen for the current mode; Start leaves.
Results_Show:                           ; $80F1
        LDA #$06                        ; Screen_6_Header
        JSR Screen_LoadLeft
        LDA #<(NAMETABLE0 + 8*ROW_TILES + 10)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 8*ROW_TILES + 10)
        STA ppu_dest+1
        LDA #<Text_ModeResults
        STA a:ptr
        LDA #>Text_ModeResults
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDY a:game_mode
        LDA Results_Table,Y
        STA ptr
        LDA Results_Table+1,Y
        STA ptr+1
        JMP (ptr)

; screen per game_mode.
Results_Table:                          ; $811B
        .addr Results_Normal, Results_ScoreAttack, Results_TimeAttack, Results_ZankiAttack

Results_Normal:                         ; $8123
        LDA #<(NAMETABLE0 + 12*ROW_TILES + 4)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 12*ROW_TILES + 4)
        STA ppu_dest+1
        LDA #<Text_TallNormalGame
        STA a:ptr
        LDA #>Text_TallNormalGame
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<Text_TallScore
        STA ptr
        LDA #>Text_TallScore
        STA ptr+1
        JSR Ppu_CopyTallText
        LDA #<score                     ; the text buffer is the page of the raster tables
        STA ptr
        LDA #>score
        STA ptr+1
        JSR Text_FormatScore
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 22)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 22)
        STA ppu_dest+1
        LDA #<line_ppuctrl
        STA a:ptr
        LDA #>line_ppuctrl
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA #<(NAMETABLE0 + 20*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 20*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<Text_TallHiScore
        STA a:ptr
        LDA #>Text_TallHiScore
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA #<best_normal
        STA ptr
        LDA #>best_normal
        STA ptr+1
        JSR Text_FormatScore
        LDA #<(NAMETABLE0 + 20*ROW_TILES + 22)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 20*ROW_TILES + 22)
        STA ppu_dest+1
        LDA #<line_ppuctrl
        STA a:ptr
        LDA #>line_ppuctrl
        STA a:ptr+1
        JSR Ppu_CopyTallText
        JMP Results_WaitStart

Results_ScoreAttack:                    ; $81A3
        LDA #<(NAMETABLE0 + 12*ROW_TILES + 4)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 12*ROW_TILES + 4)
        STA ppu_dest+1
        LDA #<Text_TallScoreAttack
        STA a:ptr
        LDA #>Text_TallScoreAttack
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<Text_TallScore
        STA a:ptr
        LDA #>Text_TallScore
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA #<score
        STA ptr
        LDA #>score
        STA ptr+1
        JSR Text_FormatScore
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 22)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 22)
        STA ppu_dest+1
        LDA #<line_ppuctrl
        STA a:ptr
        LDA #>line_ppuctrl
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA #<(NAMETABLE0 + 20*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 20*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<Text_TallHiScore
        STA a:ptr
        LDA #>Text_TallHiScore
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA #<best_score_attack
        STA ptr
        LDA #>best_score_attack
        STA ptr+1
        JSR Text_FormatScore
        LDA #<(NAMETABLE0 + 20*ROW_TILES + 22)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 20*ROW_TILES + 22)
        STA ppu_dest+1
        LDA #<line_ppuctrl
        STA a:ptr
        LDA #>line_ppuctrl
        STA a:ptr+1
        JSR Ppu_CopyTallText
        JMP Results_WaitStart

Results_TimeAttack:                     ; $8225
        LDA #<(NAMETABLE0 + 12*ROW_TILES + 4)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 12*ROW_TILES + 4)
        STA ppu_dest+1
        LDA #<Text_TallTimeAttack
        STA a:ptr
        LDA #>Text_TallTimeAttack
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA a:lives                     ; bit 7: the run failed the limit
        BMI @failed
        JSR Results_UpdateBestTime
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<Text_TallTime
        STA a:ptr
        LDA #>Text_TallTime
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA #<clock
        STA ptr
        LDA #>clock
        STA ptr+1
        JSR Text_FormatClock
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 21)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 21)
        STA ppu_dest+1
        LDA #<line_ppuctrl
        STA a:ptr
        LDA #>line_ppuctrl
        STA a:ptr+1
        JSR Ppu_CopyTallText
        JMP @best
@failed:
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<Text_TallGameOver
        STA a:ptr
        LDA #>Text_TallGameOver
        STA a:ptr+1
        JSR Ppu_CopyTallText
@best:
        LDA #<(NAMETABLE0 + 20*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 20*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<Text_TallBest
        STA a:ptr
        LDA #>Text_TallBest
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA #<best_time_attack
        STA ptr
        LDA #>best_time_attack
        STA ptr+1
        JSR Text_FormatClock
        LDA #<(NAMETABLE0 + 20*ROW_TILES + 21)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 20*ROW_TILES + 21)
        STA ppu_dest+1
        LDA #<line_ppuctrl
        STA a:ptr
        LDA #>line_ppuctrl
        STA a:ptr+1
        JSR Ppu_CopyTallText
        JMP Results_WaitStart

Results_ZankiAttack:                    ; $82C7
        LDA #<(NAMETABLE0 + 12*ROW_TILES + 4)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 12*ROW_TILES + 4)
        STA ppu_dest+1
        LDA #<Text_TallZankiAttack
        STA a:ptr
        LDA #>Text_TallZankiAttack
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA lives
        CMP #$FF                        ; no ship left
        BEQ @failed
        CMP best_zanki
        BCC @not_better
        STA best_zanki
@not_better:
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<Text_TallZanki
        STA a:ptr
        LDA #>Text_TallZanki
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA lives
        JSR Text_FormatByte
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 22)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 22)
        STA ppu_dest+1
        LDA #<line_ppuctrl
        STA a:ptr
        LDA #>line_ppuctrl
        STA a:ptr+1
        JSR Ppu_CopyTallText
        JMP @best
@failed:
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<Text_TallGameOver
        STA a:ptr
        LDA #>Text_TallGameOver
        STA a:ptr+1
        JSR Ppu_CopyTallText
@best:
        LDA #<(NAMETABLE0 + 20*ROW_TILES + 16)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 20*ROW_TILES + 16)
        STA ppu_dest+1
        LDA #<Text_TallTop
        STA a:ptr
        LDA #>Text_TallTop
        STA a:ptr+1
        JSR Ppu_CopyTallText
        LDA best_zanki
        JSR Text_FormatByte
        LDA #<(NAMETABLE0 + 20*ROW_TILES + 22)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 20*ROW_TILES + 22)
        STA ppu_dest+1
        LDA #<line_ppuctrl
        STA a:ptr
        LDA #>line_ppuctrl
        STA a:ptr+1
        JSR Ppu_CopyTallText
        JMP Results_WaitStart

; Keep the lower of clock and best_time_attack.
; Digits run from minutes to hundredths.
Results_UpdateBestTime:                 ; $8361
        LDX #$00
@compare:
        LDA clock,X
        CMP best_time_attack,X
        BEQ @next
        BCS @exit
        BCC @better
@next:
        INX
        CPX #6                          ; six digits
        BNE @compare
        RTS
@better:
        LDX #5                          ; 6 times
@copy:
        LDA clock,X
        STA best_time_attack,X
        DEX
        BPL @copy
@exit:
        RTS

; Fade in, wait for Start, fade out.
Results_WaitStart:                      ; $837D
        LDA #MUSIC_NONE
        STA snd_request_music
        JSR FadeInEntry
@next_frame:
        JSR WaitFrame
        LDA pad_pressed
        AND #PAD_START
        BEQ @next_frame
        JMP FadeOutEntry

; Seven digits at ptr to the text buffer.
Text_FormatScore:                       ; $8390
        LDY #$06                        ; highest digit first
        LDX #$00
@loop:
        LDA (ptr),Y
        SEC
        SBC #DIGIT_0
        ASL A                           ; two tiles per digit
        CLC
        ADC #TALL_DIGIT_0
        STA line_ppuctrl,X
        INX
        DEY
        BPL @loop
        STY line_ppuctrl+7              ; Y = $FF ends the text
        RTS

; Six digits at ptr to the text buffer, with separators.
Text_FormatClock:                       ; $83A8
        LDY #$00
        LDX #$00
        JSR Text_PutDigit
        JSR Text_PutDigit
        JSR Text_PutSeparator
        JSR Text_PutDigit
        JSR Text_PutDigit
        JSR Text_PutSeparator
        JSR Text_PutDigit
        JSR Text_PutDigit
        LDA #TEXT_END
        STA line_ppuctrl+8
        RTS

; Digit Y of the clock to column X of the buffer.
Text_PutDigit:                          ; $83CA
        LDA (ptr),Y
        SEC
        SBC #DIGIT_0
        ASL A
        CLC
        ADC #TALL_DIGIT_0
        STA line_ppuctrl,X
        INX
        INY
        RTS

Text_PutSeparator:                      ; $83D9
        LDA #TALL_COLON
        STA line_ppuctrl,X
        INX
        RTS

; A as two decimal digits.
Text_FormatByte:                        ; $83E0
        JSR ToDecimalTiles
        SEC
        SBC #DIGIT_0
        ASL A
        CLC
        ADC #TALL_DIGIT_0
        STA line_ppuctrl+1
        TYA
        SEC
        SBC #DIGIT_0
        ASL A
        CLC
        ADC #TALL_DIGIT_0
        STA line_ppuctrl
        LDA #TEXT_END
        STA line_ppuctrl+2
        RTS

; Drawn as finished tiles, not letters.
Text_ModeResults:                       ; $83FE
        .byte $44, $54, $64, $74, $46, $56, $66, $76, $48, $58, $68, $78, $FF

Text_TallScoreAttack:                   ; $840B
        ; "SCORE ATTACK"
        .byte $F2, $D8, $C0, $F0, $DC, $00, $D4, $F4, $F4, $D4, $D8, $E6
        .byte $FF

Text_TallZankiAttack:                   ; $8418
        ; "ZANKI ATTACK"
        .byte $BE, $D4, $EC, $E6, $E4, $00, $D4, $F4, $F4, $D4, $D8, $E6
        .byte $FF

Text_TallTimeAttack:                    ; $8425
        ; "TIME ATTACK"
        .byte $F4, $E4, $EA, $DC, $00, $D4, $F4, $F4, $D4, $D8, $E6
        .byte $FF

Text_TallScore:                         ; $8431
        ; "SCORE"
        .byte $F2, $D8, $C0, $F0, $DC
        .byte $FF

Text_TallHiScore:                       ; $8437
        ; "HI-SC"
        .byte $E2, $E4, $B6, $F2, $D8
        .byte $FF

Text_TallTime:                          ; $843D
        ; "TIME"
        .byte $F4, $E4, $EA, $DC
        .byte $FF

Text_TallGameOver:                      ; $8442
        ; "GAME OVER"
        .byte $E0, $D4, $EA, $DC, $00, $C0, $F8, $DC, $F0
        .byte $FF

Text_TallBest:                          ; $844C
        ; "BEST"
        .byte $D6, $DC, $F2, $F4
        .byte $FF

Text_TallZanki:                         ; $8451
        ; "ZANKI"
        .byte $BE, $D4, $EC, $E6, $E4
        .byte $FF

Text_TallNormalGame:                    ; $8457
        ; "NORMAL GAME"
        .byte $EC, $C0, $F0, $EA, $D4, $E8, $00, $E0, $D4, $EA, $DC
        .byte $FF

Text_TallTop:                           ; $8463
        ; "TOP"
        .byte $F4, $C0, $EE
        .byte $FF
