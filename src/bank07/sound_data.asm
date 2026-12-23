; Bank 7: Sound streams, part 2
; bank 7, $A000-$BFFF

        .addr Snd_Tera_Ch2_Phrase1
        m_LoopEnd Snd_Tera_Ch2_Loop1
        m_LoopStart $08

Snd_Tera_Ch2_Loop2:                     ; $A007
        m_Call Snd_Tera_Ch2_Phrase2
        m_LoopEnd Snd_Tera_Ch2_Loop2
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $0C

Snd_Tera_Ch2_Loop3:                     ; $A012
        m_Call Snd_Tera_Ch2_Phrase2
        m_LoopEnd Snd_Tera_Ch2_Loop3
        m_Transpose $02
        m_LoopStart $04

Snd_Tera_Ch2_Loop4:                     ; $A01C
        m_Call Snd_Tera_Ch2_Phrase2
        m_LoopEnd Snd_Tera_Ch2_Loop4
        m_Transpose $00
        m_LoopStart $04

Snd_Tera_Ch2_Loop5:                     ; $A026
        m_Call Snd_Tera_Ch2_Phrase2
        m_LoopEnd Snd_Tera_Ch2_Loop5
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Jump Snd_Tera_Ch2_Repeat1

Snd_Tera_Ch2_Phrase3:                   ; $A035
        .byte $19,$02, $54,$01, $19,$02, $54,$01, $18,$02, $54,$01, $18,$02, $54,$01
        .byte $19,$02, $54,$01, $19,$02, $54,$01
        m_Return

Snd_Tera_Ch2_Phrase4:                   ; $A04E
        .byte $1D,$02, $54,$01, $1D,$02, $54,$01, $1B,$02, $54,$01, $1B,$02, $54,$01
        .byte $1D,$02, $54,$01, $1D,$02, $54,$01
        m_Return

Snd_Tera_Ch2_Phrase1:                   ; $A067
        m_LoopStart $02

Snd_Tera_Ch2_Loop7:                     ; $A069
        m_LoopStart $04

Snd_Tera_Ch2_Loop6:                     ; $A06B
        .byte $0D,$02, $54,$01, $0D,$04, $54,$04
        m_LoopEnd Snd_Tera_Ch2_Loop6
        .byte $0D,$04, $54,$04, $0D,$04, $54,$04
        m_LoopEnd Snd_Tera_Ch2_Loop7
        m_LoopStart $02

Snd_Tera_Ch2_Loop9:                     ; $A083
        m_LoopStart $04

Snd_Tera_Ch2_Loop8:                     ; $A085
        .byte $11,$02, $54,$01, $11,$04, $54,$04
        m_LoopEnd Snd_Tera_Ch2_Loop8
        .byte $11,$04, $54,$04, $11,$04, $54,$04
        m_LoopEnd Snd_Tera_Ch2_Loop9
        m_Return

Snd_Tera_Ch2_Phrase2:                   ; $A09C
        m_LoopStart $02

Snd_Tera_Ch2_Loop10:                    ; $A09E
        m_Call Snd_Tera_Ch2_Phrase3
        .byte $14,$02, $54,$01, $14,$02, $54,$01
        m_Call Snd_Tera_Ch2_Phrase3
        .byte $1A,$02, $54,$01, $1A,$02, $54,$01
        m_LoopEnd Snd_Tera_Ch2_Loop10
        m_LoopStart $02

Snd_Tera_Ch2_Loop11:                    ; $A0B9
        m_Call Snd_Tera_Ch2_Phrase4
        .byte $18,$02, $54,$01, $18,$02, $54,$01
        m_Call Snd_Tera_Ch2_Phrase4
        .byte $1E,$02, $54,$01, $1E,$02, $54,$01
        m_LoopEnd Snd_Tera_Ch2_Loop11
        m_Return

Snd_Tera_Ch3:                           ; $A0D3
        m_Envelope0 $00
        m_Call Snd_Jetter_Ch0_Phrase1

Snd_Tera_Ch3_Repeat1:                   ; $A0D8
        m_Call Snd_Recca_Ch3_Phrase2
        m_Jump Snd_Tera_Ch3_Repeat1

Snd_Tera_Ch4:                           ; $A0DE
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $1E

Snd_Tera_Ch4_Loop1:                     ; $A0E3
        .byte $00,$13
        m_LoopEnd Snd_Tera_Ch4_Loop1
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $0F

Snd_Tera_Ch4_Loop2:                     ; $A0ED
        m_Call Snd_Tera_Ch4_Phrase1
        m_Call Snd_Tera_Ch4_Phrase2
        m_LoopEnd Snd_Tera_Ch4_Loop2
        m_Call Snd_Tera_Ch4_Phrase1
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $0F

Snd_Tera_Ch4_Loop3:                     ; $A0FE
        m_Call Snd_Tera_Ch4_Phrase3
        m_Call Snd_Tera_Ch4_Phrase4
        m_LoopEnd Snd_Tera_Ch4_Loop3
        m_Call Snd_Tera_Ch4_Phrase3
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $0F

Snd_Tera_Ch4_Loop4:                     ; $A10F
        m_Call Snd_Tera_Ch4_Phrase3
        m_Call Snd_Tera_Ch4_Phrase4
        m_LoopEnd Snd_Tera_Ch4_Loop4
        m_Call Snd_Tera_Ch4_Phrase3
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $1F

Snd_Tera_Ch4_Loop5:                     ; $A120
        m_Call Snd_Tera_Ch4_Phrase1
        m_Call Snd_Tera_Ch4_Phrase2
        m_LoopEnd Snd_Tera_Ch4_Loop5
        m_Call Snd_Tera_Ch4_Phrase1
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $17

Snd_Tera_Ch4_Loop6:                     ; $A131
        m_Call Snd_Tera_Ch4_Phrase1
        m_Call Snd_Tera_Ch4_Phrase2
        m_LoopEnd Snd_Tera_Ch4_Loop6
        m_Call Snd_Tera_Ch4_Phrase1
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $0F

Snd_Tera_Ch4_Loop7:                     ; $A142
        m_Call Snd_Tera_Ch4_Phrase3
        m_Call Snd_Tera_Ch4_Phrase4
        m_LoopEnd Snd_Tera_Ch4_Loop7
        m_Call Snd_Tera_Ch4_Phrase3
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $08

Snd_Tera_Ch4_Loop8:                     ; $A153
        m_Call Snd_Tera_Ch4_Phrase1
        m_Call Snd_Tera_Ch4_Phrase2
        m_LoopEnd Snd_Tera_Ch4_Loop8
        m_LoopStart $07

Snd_Tera_Ch4_Loop9:                     ; $A15E
        m_Call Snd_Tera_Ch4_Phrase3
        m_Call Snd_Tera_Ch4_Phrase4
        m_LoopEnd Snd_Tera_Ch4_Loop9
        m_Call Snd_Tera_Ch4_Phrase3
        m_Call Snd_Recca_Ch4_Phrase2
        m_Jump Snd_Tera_Ch4

Snd_Tera_Ch4_Phrase3:                   ; $A170
        .byte $00,$13, $04,$09, $10,$04, $08,$04
        m_Return

Snd_Tera_Ch4_Phrase4:                   ; $A179
        .byte $00,$04, $08,$04, $10,$09, $04,$09, $10,$04, $08,$04
        m_Return

Snd_Tera_Ch4_Phrase1:                   ; $A186
        .byte $00,$09, $64,$09, $04,$04, $68,$04, $10,$04, $08,$04
        m_Return

Snd_Tera_Ch4_Phrase2:                   ; $A193
        .byte $00,$04, $08,$04, $10,$04, $60,$04, $04,$04, $64,$04, $10,$04, $08,$04
        m_Return

Snd_Botsune_Ch0:                        ; $A1A4
        m_Tempo $04
        m_Envelope0 $1C
        m_Envelope1 $17
        m_Envelope2 $03
        m_Envelope3 $05
        m_Vibrato0 $05
        m_Duty2
        .byte $54,$1F
        m_Transpose $FB
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FC
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FD
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FE
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FF
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $00
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $01
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $02
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $03
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $04
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Call Snd_Botsune_Ch0_Phrase2

Snd_Botsune_Ch0_Phrase1:                ; $A1E8
        .byte $18,$05, $54,$05, $18,$05, $54,$05, $19,$05, $54,$05
        m_Return

Snd_Botsune_Ch1:                        ; $A1F5
        m_Envelope0 $1C
        m_Envelope2 $03
        m_Envelope3 $05
        m_Duty1
        .byte $54,$1F
        m_Transpose $F8
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $F9
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FA
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FB
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FC
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FD
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FE
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FF
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $00
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $01
        m_Call Snd_Botsune_Ch0_Phrase1

Snd_Botsune_Ch0_Phrase2:                ; $A230
        m_Vibrato0 $03
        .byte $11,$03, $0F,$03, $0D,$03, $0B,$03, $09,$03
        m_Jump Snd_Botsune_Ch0_Phrase2

Snd_Botsune_Ch2:                        ; $A23F
        m_Vibrato0 $08
        .byte $54,$1F
        m_Transpose $F9
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FA
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FB
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FC
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FD
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FE
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $FF
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $00
        m_Call Snd_Botsune_Ch0_Phrase1
        m_Transpose $01
        m_Call Snd_Botsune_Ch0_Phrase1
        .byte $54,$00
        m_Transpose $0A
        m_Call Snd_Gelgoog_Ch2_Phrase4
        m_Transpose $03
        m_Vibrato1 $07
        m_Call Snd_Recca_Ch0_Phrase1
        m_Call Snd_Botsune_Ch2_Phrase1

Snd_Botsune_Ch2_Repeat1:                ; $A281
        m_LoopStart $20

Snd_Botsune_Ch2_Loop1:                  ; $A283
        .byte $0B,$04, $09,$04, $0C,$04, $0B,$04, $54,$09, $22,$00, $54,$08, $34,$00
        .byte $54,$03
        m_Transpose $F0
        m_Call Snd_Gelgoog_Ch2_Phrase4
        m_Transpose $03
        m_LoopEnd Snd_Botsune_Ch2_Loop1
        m_LoopStart $04

Snd_Botsune_Ch2_Loop2:                  ; $A2A1
        m_Vibrato1 $07
        m_Call Snd_Recca_Ch0_Phrase1
        m_Call Snd_Botsune_Ch2_Phrase1
        m_LoopEnd Snd_Botsune_Ch2_Loop2
        m_Jump Snd_Botsune_Ch2_Repeat1

Snd_Botsune_Ch2_Phrase1:                ; $A2AF
        .byte $15,$BA
        m_Vibrato1 $09
        .byte $15,$BA, $14,$B9, $13,$B9, $12,$B9, $11,$B9, $10,$B9, $0F,$B9, $0E,$B9
        .byte $0D,$B9, $0C,$B9, $0B,$B9, $0A,$B9
        m_Return

Snd_Botsune_Ch3:                        ; $A2CC
        m_Envelope0 $00
        .byte $54,$0B, $54,$1D, $54,$1D
        m_Call Snd_Jetter_Ch4_Phrase6
        m_Call Snd_Jetter_Ch4_Phrase6
        m_Call Snd_Jetter_Ch2_Phrase1

Snd_Botsune_Ch3_Repeat1:                ; $A2DD
        .byte $02,$04, $01,$04
        m_Jump Snd_Botsune_Ch3_Repeat1

Snd_Botsune_Ch4:                        ; $A2E4
        m_Call Snd_Jetter_Ch4_Phrase6
        .byte $54,$17, $54,$1F, $54,$17
        m_LoopStart $05

Snd_Botsune_Ch4_Loop1:                  ; $A2EF
        .byte $1C,$0B, $24,$08, $6C,$02, $24,$0B
        m_LoopEnd Snd_Botsune_Ch4_Loop1
        .byte $1C,$0B

Snd_Botsune_Ch4_Repeat1:                ; $A2FC
        m_Call Snd_Botsune_Ch4_Phrase1
        .byte $34,$02, $38,$02, $3C,$02, $40,$02, $44,$02, $6C,$04, $08,$09, $4C,$06
        .byte $6C,$02
        m_Call Snd_Botsune_Ch4_Phrase1
        .byte $34,$02, $38,$02, $3C,$02, $40,$02, $44,$02, $48,$02, $4C,$01, $08,$04
        .byte $24,$04, $1C,$09
        m_Jump Snd_Botsune_Ch4_Repeat1

Snd_Botsune_Ch4_Phrase1:                ; $A32B
        .byte $34,$02, $38,$02, $3C,$02, $40,$02, $44,$02, $6C,$04, $08,$09, $0C,$04
        .byte $08,$04
        m_Return

Snd_DeathTroy_Ch0:                      ; $A33E
        m_Tempo $03
        m_Vibrato0 $05

Snd_DeathTroy_Ch0_Repeat1:              ; $A342
        m_Envelope0 $1E
        m_Envelope1 $10
        m_Duty1
        m_LoopStart $04

Snd_DeathTroy_Ch0_Loop1:                ; $A349
        m_Call Snd_DeathTroy_Ch0_Phrase1
        m_LoopEnd Snd_DeathTroy_Ch0_Loop1
        m_Transpose $04
        m_LoopStart $08

Snd_DeathTroy_Ch0_Loop2:                ; $A353
        m_Call Snd_DeathTroy_Ch0_Phrase1
        m_LoopEnd Snd_DeathTroy_Ch0_Loop2
        m_Transpose $0C
        m_LoopStart $02

Snd_DeathTroy_Ch0_Loop3:                ; $A35D
        m_Call Snd_DeathTroy_Ch0_Phrase1
        m_LoopEnd Snd_DeathTroy_Ch0_Loop3
        m_Transpose $18
        m_LoopStart $02

Snd_DeathTroy_Ch0_Loop4:                ; $A367
        m_Call Snd_DeathTroy_Ch0_Phrase1
        m_LoopEnd Snd_DeathTroy_Ch0_Loop4
        m_Transpose $00
        m_Envelope3 $03
        m_LoopStart $08

Snd_DeathTroy_Ch0_Loop5:                ; $A373
        m_Call Snd_Gelgoog_Ch0_Phrase1
        m_Call Snd_Gelgoog_Ch0_Phrase2
        m_LoopEnd Snd_DeathTroy_Ch0_Loop5
        m_Envelope0 $0A
        m_LoopStart $08

Snd_DeathTroy_Ch0_Loop6:                ; $A380
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_DeathTroy_Ch0_Loop6
        m_Envelope0 $18
        m_Transpose $F4
        m_LoopStart $08

Snd_DeathTroy_Ch0_Loop7:                ; $A38C
        m_Call Snd_Jetter_Ch0_Phrase2
        m_LoopEnd Snd_DeathTroy_Ch0_Loop7
        m_Transpose $00
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Jump Snd_DeathTroy_Ch0_Repeat1

Snd_DeathTroy_Ch1:                      ; $A39A
        m_Vibrato0 $05

Snd_DeathTroy_Ch1_Repeat1:              ; $A39C
        m_Envelope0 $1E
        m_Envelope1 $10
        m_Envelope2 $0A
        m_Duty0
        m_LoopStart $06

Snd_DeathTroy_Ch1_Loop1:                ; $A3A5
        m_Call Snd_DeathTroy_Ch1_Phrase1
        m_LoopEnd Snd_DeathTroy_Ch1_Loop1
        m_Transpose $10
        m_Call Snd_DeathTroy_Ch0_Phrase1
        m_Call Snd_DeathTroy_Ch0_Phrase1
        m_Transpose $04
        m_Call Snd_DeathTroy_Ch0_Phrase1
        m_Transpose $00
        m_Envelope2 $17
        m_LoopStart $04

Snd_DeathTroy_Ch1_Loop2:                ; $A3BE
        m_Call Snd_Heiner_Ch0_Phrase1
        m_LoopEnd Snd_DeathTroy_Ch1_Loop2
        m_Envelope1 $1D
        m_Transpose $1D
        m_LoopStart $08

Snd_DeathTroy_Ch1_Loop3:                ; $A3CA
        m_Call Snd_Elm39_Ch0_Phrase2
        m_LoopEnd Snd_DeathTroy_Ch1_Loop3
        .byte $10,$22, $54,$01, $09,$22, $54,$01, $09,$22, $54,$06, $15,$22, $54,$01
        .byte $09,$22, $54,$01, $0A,$22, $54,$06
        m_Transpose $00
        m_Envelope1 $16
        m_Envelope2 $10
        m_LoopStart $02

Snd_DeathTroy_Ch1_Loop4:                ; $A3F0
        m_Call Snd_Tera_Ch0_Phrase3
        m_LoopEnd Snd_DeathTroy_Ch1_Loop4
        m_Envelope2 $20
        m_LoopStart $02

Snd_DeathTroy_Ch1_Loop5:                ; $A3FA
        m_Call Snd_Mom_Ch0_Phrase5
        m_Transpose $F4
        m_LoopEnd Snd_DeathTroy_Ch1_Loop5
        m_Transpose $00
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $F5
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $00
        m_LoopStart $02

Snd_DeathTroy_Ch1_Loop6:                ; $A410
        m_Call Snd_Mom_Ch0_Phrase5
        m_Transpose $F4
        m_LoopEnd Snd_DeathTroy_Ch1_Loop6
        m_Transpose $01
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $F4
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $00
        m_LoopStart $04

Snd_DeathTroy_Ch1_Loop7:                ; $A426
        m_Call Snd_Mom_Ch0_Phrase5
        m_Call Snd_Jetter_Ch4_Phrase6
        m_LoopEnd Snd_DeathTroy_Ch1_Loop7
        m_Jump Snd_DeathTroy_Ch1_Repeat1

Snd_DeathTroy_Ch1_Phrase1:              ; $A432
        m_LoopStart $20

Snd_DeathTroy_Ch1_Loop8:                ; $A434
        .byte $0E,$42, $54,$01, $0E,$42, $54,$01, $0E,$42, $54,$01, $0E,$42, $54,$01
        m_LoopEnd Snd_DeathTroy_Ch1_Loop8
        m_Return

Snd_DeathTroy_Ch2:                      ; $A448
        m_Vibrato0 $00

Snd_DeathTroy_Ch2_Repeat1:              ; $A44A
        m_Transpose $00
        m_LoopStart $04

Snd_DeathTroy_Ch2_Loop1:                ; $A44E
        m_Call Snd_DeathTroy_Ch0_Phrase1
        m_LoopEnd Snd_DeathTroy_Ch2_Loop1
        m_Transpose $0C
        m_LoopStart $12

Snd_DeathTroy_Ch2_Loop2:                ; $A458
        m_Call Snd_DeathTroy_Ch0_Phrase1
        m_LoopEnd Snd_DeathTroy_Ch2_Loop2
        m_Call Snd_DeathTroy_Ch1_Phrase1
        m_Jump Snd_DeathTroy_Ch2_Repeat1

Snd_DeathTroy_Ch0_Phrase1:              ; $A464
        .byte $0E,$1D, $0E,$3D, $0E,$33, $0A,$13, $0A,$33, $0D,$13, $0D,$33, $0E,$1D
        .byte $0E,$3D, $14,$13, $13,$13, $13,$33, $0F,$13, $0F,$33
        m_Return

Snd_DeathTroy_Ch3:                      ; $A481
        m_Envelope0 $00

Snd_DeathTroy_Ch3_Repeat1:              ; $A483
        .byte $02,$04, $01,$04, $0A,$04, $01,$04, $02,$04, $0A,$04, $01,$04, $0A,$04
        m_Jump Snd_DeathTroy_Ch3_Repeat1

Snd_DeathTroy_Ch4:                      ; $A496
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $10

Snd_DeathTroy_Ch4_Loop1:                ; $A49B
        .byte $00,$13
        m_LoopEnd Snd_DeathTroy_Ch4_Loop1
        m_LoopStart $07

Snd_DeathTroy_Ch4_Loop2:                ; $A4A2
        m_Call Snd_DeathTroy_Ch4_Phrase1
        .byte $00,$04, $64,$02, $68,$0B
        m_LoopEnd Snd_DeathTroy_Ch4_Loop2
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $0B

Snd_DeathTroy_Ch4_Loop3:                ; $A4B3
        .byte $00,$01, $20,$11
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_DeathTroy_Ch4_Phrase3
        m_Call Snd_DeathTroy_Ch4_Phrase1
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_DeathTroy_Ch4_Phrase3
        m_LoopEnd Snd_DeathTroy_Ch4_Loop3
        .byte $00,$01, $20,$11
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_DeathTroy_Ch4_Phrase3
        m_Call Snd_DeathTroy_Ch4_Phrase1
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $07

Snd_DeathTroy_Ch4_Loop4:                ; $A4DE
        .byte $00,$01, $20,$11
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_DeathTroy_Ch4_Phrase3
        m_Call Snd_DeathTroy_Ch4_Phrase1
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_DeathTroy_Ch4_Phrase3
        m_LoopEnd Snd_DeathTroy_Ch4_Loop4
        .byte $00,$01, $20,$11
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_DeathTroy_Ch4_Phrase3
        m_Call Snd_DeathTroy_Ch4_Phrase1
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $0F

Snd_DeathTroy_Ch4_Loop5:                ; $A509
        .byte $00,$01, $20,$11
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_DeathTroy_Ch4_Phrase3
        m_Call Snd_DeathTroy_Ch4_Phrase1
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_DeathTroy_Ch4_Phrase3
        m_LoopEnd Snd_DeathTroy_Ch4_Loop5
        .byte $00,$01, $20,$11
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_DeathTroy_Ch4_Phrase3
        m_Call Snd_DeathTroy_Ch4_Phrase1
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $07

Snd_DeathTroy_Ch4_Loop6:                ; $A534
        m_Call Snd_DeathTroy_Ch4_Phrase1
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_DeathTroy_Ch4_Phrase3
        m_LoopEnd Snd_DeathTroy_Ch4_Loop6
        m_Call Snd_DeathTroy_Ch4_Phrase1
        m_Call Snd_DeathTroy_Ch4_Phrase2
        m_Call Snd_Recca_Ch4_Phrase2
        m_Jump Snd_DeathTroy_Ch4

Snd_DeathTroy_Ch4_Phrase1:              ; $A54C
        .byte $00,$09, $50,$02, $58,$02, $5C,$01, $60,$01
        m_Return

Snd_DeathTroy_Ch4_Phrase2:              ; $A557
        .byte $04,$04, $64,$04, $10,$04, $60,$04
        m_Return

Snd_DeathTroy_Ch4_Phrase3:              ; $A560
        .byte $00,$04, $08,$04, $50,$02, $58,$02, $5C,$01, $60,$01, $04,$04, $64,$04
        .byte $10,$04, $08,$04
        m_Return

Snd_Dad_Ch0:                            ; $A575
        m_Tempo $03
        m_Envelope0 $17
        m_Envelope1 $10
        m_Envelope2 $03
        m_Vibrato0 $05
        m_Vibrato1 $07
        m_Duty1
        m_LoopStart $08

Snd_Dad_Ch0_Loop1:                      ; $A584
        m_Call Snd_Dad_Ch0_Phrase1
        m_LoopEnd Snd_Dad_Ch0_Loop1

Snd_Dad_Ch0_Repeat1:                    ; $A58A
        m_LoopStart $10

Snd_Dad_Ch0_Loop2:                      ; $A58C
        m_Call Snd_Dad_Ch0_Phrase1
        m_LoopEnd Snd_Dad_Ch0_Loop2
        m_Call Snd_Recca_Ch3_Phrase1
        m_Transpose $FB
        m_LoopStart $0F

Snd_Dad_Ch0_Loop3:                      ; $A599
        m_Call Snd_Dad_Ch0_Phrase2
        m_LoopEnd Snd_Dad_Ch0_Loop3
        .byte $16,$42, $54,$10
        m_Transpose $00
        m_Call Snd_Dad_Ch0_Phrase3
        m_Transpose $0C
        m_Call Snd_Dad_Ch0_Phrase3
        m_Transpose $00
        .byte $21,$B8, $22,$AE
        m_LoopStart $04

Snd_Dad_Ch0_Loop5:                      ; $A5B5
        m_Call Snd_Dad_Ch0_Phrase4
        m_Transpose $FB
        m_LoopStart $06

Snd_Dad_Ch0_Loop4:                      ; $A5BC
        m_Call Snd_Dad_Ch0_Phrase2
        m_LoopEnd Snd_Dad_Ch0_Loop4
        m_Transpose $00
        m_LoopEnd Snd_Dad_Ch0_Loop5
        m_LoopStart $04

Snd_Dad_Ch0_Loop6:                      ; $A5C9
        m_Call Snd_Dad_Ch0_Phrase4
        m_Call Snd_Jetter_Ch4_Phrase6
        m_LoopEnd Snd_Dad_Ch0_Loop6
        m_LoopStart $10

Snd_Dad_Ch0_Loop7:                      ; $A5D4
        m_Call Snd_Dad_Ch0_Phrase1
        m_LoopEnd Snd_Dad_Ch0_Loop7
        m_LoopStart $04

Snd_Dad_Ch0_Loop8:                      ; $A5DC
        m_Call Snd_Dad_Ch0_Phrase3
        .byte $15,$B3
        m_LoopEnd Snd_Dad_Ch0_Loop8
        m_Call Snd_Jetter_Ch2_Phrase1
        .byte $54,$13, $32,$5D, $32,$5D
        m_Jump Snd_Dad_Ch0_Repeat1

Snd_Dad_Ch0_Phrase1:                    ; $A5F0
        .byte $30,$09, $2F,$09, $32,$0E, $30,$09, $30,$04, $2F,$09, $33,$09, $32,$09
        m_Return

Snd_Dad_Ch0_Phrase4:                    ; $A601
        .byte $30,$09, $2F,$09, $32,$13
        m_Return

Snd_Dad_Ch0_Phrase3:                    ; $A608
        .byte $09,$B8, $0A,$B8, $0B,$B8, $0C,$B8, $0D,$B8, $0E,$B8, $0F,$B8, $10,$B8
        .byte $11,$B8, $12,$B8, $13,$B8, $14,$B8
        m_Return

Snd_Dad_Ch1:                            ; $A621
        m_Envelope0 $19
        m_Envelope1 $10
        m_Envelope2 $03
        m_Vibrato0 $05
        m_Vibrato1 $07
        m_Duty0
        m_Transpose $E4
        m_LoopStart $07

Snd_Dad_Ch1_Loop1:                      ; $A630
        m_Call Snd_Dad_Ch0_Phrase1
        m_LoopEnd Snd_Dad_Ch1_Loop1
        m_Call Snd_Jetter_Ch2_Phrase1

Snd_Dad_Ch1_Repeat1:                    ; $A639
        m_LoopStart $10

Snd_Dad_Ch1_Loop2:                      ; $A63B
        m_Call Snd_Dad_Ch0_Phrase1
        m_LoopEnd Snd_Dad_Ch1_Loop2
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $02

Snd_Dad_Ch1_Loop3:                      ; $A646
        m_Transpose $05
        m_Call Snd_Dad_Ch0_Phrase3
        m_Transpose $11
        m_Call Snd_Dad_Ch0_Phrase3
        .byte $15,$B8, $16,$AE
        m_LoopEnd Snd_Dad_Ch1_Loop3
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $08

Snd_Dad_Ch1_Loop4:                      ; $A65C
        m_Call Snd_Dad_Ch0_Phrase1
        m_LoopEnd Snd_Dad_Ch1_Loop4
        m_Transpose $F0
        m_LoopStart $04

Snd_Dad_Ch1_Loop5:                      ; $A666
        m_Call Snd_Dad_Ch0_Phrase1
        m_LoopEnd Snd_Dad_Ch1_Loop5
        m_Transpose $FC
        m_LoopStart $04

Snd_Dad_Ch1_Loop6:                      ; $A670
        m_Call Snd_Dad_Ch0_Phrase1
        m_LoopEnd Snd_Dad_Ch1_Loop6
        m_Transpose $05
        m_LoopStart $04

Snd_Dad_Ch1_Loop7:                      ; $A67A
        m_Call Snd_Dad_Ch0_Phrase3
        .byte $15,$B3
        m_LoopEnd Snd_Dad_Ch1_Loop7
        m_Call Snd_Jetter_Ch4_Phrase6
        m_Transpose $E4
        .byte $48,$5F, $48,$47
        m_Jump Snd_Dad_Ch1_Repeat1

Snd_Dad_Ch2:                            ; $A68E
        m_Vibrato0 $00
        m_LoopStart $07

Snd_Dad_Ch2_Loop1:                      ; $A692
        m_Call Snd_Dad_Ch2_Phrase1
        m_LoopEnd Snd_Dad_Ch2_Loop1
        m_Call Snd_Jetter_Ch2_Phrase1

Snd_Dad_Ch2_Repeat1:                    ; $A69B
        m_LoopStart $0A

Snd_Dad_Ch2_Loop2:                      ; $A69D
        m_Call Snd_Dad_Ch2_Phrase2
        m_LoopEnd Snd_Dad_Ch2_Loop2
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $08

Snd_Dad_Ch2_Loop3:                      ; $A6A8
        m_Call Snd_Dad_Ch2_Phrase2
        m_LoopEnd Snd_Dad_Ch2_Loop3
        m_Call Snd_Jetter_Ch4_Phrase6
        .byte $54,$13, $27,$11, $25,$00, $23,$00
        m_Jump Snd_Dad_Ch2_Repeat1

Snd_Dad_Ch2_Phrase2:                    ; $A6BC
        .byte $16,$42, $54,$01, $28,$40, $16,$41, $54,$01, $14,$42, $54,$01, $14,$42
        .byte $54,$01, $16,$42, $54,$01, $28,$40, $16,$41, $54,$01, $34,$40, $14,$41
        .byte $54,$01, $14,$42, $54,$01
        m_LoopStart $0E

Snd_Dad_Ch2_Loop4:                      ; $A6E4
        m_Call Snd_Dad_Ch0_Phrase2
        m_LoopEnd Snd_Dad_Ch2_Loop4
        m_Return

Snd_Dad_Ch2_Phrase1:                    ; $A6EB
        .byte $0A,$44, $54,$0E, $54,$1D, $54,$1D
        m_Return

Snd_Dad_Ch0_Phrase2:                    ; $A6F4
        .byte $16,$42, $54,$01, $16,$42, $54,$01, $14,$42, $54,$01, $14,$42, $54,$01
        m_Return

Snd_Dad_Ch3:                            ; $A705
        m_Envelope0 $00
        m_Call Snd_Recca_Ch3_Phrase1
        m_LoopStart $06

Snd_Dad_Ch3_Loop1:                      ; $A70C
        m_Call Snd_Dad_Ch3_Phrase1
        m_LoopEnd Snd_Dad_Ch3_Loop1
        m_Call Snd_Jetter_Ch2_Phrase1

Snd_Dad_Ch3_Repeat1:                    ; $A715
        m_LoopStart $50

Snd_Dad_Ch3_Loop2:                      ; $A717
        m_Call Snd_Dad_Ch3_Phrase1
        m_LoopEnd Snd_Dad_Ch3_Loop2
        m_Call Snd_Recca_Ch3_Phrase1
        m_LoopStart $48

Snd_Dad_Ch3_Loop3:                      ; $A722
        m_Call Snd_Dad_Ch3_Phrase1
        m_LoopEnd Snd_Dad_Ch3_Loop3
        m_Call Snd_Jetter_Ch4_Phrase6
        .byte $54,$13, $54,$13
        m_Jump Snd_Dad_Ch3_Repeat1

Snd_Dad_Ch3_Phrase1:                    ; $A732
        .byte $02,$04, $0A,$04, $02,$04, $0A,$04, $02,$04, $01,$04, $0A,$04, $0A,$04
        m_Return

Snd_Dad_Ch4:                            ; $A743
        m_LoopStart $04

Snd_Dad_Ch4_Loop1:                      ; $A745
        m_Call Snd_Dad_Ch4_Phrase1
        m_LoopEnd Snd_Dad_Ch4_Loop1
        m_LoopStart $03

Snd_Dad_Ch4_Loop2:                      ; $A74D
        m_Call Snd_Dad_Ch4_Phrase2
        m_LoopEnd Snd_Dad_Ch4_Loop2
        m_Call Snd_Jetter_Ch2_Phrase1

Snd_Dad_Ch4_Repeat1:                    ; $A756
        m_LoopStart $07

Snd_Dad_Ch4_Loop3:                      ; $A758
        m_Call Snd_Dad_Ch4_Phrase3
        m_LoopEnd Snd_Dad_Ch4_Loop3
        .byte $00,$13
        m_Call Snd_Dad_Ch4_Phrase4
        m_LoopStart $07

Snd_Dad_Ch4_Loop4:                      ; $A765
        m_Call Snd_Dad_Ch4_Phrase5
        m_LoopEnd Snd_Dad_Ch4_Loop4
        .byte $00,$04, $68,$0E
        m_Call Snd_Dad_Ch4_Phrase4
        m_LoopStart $08

Snd_Dad_Ch4_Loop5:                      ; $A774
        m_Call Snd_Dad_Ch4_Phrase3
        m_LoopEnd Snd_Dad_Ch4_Loop5
        m_LoopStart $10

Snd_Dad_Ch4_Loop6:                      ; $A77C
        .byte $00,$04, $68,$0E, $04,$09, $54,$04, $10,$04, $00,$04, $08,$04, $68,$09
        .byte $04,$09, $58,$09
        m_LoopEnd Snd_Dad_Ch4_Loop6
        m_LoopStart $07

Snd_Dad_Ch4_Loop7:                      ; $A795
        m_Call Snd_Dad_Ch4_Phrase5
        m_LoopEnd Snd_Dad_Ch4_Loop7
        .byte $00,$04, $68,$0E
        m_Call Snd_Dad_Ch4_Phrase4
        m_LoopStart $07

Snd_Dad_Ch4_Loop8:                      ; $A7A4
        m_Call Snd_Dad_Ch4_Phrase3
        m_LoopEnd Snd_Dad_Ch4_Loop8
        .byte $00,$13
        m_Call Snd_Dad_Ch4_Phrase4
        m_LoopStart $07

Snd_Dad_Ch4_Loop9:                      ; $A7B1
        m_Call Snd_Dad_Ch4_Phrase5
        m_LoopEnd Snd_Dad_Ch4_Loop9
        .byte $00,$04, $68,$0E
        m_Call Snd_Dad_Ch4_Phrase4
        m_LoopStart $11

Snd_Dad_Ch4_Loop10:                     ; $A7C0
        m_Call Snd_Dad_Ch4_Phrase3
        m_LoopEnd Snd_Dad_Ch4_Loop10
        .byte $20,$13, $54,$13, $54,$13, $04,$04, $08,$04, $18,$09
        m_Jump Snd_Dad_Ch4_Repeat1

Snd_Dad_Ch4_Phrase2:                    ; $A7D5
        .byte $00,$01, $20,$04, $68,$0C, $00,$0E, $20,$04, $00,$01, $68,$02, $6C,$04
        .byte $20,$04, $68,$04, $00,$01, $68,$02, $6C,$0E
        m_Return

Snd_Dad_Ch4_Phrase5:                    ; $A7F0
        .byte $00,$04, $68,$0E, $04,$09, $10,$04, $20,$04, $00,$04, $08,$04, $20,$04
        .byte $68,$04, $04,$09, $58,$09
        m_Return

Snd_Dad_Ch4_Phrase1:                    ; $A807
        .byte $20,$07, $68,$0B, $6C,$0E, $20,$04, $68,$04, $6C,$04, $20,$05, $68,$05
        .byte $6C,$11
        m_Return

Snd_Dad_Ch4_Phrase3:                    ; $A81A
        .byte $00,$13, $04,$09, $10,$09, $00,$04, $08,$0E, $04,$09, $10,$04, $08,$04
        m_Return

Snd_Dad_Ch4_Phrase4:                    ; $A82B
        .byte $04,$09, $54,$04, $10,$04
        m_LoopStart $02

Snd_Dad_Ch4_Loop11:                     ; $A833
        m_Call Snd_Recca_Ch4_Phrase5
        m_LoopEnd Snd_Dad_Ch4_Loop11
        m_Return

Snd_LovinYou_Ch0:                       ; $A83A
        m_Tempo $03
        m_Envelope0 $1B
        m_Envelope1 $05
        m_Envelope2 $21
        m_Vibrato0 $00

Snd_LovinYou_Ch0_Repeat1:               ; $A844
        m_Duty3
        m_Call Snd_LovinYou_Ch0_Phrase1
        .byte $26,$15, $26,$3F, $26,$31, $1E,$11, $1F,$11, $28,$11, $28,$31, $2A,$11
        m_Call Snd_LovinYou_Ch0_Phrase1
        .byte $26,$11, $26,$31, $1A,$11, $1F,$15, $1F,$3F, $1F,$31, $1F,$31, $1E,$08
        .byte $1F,$08, $21,$15, $21,$3F, $23,$11, $23,$31, $25,$11, $28,$11, $26,$11
        .byte $1E,$08, $21,$08, $25,$11, $25,$31, $26,$08, $22,$08, $23,$1A, $1A,$08
        .byte $1F,$08, $23,$08, $26,$11, $25,$1A, $28,$08, $23,$1A, $25,$08, $20,$08
        .byte $23,$08, $21,$11, $20,$11, $21,$11, $23,$11, $25,$11, $26,$11, $2A,$1A
        .byte $28,$08, $25,$08, $26,$08, $2D,$11, $25,$11, $2D,$11, $2D,$11, $24,$11
        .byte $2D,$11, $2D,$1A, $23,$08, $25,$08, $26,$08, $2A,$1A, $2B,$08, $28,$11
        .byte $26,$04, $26,$3F, $26,$3F, $26,$3F, $26,$3F
        m_Jump Snd_LovinYou_Ch0_Repeat1

Snd_LovinYou_Ch0_Phrase1:               ; $A8D8
        .byte $26,$15, $26,$3F, $2A,$11, $2A,$31, $2B,$11, $2D,$1A, $2B,$08, $28,$08
        .byte $24,$08, $21,$11, $21,$31, $21,$08, $23,$08, $24,$11, $26,$11, $28,$11
        .byte $2F,$1A, $2D,$08, $2A,$08, $28,$08, $26,$1A, $28,$08, $25,$08, $28,$08
        .byte $26,$11, $26,$31, $27,$11, $28,$1A, $2A,$08, $2B,$08, $2A,$08, $2D,$1A
        .byte $2B,$08, $2A,$08, $28,$08, $26,$11, $2B,$11, $54,$08, $23,$08, $24,$11
        .byte $23,$11, $28,$08, $26,$08, $23,$11, $1E,$11, $1F,$11
        m_Return

Snd_LovinYou_Ch1:                       ; $A935
        m_Envelope0 $1E
        m_Envelope1 $10
        m_Envelope2 $1E
        m_Vibrato0 $00

Snd_LovinYou_Ch1_Repeat1:               ; $A93D
        m_Transpose $0C
        m_Duty2
        m_Call Snd_LovinYou_Ch1_Phrase1
        m_Call Snd_LovinYou_Ch1_Phrase2
        m_Call Snd_LovinYou_Ch1_Phrase3
        .byte $1F,$08
        m_Call Snd_LovinYou_Ch1_Phrase3
        .byte $1F,$08
        m_Call Snd_LovinYou_Ch1_Phrase1
        m_Call Snd_LovinYou_Ch1_Phrase3
        .byte $1F,$08, $2F,$08, $1C,$08, $2D,$08, $1A,$08, $24,$08, $2B,$08, $2A,$08
        .byte $1E,$08, $23,$08, $1E,$08, $26,$08, $1E,$08, $1E,$55, $1E,$3F, $1F,$51
        .byte $1F,$31, $1F,$51, $21,$51, $21,$31, $1A,$51, $1C,$51, $1C,$31, $19,$51
        .byte $1A,$5A, $1A,$3A, $1F,$51, $1C,$5A, $1C,$28, $1C,$5A, $1C,$28, $1D,$51
        .byte $1E,$51, $1E,$31, $19,$51, $1A,$5A, $1A,$3A, $1F,$5A, $1F,$3A, $1C,$51
        .byte $1C,$31, $1C,$51, $1B,$51, $1B,$31, $1B,$51, $1A,$5A, $1A,$28, $17,$51
        .byte $19,$5A, $19,$3A, $1F,$51, $20,$52, $23,$54, $21,$56, $23,$58, $24,$5A
        m_Jump Snd_LovinYou_Ch1_Repeat1

Snd_LovinYou_Ch1_Phrase1:               ; $A9C9
        m_Call Snd_LovinYou_Ch1_Phrase4
        m_Call Snd_LovinYou_Ch1_Phrase4
        m_Call Snd_LovinYou_Ch1_Phrase3
        .byte $1F,$08
        m_Call Snd_LovinYou_Ch1_Phrase3
        .byte $20,$08, $24,$08, $21,$08, $2B,$08, $21,$08, $28,$08, $1F,$08, $24,$08
        .byte $21,$08, $2A,$08, $21,$08, $24,$08, $21,$08
        m_Call Snd_LovinYou_Ch1_Phrase4
        .byte $23,$08, $1E,$08, $2A,$08, $1E,$08, $21,$08, $1E,$08
        m_Call Snd_LovinYou_Ch1_Phrase2
        m_Call Snd_LovinYou_Ch1_Phrase3
        .byte $1F,$08
        m_Call Snd_LovinYou_Ch1_Phrase2
        .byte $23,$08, $20,$08, $2C,$08, $20,$08, $26,$08, $20,$08
        m_Call Snd_LovinYou_Ch1_Phrase2
        m_Return

Snd_LovinYou_Ch1_Phrase3:               ; $AA1B
        .byte $24,$08, $1F,$08, $2B,$08, $1F,$08, $28,$08
        m_Return

Snd_LovinYou_Ch1_Phrase4:               ; $AA26
        .byte $23,$08, $1E,$08, $2A,$08, $1E,$08, $26,$08, $1E,$08
        m_Return

Snd_LovinYou_Ch1_Phrase2:               ; $AA33
        .byte $23,$08, $1F,$08, $2B,$08, $1F,$08, $26,$08, $1F,$08
        m_Return

Snd_LovinYou_Ch2:                       ; $AA40
        m_Vibrato0 $00

Snd_LovinYou_Ch2_Repeat1:               ; $AA42
        m_Call Snd_LovinYou_Ch2_Phrase1
        .byte $0D,$11, $15,$11, $1C,$11, $0E,$11, $15,$11, $1A,$11, $12,$11, $1A,$11
        .byte $15,$11
        m_Call Snd_LovinYou_Ch2_Phrase1
        .byte $0E,$11, $15,$11, $1E,$11, $18,$11, $17,$1A, $15,$08, $13,$11, $1A,$11
        .byte $17,$11, $0E,$11, $15,$11, $1E,$11, $0D,$11, $13,$11, $1C,$11, $17,$11
        .byte $1E,$11, $1A,$11, $12,$11, $19,$11, $21,$11
        m_Call Snd_LovinYou_Ch2_Phrase2
        .byte $0E,$11, $15,$11, $1E,$11, $0E,$11, $15,$11, $0F,$11
        m_Call Snd_LovinYou_Ch2_Phrase2
        .byte $12,$11, $19,$11, $21,$11, $11,$11, $18,$11, $21,$11
        m_Call Snd_LovinYou_Ch2_Phrase2
        .byte $0E,$11, $15,$12, $1E,$14, $0C,$16, $18,$18, $12,$1A
        m_Jump Snd_LovinYou_Ch2_Repeat1

Snd_LovinYou_Ch2_Phrase1:               ; $AAB4
        .byte $13,$11, $1A,$11, $23,$11, $10,$11, $17,$11, $14,$11, $15,$11, $1C,$11
        .byte $18,$11, $15,$11, $1C,$11, $14,$11, $15,$11, $1C,$11, $18,$11, $0E,$11
        .byte $15,$11, $1E,$11, $13,$11, $1A,$11, $23,$11, $13,$11, $1A,$11, $17,$11
        .byte $18,$11, $1F,$11, $1C,$11, $11,$11, $18,$11, $21,$11, $10,$11, $17,$11
        .byte $1F,$11, $14,$11, $1C,$11, $23,$11, $15,$11, $1C,$11, $18,$11
        m_Return

Snd_LovinYou_Ch2_Phrase2:               ; $AB03
        .byte $10,$11, $17,$11, $1F,$11, $15,$11, $1C,$11, $19,$11
        m_Return

Snd_LovinYou_Ch3:                       ; $AB10
        m_Envelope0 $00
        m_Envelope1 $01

Snd_LovinYou_Ch3_Repeat1:               ; $AB14
        m_LoopStart $2E

Snd_LovinYou_Ch3_Loop1:                 ; $AB16
        .byte $0F,$11, $01,$11, $02,$31
        m_LoopEnd Snd_LovinYou_Ch3_Loop1
        .byte $0F,$11, $01,$12, $02,$34, $0F,$16, $01,$18, $02,$3A
        m_Jump Snd_LovinYou_Ch3_Repeat1

Snd_DreaminYou_Ch0:                     ; $AB2E
        m_Tempo $03
        m_Envelope0 $21
        m_Envelope1 $10
        m_Vibrato0 $00
        m_Duty2
        m_Call Snd_Jetter_Ch4_Phrase6

Snd_DreaminYou_Ch0_Repeat1:             ; $AB3A
        m_Call Snd_Jetter_Ch4_Phrase6
        m_Call Snd_DreaminYou_Ch0_Phrase1
        .byte $54,$13
        m_Call Snd_DreaminYou_Ch0_Phrase1
        .byte $2F,$09, $31,$09
        m_Call Snd_DreaminYou_Ch0_Phrase2
        .byte $2A,$13, $2B,$13, $2F,$13, $2D,$13, $2F,$13, $31,$13
        m_Call Snd_DreaminYou_Ch0_Phrase2
        .byte $2B,$13, $2C,$13, $2F,$13, $2D,$09, $2D,$3D, $2B,$13
        m_Call Snd_DreaminYou_Ch0_Phrase3
        .byte $30,$09, $30,$3D, $2F,$13, $32,$09, $32,$3D, $2F,$09, $2B,$09, $2A,$13
        .byte $28,$13, $23,$09, $25,$09, $26,$09, $26,$33, $26,$3D, $26,$3D, $26,$3D
        m_Jump Snd_DreaminYou_Ch0_Repeat1

Snd_DreaminYou_Ch0_Phrase1:             ; $AB8D
        m_Call Snd_DreaminYou_Ch0_Phrase3
        .byte $30,$10, $54,$02, $30,$09, $2F,$09, $2D,$09, $2B,$09
        m_Call Snd_DreaminYou_Ch0_Phrase4
        .byte $2D,$09, $2F,$09, $2A,$04, $2B,$04, $2A,$09, $28,$1D, $2A,$09, $2B,$13
        .byte $2D,$13, $54,$09, $2B,$09, $2A,$13, $28,$1D, $2A,$09, $2B,$0E, $54,$04
        .byte $2B,$09, $2D,$09, $2F,$09, $2B,$09, $2A,$04, $2B,$04, $2A,$09, $27,$13
        .byte $28,$13, $2A,$09, $2B,$09, $2D,$09, $54,$09, $2F,$13, $31,$09, $31,$3D
        .byte $25,$13, $2F,$13, $2D,$0F, $2D,$3F, $2D,$3F
        m_Return

Snd_DreaminYou_Ch0_Phrase2:             ; $ABEA
        .byte $32,$13, $31,$1D, $2F,$09, $2D,$09, $2D,$3D, $2A,$13, $2F,$13, $2D,$1D
        .byte $2A,$09, $26,$09, $26,$3D, $25,$09, $26,$09, $28,$13, $23,$13, $25,$13
        .byte $26,$09, $26,$3D, $25,$09, $26,$09
        m_Return

Snd_DreaminYou_Ch0_Phrase4:             ; $AC13
        .byte $2A,$09, $2B,$09, $2D,$09, $54,$09
        m_Return

Snd_DreaminYou_Ch0_Phrase3:             ; $AC1C
        m_Call Snd_DreaminYou_Ch0_Phrase4
        .byte $2F,$09, $54,$09, $2D,$09, $2B,$09, $2A,$09, $54,$09, $2B,$09, $54,$09
        m_Call Snd_DreaminYou_Ch0_Phrase4
        .byte $2F,$09, $54,$09, $31,$09, $2F,$09, $2D,$09, $54,$09, $2B,$09, $54,$09
        m_Call Snd_DreaminYou_Ch0_Phrase4
        .byte $2F,$13
        m_Return

Snd_DreaminYou_Ch1:                     ; $AC48
        m_Envelope0 $20
        m_Vibrato0 $00
        m_Duty2

Snd_DreaminYou_Ch1_Repeat1:             ; $AC4D
        m_LoopStart $04

Snd_DreaminYou_Ch1_Loop1:               ; $AC4F
        .byte $54,$13, $21,$09, $54,$1D
        m_LoopEnd Snd_DreaminYou_Ch1_Loop1
        m_LoopStart $02

Snd_DreaminYou_Ch1_Loop4:               ; $AC5A
        m_LoopStart $06

Snd_DreaminYou_Ch1_Loop2:               ; $AC5C
        .byte $54,$13, $21,$09, $54,$1D
        m_LoopEnd Snd_DreaminYou_Ch1_Loop2
        m_LoopStart $08

Snd_DreaminYou_Ch1_Loop3:               ; $AC67
        .byte $54,$13, $23,$09, $54,$1D
        m_LoopEnd Snd_DreaminYou_Ch1_Loop3
        .byte $54,$13, $25,$09, $54,$09, $24,$09, $54,$09, $23,$09, $54,$09, $1F,$09
        .byte $54,$09, $1C,$09, $54,$09
        m_LoopEnd Snd_DreaminYou_Ch1_Loop4
        m_LoopStart $02

Snd_DreaminYou_Ch1_Loop6:               ; $AC8B
        m_LoopStart $02

Snd_DreaminYou_Ch1_Loop5:               ; $AC8D
        m_Call Snd_DreaminYou_Ch1_Phrase1
        m_Call Snd_DreaminYou_Ch1_Phrase2
        m_Call Snd_DreaminYou_Ch1_Phrase2
        m_LoopEnd Snd_DreaminYou_Ch1_Loop5
        m_Call Snd_DreaminYou_Ch1_Phrase3
        m_LoopEnd Snd_DreaminYou_Ch1_Loop6
        m_LoopStart $05

Snd_DreaminYou_Ch1_Loop7:               ; $ACA1
        m_Call Snd_DreaminYou_Ch1_Phrase2
        m_LoopEnd Snd_DreaminYou_Ch1_Loop7
        .byte $12,$09, $15,$09, $18,$09, $1B,$09, $18,$13
        m_Call Snd_DreaminYou_Ch1_Phrase3
        m_Jump Snd_DreaminYou_Ch1_Repeat1

Snd_DreaminYou_Ch1_Phrase1:             ; $ACB7
        .byte $12,$09, $17,$09, $1A,$09, $1E,$09, $1A,$13
        m_Return

Snd_DreaminYou_Ch1_Phrase2:             ; $ACC2
        .byte $12,$09, $15,$09, $19,$09, $1C,$09, $19,$13
        m_Return

Snd_DreaminYou_Ch1_Phrase3:             ; $ACCD
        .byte $13,$09, $17,$09, $1A,$09, $1E,$09, $1A,$13, $13,$09, $17,$09, $1C,$09
        .byte $1F,$09, $1C,$13
        m_Return

Snd_DreaminYou_Ch2:                     ; $ACE2
        m_Vibrato0 $00

Snd_DreaminYou_Ch2_Repeat1:             ; $ACE4
        m_Call Snd_DreaminYou_Ch2_Phrase1
        m_Call Snd_DreaminYou_Ch2_Phrase1
        m_LoopStart $02

Snd_DreaminYou_Ch2_Loop2:               ; $ACEC
        m_Call Snd_DreaminYou_Ch2_Phrase1
        m_Call Snd_DreaminYou_Ch2_Phrase1
        .byte $0E,$13, $1E,$09, $54,$1D, $0F,$13, $1E,$09, $54,$1D
        m_LoopStart $03

Snd_DreaminYou_Ch2_Loop1:               ; $AD00
        m_Call Snd_DreaminYou_Ch2_Phrase2
        m_LoopEnd Snd_DreaminYou_Ch2_Loop1
        .byte $10,$13, $1F,$09, $54,$1D, $11,$13, $20,$09, $54,$1D, $12,$13, $21,$09
        .byte $54,$09, $11,$09, $54,$09, $10,$09, $54,$09, $15,$09, $54,$09, $09,$13
        m_LoopEnd Snd_DreaminYou_Ch2_Loop2
        m_LoopStart $02

Snd_DreaminYou_Ch2_Loop3:               ; $AD2B
        m_Call Snd_DreaminYou_Ch2_Phrase3
        .byte $17,$13, $23,$13, $54,$13
        m_Call Snd_DreaminYou_Ch2_Phrase3
        .byte $12,$13, $1E,$13, $54,$13, $10,$13, $1C,$13, $54,$13, $15,$13, $21,$13
        .byte $54,$13
        m_LoopEnd Snd_DreaminYou_Ch2_Loop3
        m_LoopStart $02

Snd_DreaminYou_Ch2_Loop4:               ; $AD4E
        .byte $0E,$13, $1A,$09, $54,$1D, $15,$13, $21,$09, $54,$1D
        m_LoopEnd Snd_DreaminYou_Ch2_Loop4
        .byte $0E,$13, $1A,$09, $54,$1D, $0F,$13, $1B,$09, $54,$1D, $10,$13, $1C,$09
        .byte $54,$1D, $15,$13, $21,$09, $54,$1D
        m_Jump Snd_DreaminYou_Ch2_Repeat1

Snd_DreaminYou_Ch2_Phrase1:             ; $AD78
        .byte $0E,$13, $1E,$09, $54,$1D, $15,$13, $1E,$09, $54,$1D
        m_Return

Snd_DreaminYou_Ch2_Phrase2:             ; $AD85
        .byte $10,$13, $1F,$09, $54,$1D, $17,$13, $1F,$09, $54,$1D
        m_Return

Snd_DreaminYou_Ch2_Phrase3:             ; $AD92
        .byte $14,$13, $20,$13, $54,$13, $13,$13, $1F,$13, $54,$13
        m_Return

Snd_DreaminYou_Ch3:                     ; $AD9F
        m_Envelope0 $00
        m_Envelope1 $01

Snd_DreaminYou_Ch3_Repeat1:             ; $ADA3
        .byte $02,$13, $01,$33, $01,$13
        m_Jump Snd_DreaminYou_Ch3_Repeat1

Snd_ThrobbinYou_Ch0:                    ; $ADAC
        m_Tempo $04
        m_Envelope0 $19
        m_Envelope1 $24
        m_Envelope2 $19
        m_Envelope3 $10
        m_Vibrato0 $00

Snd_ThrobbinYou_Ch0_Repeat1:            ; $ADB8
        m_Duty1
        m_Call Snd_ThrobbinYou_Ch0_Phrase1
        .byte $2B,$14, $2A,$14, $2B,$0D, $2D,$1B, $28,$1B, $2B,$14, $29,$14, $28,$06
        .byte $26,$06, $24,$1B, $26,$1B, $2B,$1F
        m_LoopStart $05

Snd_ThrobbinYou_Ch0_Loop1:              ; $ADD6
        .byte $2B,$7F
        m_LoopEnd Snd_ThrobbinYou_Ch0_Loop1
        .byte $2B,$71, $54,$0D
        m_Call Snd_ThrobbinYou_Ch0_Phrase1
        .byte $28,$1B, $29,$0D, $28,$0D, $2C,$14, $2D,$14, $2F,$0D, $30,$14, $2D,$14
        .byte $28,$0D, $24,$1B, $21,$0D, $24,$0D, $28,$14, $26,$14, $24,$0D, $21,$1B
        .byte $23,$1B, $24,$1B, $24,$7B, $24,$7B
        m_Duty3
        m_Call Snd_ThrobbinYou_Ch0_Phrase2
        .byte $1F,$23, $21,$23, $23,$23, $24,$3B, $1B,$3B, $1D,$34, $20,$34, $24,$2D
        .byte $22,$3B, $1A,$3B, $1B,$34, $1D,$34, $1F,$2D, $20,$3B, $1D,$3B, $1A,$34
        .byte $1B,$34, $1D,$2D, $1F,$3B, $20,$3B, $22,$34, $25,$34, $24,$2D, $27,$3B
        .byte $20,$3B, $2C,$3B, $2B,$3B, $29,$3B, $2B,$2D, $2C,$2D, $2E,$3B, $27,$3B
        .byte $24,$2D, $22,$2D, $21,$2D, $21,$3B, $21,$2D, $22,$2D, $24,$2D, $26,$2D
        .byte $26,$3B, $24,$26, $26,$26, $24,$3B, $23,$3B
        m_Jump Snd_ThrobbinYou_Ch0_Repeat1

Snd_ThrobbinYou_Ch0_Phrase1:            ; $AE6B
        m_Call Snd_ThrobbinYou_Ch0_Phrase3
        .byte $24,$54, $26,$4D
        m_Call Snd_ThrobbinYou_Ch0_Phrase3
        .byte $28,$54, $29,$4D
        m_Return

Snd_ThrobbinYou_Ch0_Phrase3:            ; $AE7A
        .byte $28,$1B, $1F,$1B, $24,$14, $2D,$14, $2B,$1B, $2B,$7B, $29,$46, $28,$46
        .byte $26,$54
        m_Return

Snd_ThrobbinYou_Ch0_Phrase2:            ; $AE8D
        .byte $18,$23, $1A,$23, $1C,$23, $1D,$23
        m_Return

Snd_ThrobbinYou_Ch1:                    ; $AE96
        m_Envelope0 $05
        m_Envelope1 $25
        m_Envelope2 $25
        m_Vibrato0 $00

Snd_ThrobbinYou_Ch1_Repeat1:            ; $AE9E
        m_Call Snd_ThrobbinYou_Ch1_Phrase1
        .byte $1F,$2D, $1F,$1B, $1E,$26, $1F,$26, $23,$37, $23,$1F, $24,$2D, $24,$1B
        .byte $23,$26, $24,$26, $28,$3B, $23,$3B, $26,$2D, $24,$2D, $23,$2D, $24,$2D
        .byte $1F,$3B, $21,$2D, $23,$2D, $24,$34, $24,$14, $23,$06, $21,$06, $1F,$3B
        .byte $1D,$3B
        m_Call Snd_ThrobbinYou_Ch1_Phrase1
        .byte $20,$3B, $1A,$3B, $23,$3B, $26,$3B, $28,$3B, $24,$0D, $1C,$0D, $21,$3B
        .byte $1C,$3B, $1D,$3B, $1D,$06, $1C,$06, $1D,$06, $1F,$06, $1C,$3B, $1A,$3B
        .byte $1D,$2D, $1C,$2D, $1A,$3B, $1C,$04, $1B,$04, $1C,$11, $18,$0A
        m_Transpose $0C
        m_Call Snd_ThrobbinYou_Ch0_Phrase2
        .byte $1F,$20
        m_LoopStart $02

Snd_ThrobbinYou_Ch1_Loop1:              ; $AF0D
        .byte $2B,$26, $24,$26, $27,$26, $20,$26
        m_LoopEnd Snd_ThrobbinYou_Ch1_Loop1
        .byte $24,$26, $1D,$26, $22,$26, $1A,$26, $29,$26, $22,$26, $24,$26, $1D,$26
        .byte $26,$26, $1F,$26, $22,$26, $1D,$26, $26,$26, $1F,$26, $22,$26, $1D,$26
        m_Call Snd_ThrobbinYou_Ch1_Phrase2
        m_Call Snd_ThrobbinYou_Ch1_Phrase2
        m_Call Snd_ThrobbinYou_Ch1_Phrase3
        m_Call Snd_ThrobbinYou_Ch1_Phrase3
        m_Transpose $00
        .byte $2E,$26, $29,$26, $2C,$26, $26,$26, $29,$26, $22,$26, $26,$26, $20,$26
        .byte $2E,$26, $25,$26, $2B,$26, $22,$26
        m_Transpose $0A
        m_Call Snd_ThrobbinYou_Ch1_Phrase2
        m_Transpose $11
        m_Call Snd_ThrobbinYou_Ch1_Phrase3
        m_Transpose $0A
        m_Call Snd_ThrobbinYou_Ch1_Phrase4
        m_Transpose $13
        m_Call Snd_ThrobbinYou_Ch1_Phrase3
        m_Call Snd_ThrobbinYou_Ch1_Phrase3
        m_Transpose $00
        .byte $35,$26, $2C,$26, $30,$26, $29,$26, $35,$26, $2C,$26, $30,$26, $35,$26
        m_Transpose $05
        m_Call Snd_ThrobbinYou_Ch1_Phrase5
        m_Call Snd_ThrobbinYou_Ch1_Phrase5
        m_Transpose $0C
        m_Call Snd_ThrobbinYou_Ch1_Phrase2
        m_Transpose $00
        m_Call Snd_ThrobbinYou_Ch1_Phrase4
        m_Call Snd_ThrobbinYou_Ch1_Phrase5
        .byte $29,$26, $24,$26, $27,$26, $21,$26, $29,$26, $24,$26, $27,$26, $21,$26
        m_Call Snd_ThrobbinYou_Ch1_Phrase5
        .byte $2C,$26, $26,$26, $29,$26, $22,$26, $2C,$26, $26,$26, $29,$26, $22,$26
        .byte $2B,$26, $24,$26, $26,$26, $2B,$26, $2F,$26, $32,$26, $37,$26, $3B,$26
        m_Jump Snd_ThrobbinYou_Ch1_Repeat1

Snd_ThrobbinYou_Ch1_Phrase1:            ; $AFD2
        m_LoopStart $02

Snd_ThrobbinYou_Ch1_Loop2:              ; $AFD4
        m_Duty3
        .byte $1C,$26, $1F,$26, $24,$4D, $13,$26, $17,$26, $1C,$4D, $17,$26, $18,$26
        .byte $1F,$4D, $18,$26, $1C,$26, $23,$4D, $1A,$26, $21,$26, $24,$4D, $11,$26
        .byte $15,$26, $1A,$4D, $15,$26, $18,$26, $1D,$4D, $1A,$26, $1D,$26, $21,$4D
        m_LoopEnd Snd_ThrobbinYou_Ch1_Loop2
        m_Return

Snd_ThrobbinYou_Ch1_Phrase2:            ; $B009
        .byte $27,$26, $1F,$26, $22,$26, $1B,$26
        m_Return

Snd_ThrobbinYou_Ch1_Phrase3:            ; $B012
        .byte $24,$26, $1B,$26, $20,$26, $18,$26
        m_Return

Snd_ThrobbinYou_Ch1_Phrase4:            ; $B01B
        .byte $2E,$26, $27,$26, $2B,$26, $22,$26
        m_Return

Snd_ThrobbinYou_Ch1_Phrase5:            ; $B024
        .byte $2D,$26, $24,$26, $27,$26, $21,$26
        m_Return

Snd_ThrobbinYou_Ch2:                    ; $B02D
        m_Vibrato0 $00

Snd_ThrobbinYou_Ch2_Repeat1:            ; $B02F
        m_Call Snd_ThrobbinYou_Ch2_Phrase1
        m_Transpose $03
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $02
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        .byte $11,$0D, $1D,$06, $11,$06, $0F,$06, $1B,$06, $0F,$0D
        m_Transpose $F8
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $FD
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $02
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $FB
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Call Snd_ThrobbinYou_Ch2_Phrase1
        m_Call Snd_ThrobbinYou_Ch2_Phrase3
        .byte $11,$0D, $1D,$06, $54,$06, $1B,$06, $0F,$05, $54,$00, $0F,$06, $1B,$06
        .byte $0E,$06, $1A,$06, $11,$06, $14,$06, $0E,$0D, $1A,$03, $54,$02, $1A,$06
        m_Transpose $02
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $FB
        m_Call Snd_ThrobbinYou_Ch2_Phrase3
        m_Transpose $00
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Call Snd_ThrobbinYou_Ch2_Phrase3
        m_Transpose $FC
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $02
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $FB
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $00
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $F9
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $FE
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        .byte $11,$09, $54,$03, $1D,$0D, $18,$0D, $24,$03, $54,$02, $24,$06, $1B,$0D
        .byte $27,$06, $54,$06, $1B,$0D, $27,$03, $54,$02, $27,$06
        m_Transpose $00
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $FF
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $FE
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $00
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $F9
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Call Snd_ThrobbinYou_Ch2_Phrase3
        m_Transpose $FE
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $FB
        m_Call Snd_ThrobbinYou_Ch2_Phrase3
        m_Jump Snd_ThrobbinYou_Ch2_Repeat1

Snd_ThrobbinYou_Ch2_Phrase1:            ; $B0F7
        m_LoopStart $02

Snd_ThrobbinYou_Ch2_Loop1:              ; $B0F9
        m_Transpose $00
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        .byte $18,$06, $24,$06, $1D,$06, $1F,$06, $18,$0D, $24,$03, $54,$02, $24,$06
        m_Transpose $02
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Transpose $FB
        m_Call Snd_ThrobbinYou_Ch2_Phrase3
        m_LoopEnd Snd_ThrobbinYou_Ch2_Loop1
        m_Transpose $04
        m_Call Snd_ThrobbinYou_Ch2_Phrase2
        m_Return

Snd_ThrobbinYou_Ch2_Phrase2:            ; $B121
        .byte $18,$0D, $24,$06, $54,$06, $18,$0D, $24,$03, $54,$02, $24,$06
        m_Return

Snd_ThrobbinYou_Ch2_Phrase3:            ; $B130
        .byte $18,$06, $24,$06, $22,$06, $1F,$06, $18,$0D, $24,$03, $54,$02, $24,$06
        m_Return

Snd_ThrobbinYou_Ch3:                    ; $B141
        m_Envelope0 $00

Snd_ThrobbinYou_Ch3_Repeat1:            ; $B143
        .byte $01,$0D, $02,$0D, $09,$0D, $01,$06, $02,$06, $01,$06, $03,$06, $0E,$06
        .byte $01,$06, $09,$0D, $02,$06, $01,$06
        m_Jump Snd_ThrobbinYou_Ch3_Repeat1

Snd_ThrobbinYou_Ch4:                    ; $B15E
        m_Call Snd_ThrobbinYou_Ch4_Phrase1
        .byte $00,$0D, $00,$0D, $04,$1B, $00,$1B, $04,$0D, $08,$06, $08,$06
        m_Call Snd_ThrobbinYou_Ch4_Phrase1
        .byte $00,$0D, $00,$0D, $04,$1B, $00,$0D, $08,$0D, $04,$06, $08,$06, $08,$06
        .byte $08,$06
        m_Call Snd_ThrobbinYou_Ch4_Phrase1
        .byte $00,$0D, $00,$0D, $08,$1B, $00,$0D, $04,$06, $08,$06, $00,$06, $08,$06
        .byte $08,$06, $08,$06
        m_Jump Snd_ThrobbinYou_Ch4

Snd_ThrobbinYou_Ch4_Phrase1:            ; $B19E
        m_LoopStart $07

Snd_ThrobbinYou_Ch4_Loop1:              ; $B1A0
        .byte $00,$0D, $00,$0D, $04,$1B, $00,$14, $00,$06, $04,$0D, $00,$0D
        m_LoopEnd Snd_ThrobbinYou_Ch4_Loop1
        m_Return

Snd_None_Ch0:                           ; $B1B2
        m_End

Snd_Jetter_Ch2_Phrase1:                 ; $B1B3
        m_LoopStart $04

Snd_Jetter_Ch2_Loop4:                   ; $B1B5
        .byte $54,$13
        m_LoopEnd Snd_Jetter_Ch2_Loop4
        m_Return

Snd_Jetter_Ch4_Phrase6:                 ; $B1BB
        m_LoopStart $06

Snd_Jetter_Ch4_Loop15:                  ; $B1BD
        .byte $54,$13
        m_LoopEnd Snd_Jetter_Ch4_Loop15
        m_Return

Snd_Recca_Ch3_Phrase1:                  ; $B1C3
        m_LoopStart $10

Snd_Recca_Ch3_Loop1:                    ; $B1C5
        .byte $54,$13
        m_LoopEnd Snd_Recca_Ch3_Loop1
        m_Return

Snd_Jetter_Ch0_Phrase1:                 ; $B1CB
        m_LoopStart $20

Snd_Jetter_Ch0_Loop9:                   ; $B1CD
        .byte $54,$13
        m_LoopEnd Snd_Jetter_Ch0_Loop9
        m_Return

Snd_BossClear_Ch0:                      ; $B1D3
        m_Tempo $04
        m_Envelope0 $0A
        m_Vibrato0 $00
        m_Duty2
        .byte $54,$1F
        m_Transpose $FA
        m_Call Snd_BossClear_Ch0_Phrase1
        m_Transpose $F4
        m_Call Snd_BossClear_Ch0_Phrase1
        m_Transpose $EE
        m_Call Snd_BossClear_Ch0_Phrase1
        m_End

Snd_BossClear_Ch0_Phrase1:              ; $B1EC
        .byte $2B,$01, $2A,$01, $29,$01, $28,$01, $27,$01, $26,$01, $25,$01, $24,$01
        .byte $23,$01, $22,$01, $21,$01, $20,$01
        m_Return

Snd_BossClear_Ch1:                      ; $B205
        m_Envelope0 $08
        m_Envelope1 $09
        m_Vibrato0 $00
        m_Duty2
        .byte $54,$09
        m_LoopStart $14

Snd_BossClear_Ch1_Loop1:                ; $B210
        .byte $0C,$02, $0D,$02
        m_LoopEnd Snd_BossClear_Ch1_Loop1
        m_LoopStart $0A

Snd_BossClear_Ch1_Loop2:                ; $B219
        .byte $0C,$22, $0D,$22
        m_LoopEnd Snd_BossClear_Ch1_Loop2
        m_End

Snd_BossClear_Ch2:                      ; $B221
        m_Vibrato0 $00
        .byte $54,$09
        m_LoopStart $17

Snd_BossClear_Ch2_Loop1:                ; $B227
        .byte $15,$02, $16,$02
        m_LoopEnd Snd_BossClear_Ch2_Loop1
        m_Transpose $E9
        m_Call Snd_BossClear_Ch0_Phrase1
        m_End

Snd_BossClear_Ch3:                      ; $B234
        m_Envelope0 $08
        m_Envelope1 $09
        m_Envelope2 $0A
        m_Call Snd_BossClear_Ch3_Phrase1
        m_Call Snd_BossClear_Ch3_Phrase2
        m_LoopStart $0F

Snd_BossClear_Ch3_Loop1:                ; $B242
        m_Call Snd_BossClear_Ch3_Phrase3
        m_LoopEnd Snd_BossClear_Ch3_Loop1
        m_Call Snd_BossClear_Ch3_Phrase4

; no reader found: $B24B-$B253
; Notes after a call that never comes back: the phrase it calls ends the stream.
        .byte $80,$08, $80,$0D, $80,$10, $80,$15
        m_End

Snd_Pause_Ch0:                          ; $B254
        m_Tempo $06
        m_Envelope0 $0E
        m_Envelope1 $0F
        m_Vibrato0 $00
        m_Duty1
        .byte $30,$05, $2B,$05, $29,$05, $24,$3F
        m_End

Snd_Pause_Ch1:                          ; $B266
        m_Envelope0 $0E
        m_Vibrato0 $00
        m_Duty3
        .byte $3C,$08, $37,$05, $35,$05, $1D,$1D
        m_End

Snd_Pause_Ch2:                          ; $B274
        m_Vibrato0 $00
        .byte $18,$1F
        m_End

Snd_Cursor_Ch2:                         ; $B279
        m_Tempo $05
        m_Vibrato0 $00
        .byte $43,$00, $44,$00, $43,$00
        m_End

Snd_Cursor_Ch1:                         ; $B284
        m_Envelope0 $05
        m_Envelope1 $10
        m_Envelope2 $11
        m_Vibrato0 $00
        .byte $43,$05, $44,$25, $43,$45
        m_End

Snd_Speed_Ch0:                          ; $B293
        m_Tempo $07
        m_Envelope0 $0E
        m_Envelope1 $0A
        m_Envelope2 $0F
        m_Vibrato0 $01
        m_Duty3
        .byte $28,$03
        m_Call Snd_Speed_Ch0_Phrase1
        .byte $34,$23, $36,$23, $38,$49
        m_End

Snd_Speed_Ch0_Phrase1:                  ; $B2AA
        .byte $2A,$23, $2C,$23, $2E,$23, $30,$23, $32,$23
        m_Return

Snd_Speed_Ch1:                          ; $B2B5
        m_Envelope0 $0F
        m_Envelope1 $05
        m_Vibrato0 $01
        m_Vibrato1 $00
        m_Duty1
        .byte $54,$00
        m_Transpose $0C
        .byte $28,$23
        m_Call Snd_Speed_Ch0_Phrase1
        .byte $32,$A2, $35,$A2, $32,$A2, $35,$A2, $32,$1F
        m_End

Snd_Speed_Ch2:                          ; $B2D2
        m_Vibrato0 $01
        .byte $52,$1F
        m_End

Snd_Intro_Ch0:                          ; $B2D7
        m_Tempo $02
        m_Envelope0 $03
        m_Envelope1 $05
        m_Envelope2 $10
        m_Envelope3 $11
        m_Vibrato0 $02
        m_Vibrato1 $00
        m_Duty1
        m_Call Snd_Intro_Ch0_Phrase1
        m_Transpose $0C
        m_Call Snd_Intro_Ch0_Phrase1
        m_Transpose $1F
        .byte $0B,$8F
        m_Call Snd_Intro_Ch0_Phrase2
        m_Call Snd_Intro_Ch0_Phrase3

Snd_Intro_Ch0_Phrase1:                  ; $B2F8
        .byte $10,$42, $12,$42, $14,$42, $16,$42, $18,$42, $1A,$42
        m_Return

Snd_Intro_Ch1:                          ; $B305
        m_Envelope0 $0A
        m_Envelope1 $03
        m_Envelope2 $05
        m_Envelope3 $11
        m_Vibrato0 $01
        m_Vibrato1 $00
        m_Duty3
        m_Transpose $FF
        m_Call Snd_Intro_Ch0_Phrase1
        m_Transpose $0B
        m_Call Snd_Intro_Ch0_Phrase1
        m_Transpose $00
        .byte $0B,$AF
        m_Transpose $09
        m_Call Snd_Intro_Ch0_Phrase2
        m_Transpose $1E

Snd_Intro_Ch0_Phrase3:                  ; $B327
        m_LoopStart $1A

Snd_Intro_Ch0_Loop1:                    ; $B329
        .byte $1C,$E1
        m_LoopEnd Snd_Intro_Ch0_Loop1
        .byte $1C,$F1
        m_End

Snd_Intro_Ch0_Phrase2:                  ; $B331
        .byte $0C,$02, $0E,$02, $10,$22, $12,$22, $14,$42, $16,$42, $18,$62, $1A,$62
        m_Return

Snd_Intro_Ch3:                          ; $B342
        m_Envelope0 $0C
        m_Envelope1 $05
        m_Envelope2 $0A
        m_Envelope3 $08
        m_LoopStart $0C

Snd_Intro_Ch3_Loop1:                    ; $B34C
        .byte $0C,$20, $0B,$20
        m_LoopEnd Snd_Intro_Ch3_Loop1
        m_LoopStart $06

Snd_Intro_Ch3_Loop2:                    ; $B355
        .byte $0C,$40, $0D,$20
        m_LoopEnd Snd_Intro_Ch3_Loop2
        m_LoopStart $08

Snd_Intro_Ch3_Loop3:                    ; $B35E
        .byte $0F,$40, $0E,$40
        m_LoopEnd Snd_Intro_Ch3_Loop3
        m_LoopStart $05

Snd_Intro_Ch3_Loop4:                    ; $B367
        .byte $0F,$40, $0E,$60
        m_LoopEnd Snd_Intro_Ch3_Loop4
        .byte $0F,$00, $0E,$00, $0D,$62, $0C,$62, $0B,$62, $0A,$42, $09,$42, $08,$42
        .byte $07,$22
        m_LoopStart $0E

Snd_Intro_Ch3_Loop5:                    ; $B382
        .byte $06,$20, $04,$20, $03,$20
        m_LoopEnd Snd_Intro_Ch3_Loop5
        .byte $02,$35
        m_End

Snd_TimeWarning_Ch2:                    ; $B38E
        m_Tempo $04
        m_Vibrato0 $00
        m_LoopStart $11

Snd_TimeWarning_Ch2_Loop1:              ; $B394
        m_Call Snd_TimeWarning_Ch2_Phrase1
        m_LoopEnd Snd_TimeWarning_Ch2_Loop1
        m_Tempo $05
        m_Transpose $05
        m_LoopStart $15

Snd_TimeWarning_Ch2_Loop2:              ; $B3A0
        m_Call Snd_TimeWarning_Ch2_Phrase1
        m_LoopEnd Snd_TimeWarning_Ch2_Loop2
        m_Tempo $06
        m_Transpose $0A
        m_LoopStart $0C

Snd_TimeWarning_Ch2_Loop3:              ; $B3AC
        m_Call Snd_TimeWarning_Ch2_Phrase1
        m_LoopEnd Snd_TimeWarning_Ch2_Loop3
        m_Tempo $07
        m_Transpose $0F
        m_LoopStart $10

Snd_TimeWarning_Ch2_Loop4:              ; $B3B8
        m_Call Snd_TimeWarning_Ch2_Phrase1
        m_LoopEnd Snd_TimeWarning_Ch2_Loop4
        m_End

Snd_TimeWarning_Ch2_Phrase1:            ; $B3BF
        .byte $23,$02, $24,$02, $25,$02, $26,$02, $27,$02, $28,$02, $29,$02, $2A,$02
        .byte $54,$0B
        m_Return

Snd_ItemPoints_Ch1:                     ; $B3D2
        m_Tempo $05
        m_Envelope0 $08
        m_Envelope1 $09
        m_Envelope2 $0A
        m_Vibrato0 $00
        m_Duty3
        m_Call Snd_ItemPoints_Ch1_Phrase1
        .byte $2F,$22, $2B,$22, $2F,$42, $2B,$42
        m_End

Snd_ItemPoints_Ch1_Phrase1:             ; $B3E9
        .byte $24,$03, $29,$03, $2D,$03, $30,$02, $2F,$02, $2B,$02
        m_Return

; no reader found: $B3F6-$B3F6
; A spare end mark.
        .byte $FF

Snd_ItemPoints_Ch2:                     ; $B3F7
        m_Vibrato0 $00
        m_Transpose $0C
        .byte $1A,$02, $26,$03
        m_Call Snd_ItemPoints_Ch1_Phrase1
        m_End

Snd_ItemWeapon_Ch1:                     ; $B403
        m_Tempo $03
        m_Envelope0 $08
        m_Envelope1 $07
        m_Vibrato0 $00
        m_Duty2
        .byte $43,$01
        m_Duty0
        .byte $42,$21
        m_Duty2
        .byte $43,$01, $21,$01, $2D,$01, $39,$01
        m_LoopStart $03

Snd_ItemWeapon_Ch1_Loop1:               ; $B41C
        .byte $45,$01, $51,$01
        m_LoopEnd Snd_ItemWeapon_Ch1_Loop1
        m_End

Snd_ItemWeapon_Ch2:                     ; $B424
        m_Vibrato0 $00
        .byte $53,$00, $54,$02, $53,$00, $54,$01, $39,$01, $45,$01, $51,$01
        m_End

Snd_WreckSmall_Ch1:                     ; $B435
        m_Tempo $04
        m_Envelope0 $12
        m_Vibrato0 $00
        m_Duty0
        m_Call Snd_WreckSmall_Ch1_Phrase1
        m_Transpose $04
        m_Call Snd_WreckSmall_Ch1_Phrase1
        m_Transpose $0F
        m_Call Snd_WreckSmall_Ch1_Phrase1
        m_End

Snd_WreckSmall_Ch1_Phrase1:             ; $B44A
        .byte $1B,$00, $18,$00, $15,$00, $12,$00, $0F,$00
        m_Return

Snd_WreckSmall_Ch3:                     ; $B455
        m_Envelope0 $09
        m_Envelope1 $0A
        m_Envelope2 $05
        m_Envelope3 $10
        m_Call Snd_ExplosionSmall_Ch3_Phrase1
        .byte $0E,$01, $0F,$01, $0E,$20, $0D,$20, $0C,$40, $0B,$40, $0C,$40, $0D,$40
        .byte $0E,$41, $0D,$41, $0C,$41, $0D,$41, $0C,$41, $0D,$62, $0E,$62
        m_End

Snd_ExplosionSmall_Ch3_Phrase1:         ; $B47F
        .byte $09,$00, $0A,$00, $0B,$00, $0C,$00, $0D,$00
        m_Return

Snd_ExplosionSmall_Ch3:                 ; $B48A
        m_Tempo $04
        m_Envelope0 $09
        m_Envelope1 $0A
        m_Call Snd_ExplosionSmall_Ch3_Phrase1
        .byte $0E,$00, $0F,$22
        m_End

Snd_ExplosionBig_Ch3:                   ; $B498
        m_Tempo $04
        m_Envelope0 $08
        m_Envelope1 $09
        m_Envelope2 $0A
        m_Call Snd_BossClear_Ch3_Phrase2
        m_LoopStart $05

Snd_ExplosionBig_Ch3_Loop1:             ; $B4A5
        m_Call Snd_BossClear_Ch3_Phrase3
        m_LoopEnd Snd_ExplosionBig_Ch3_Loop1
        m_Tempo $03

Snd_BossClear_Ch3_Phrase4:              ; $B4AD
        .byte $0F,$01, $0E,$20, $0D,$20, $0C,$40, $0B,$40, $0F,$3F, $0F,$5F
        m_End

Snd_BossClear_Ch3_Phrase2:              ; $B4BC
        .byte $0A,$02, $09,$00, $08,$00, $07,$00, $06,$00
        m_Return

Snd_BossClear_Ch3_Phrase3:              ; $B4C7
        .byte $09,$01, $0A,$01, $0B,$00, $0C,$00, $0D,$01, $0E,$01
        m_Return

Snd_ShipLost_Ch1:                       ; $B4D4
        m_Tempo $03
        m_Envelope0 $12
        m_Envelope1 $03
        m_Envelope2 $10
        m_Envelope3 $11
        m_Vibrato0 $00
        m_Duty1
        .byte $24,$01, $26,$01, $28,$01, $2A,$01, $2C,$01, $22,$01, $24,$21, $26,$21
        .byte $28,$21, $2A,$21, $2C,$21, $22,$21, $24,$41, $26,$41, $28,$41, $2A,$61
        .byte $2C,$61
        m_End

Snd_ShipLost_Ch2:                       ; $B504
        m_Vibrato0 $00
        m_Transpose $F3
        m_Call Snd_BossClear_Ch0_Phrase1
        m_End

Snd_ShipLost_Ch3:                       ; $B50C
        m_Envelope0 $08
        m_Envelope1 $08
        m_Envelope2 $0A
        .byte $08,$00, $09,$00, $0A,$00, $0B,$00, $0C,$00
        m_LoopStart $03

Snd_ShipLost_Ch3_Loop1:                 ; $B51E
        .byte $0D,$00, $0E,$00
        m_LoopEnd Snd_ShipLost_Ch3_Loop1
        .byte $0F,$01, $0D,$01, $0B,$01, $09,$01, $08,$01, $07,$01, $06,$21, $07,$21
        .byte $06,$41, $05,$41, $04,$40, $03,$40, $02,$40
        m_End

Snd_FiveWay_Ch1:                        ; $B540
        m_Tempo $03
        m_Envelope0 $13
        m_Envelope1 $0A
        m_Envelope2 $05
        m_Envelope3 $11
        m_Vibrato0 $01

Snd_Homing_Ch1_Phrase1:                 ; $B54C
        m_Duty1
        .byte $2A,$20, $2C,$00, $2E,$00, $30,$20, $2A,$40, $2C,$20, $2E,$20, $30,$40
        .byte $32,$40, $32,$61
        m_End

Snd_Laser_Ch1:                          ; $B562
        m_Tempo $03
        m_Envelope0 $08
        m_Envelope1 $09
        m_Envelope2 $03
        m_Envelope3 $11
        m_Vibrato0 $00
        m_Duty1
        .byte $46,$60, $46,$40, $46,$21, $46,$05, $46,$22, $46,$42, $46,$62
        m_End

Snd_Beam_Ch1:                           ; $B57E
        m_Tempo $04
        m_Envelope0 $08
        m_Envelope1 $09
        m_Envelope2 $0D
        m_Envelope3 $11
        m_Vibrato0 $00
        m_Duty2
        .byte $3F,$00, $40,$20, $3F,$00, $3F,$21, $54,$00, $3F,$41, $3F,$61
        m_End

Snd_Homing_Ch1:                         ; $B59A
        m_Tempo $03
        m_Envelope0 $08
        m_Envelope1 $09
        m_Envelope2 $0D
        m_Envelope3 $11
        m_Vibrato0 $00
        m_Transpose $E6
        m_Call Snd_Homing_Ch1_Phrase1

Snd_BossBeam_Ch1:                       ; $B5AB
        m_Tempo $06
        m_Envelope0 $08
        m_Envelope1 $09
        m_Envelope2 $0D
        m_Envelope3 $11
        m_Vibrato0 $00
        m_Duty1
        .byte $3B,$00, $3C,$00, $3B,$01, $3C,$21, $3B,$22, $3C,$42, $3B,$62
        m_End

Snd_Vulcan_Ch1:                         ; $B5C7
        m_Tempo $03
        m_Envelope0 $14
        m_Envelope1 $12
        m_Envelope2 $03
        m_Envelope3 $11
        m_Vibrato0 $00
        m_Duty0
        .byte $29,$00, $2A,$40, $27,$20, $2A,$40, $25,$40, $23,$60, $21,$60, $1F,$60
        .byte $1D,$60
        m_End

Snd_Bomb_Ch3:                           ; $B5E7
        m_Tempo $04
        m_Envelope0 $08
        m_Envelope1 $09
        m_Envelope2 $0A
        m_Envelope3 $05
        .byte $54,$06
        m_Call Snd_BossClear_Ch3_Phrase1
        m_LoopStart $1E

Snd_Bomb_Ch3_Loop1:                     ; $B5F8
        .byte $0F,$01, $0E,$01
        m_LoopEnd Snd_Bomb_Ch3_Loop1
        .byte $0F,$21, $0E,$41, $0F,$7F
        m_End

Snd_BossClear_Ch3_Phrase1:              ; $B606
        .byte $08,$00, $05,$01, $07,$01, $09,$21
        m_Return

Snd_OneUp_Ch1:                          ; $B60F
        m_Tempo $05
        m_Envelope0 $08
        m_Envelope1 $09
        m_Envelope2 $0A
        m_Vibrato0 $00
        m_Duty3
        m_Call Snd_OneUp_Ch1_Phrase1
        .byte $31,$42, $34,$22, $34,$42, $3B,$24, $3B,$44
        m_End

Snd_OneUp_Ch1_Phrase1:                  ; $B628
        .byte $30,$02, $30,$42, $2F,$02, $2F,$42, $2B,$02, $2B,$42, $2D,$02, $2D,$42
        .byte $31,$22
        m_Return

Snd_OneUp_Ch2:                          ; $B63B
        m_Vibrato0 $00
        m_Transpose $0C
        .byte $54,$04
        m_Call Snd_OneUp_Ch1_Phrase1
        .byte $45,$01, $54,$04, $45,$02
        m_End

Snd_Unused2_Ch1:                        ; $B64B
        m_Tempo $03
        m_Envelope0 $0D
        m_Vibrato0 $06
        m_Duty2
        .byte $30,$02, $3C,$1F
        m_End

Snd_Unused1_Ch0:                        ; $B657
        m_Tempo $02
        m_Envelope0 $18
        m_Vibrato0 $00
        m_Duty1
        .byte $2B,$0E, $28,$15
        m_End

Snd_Unused1_Ch1:                        ; $B663
        m_Envelope0 $17
        m_Vibrato0 $00
        m_Duty3
        .byte $23,$0E, $1F,$13
        m_End

Snd_Unused1_Ch2:                        ; $B66D
        m_Vibrato0 $00
        m_Transpose $F1
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Call Snd_Jetter_Ch1_Phrase3
        .byte $54,$04
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Call Snd_Jetter_Ch1_Phrase3
        m_End

Snd_Unused1_Ch3:                        ; $B680
        m_Envelope0 $00
        .byte $0A,$0E, $0A,$0E
        m_End

Snd_Unused1_Ch4:                        ; $B687
        .byte $10,$01, $1C,$0C, $00,$01, $24,$1F
        m_End

; no reader found: $B690-$BFFF
; No data in here was recognised: most likely the bank was never filled up to its end. See
; docs/LEFTOVERS.md.
        .incbin "bank07/Unused_B690.bin"
