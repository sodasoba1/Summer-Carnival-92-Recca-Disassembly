; Bank 6: Sound headers and streams, part 1
; bank 6, $8000-$9FFF

; Five stream pointers per sound, 0 = channel unused. In channel order.
Sound_Headers:                          ; $8000
        .addr Snd_None_Ch0, Snd_None_Ch0, Snd_None_Ch0, Snd_None_Ch0, Snd_None_Ch0 ; $00
        .addr Snd_Ad2302_Ch0, Snd_Ad2302_Ch1, Snd_Ad2302_Ch2, Snd_None_Ch0, Snd_None_Ch0 ; $01
        .addr Snd_Recca_Ch0, Snd_Recca_Ch1, Snd_Recca_Ch2, Snd_Recca_Ch3, Snd_Recca_Ch4 ; $02
        .addr Snd_Jetter_Ch0, Snd_Jetter_Ch1, Snd_Jetter_Ch2, Snd_Jetter_Ch3, Snd_Jetter_Ch4 ; $03
        .addr Snd_Mom_Ch0, Snd_Mom_Ch1, Snd_Mom_Ch2, Snd_Mom_Ch3, Snd_Mom_Ch4 ; $04
        .addr Snd_Hyde_Ch0, Snd_Hyde_Ch1, Snd_Hyde_Ch2, Snd_Hyde_Ch3, Snd_Hyde_Ch4 ; $05
        .addr Snd_Heiner_Ch0, Snd_Heiner_Ch1, Snd_Heiner_Ch2, Snd_Heiner_Ch3, Snd_Heiner_Ch4 ; $06
        .addr Snd_Elm39_Ch0, Snd_Elm39_Ch1, Snd_Elm39_Ch2, Snd_Elm39_Ch3, Snd_Elm39_Ch4 ; $07
        .addr Snd_Gelgoog_Ch0, Snd_Gelgoog_Ch1, Snd_Gelgoog_Ch2, Snd_Gelgoog_Ch3, Snd_Gelgoog_Ch4 ; $08
        .addr Snd_Tera_Ch0, Snd_Tera_Ch1, Snd_Tera_Ch2, Snd_Tera_Ch3, Snd_Tera_Ch4 ; $09
        .addr Snd_Deepspace_Ch0, Snd_Deepspace_Ch1, Snd_Deepspace_Ch2, Snd_Deepspace_Ch3, Snd_Deepspace_Ch4 ; $0A
        .addr Snd_Crisis_Ch0, Snd_Crisis_Ch1, Snd_Crisis_Ch2, Snd_Crisis_Ch3, Snd_Crisis_Ch4 ; $0B
        .addr Snd_Botsune_Ch0, Snd_Botsune_Ch1, Snd_Botsune_Ch2, Snd_Botsune_Ch3, Snd_Botsune_Ch4 ; $0C
        .addr Snd_DeathTroy_Ch0, Snd_DeathTroy_Ch1, Snd_DeathTroy_Ch2, Snd_DeathTroy_Ch3, Snd_DeathTroy_Ch4 ; $0D
        .addr Snd_Over_Ch0, Snd_Over_Ch1, Snd_Over_Ch2, Snd_Over_Ch3, Snd_Over_Ch4 ; $0E
        .addr Snd_Dad_Ch0, Snd_Dad_Ch1, Snd_Dad_Ch2, Snd_Dad_Ch3, Snd_Dad_Ch4 ; $0F
        .addr Snd_LovinYou_Ch0, Snd_LovinYou_Ch1, Snd_LovinYou_Ch2, Snd_LovinYou_Ch3, Snd_None_Ch0 ; $10
        .addr Snd_DreaminYou_Ch0, Snd_DreaminYou_Ch1, Snd_DreaminYou_Ch2, Snd_DreaminYou_Ch3, Snd_None_Ch0 ; $11
        .addr Snd_BossClear_Ch0, Snd_BossClear_Ch1, Snd_BossClear_Ch2, Snd_BossClear_Ch3, Snd_None_Ch0 ; $12
        .addr Snd_Pause_Ch0, Snd_Pause_Ch1, Snd_Pause_Ch2, Snd_None_Ch0, Snd_None_Ch0 ; $13
        .addr Snd_Intro_Ch0, Snd_Intro_Ch1, Snd_None_Ch0, Snd_Intro_Ch3, Snd_None_Ch0 ; $14
        .addr 0, Snd_Cursor_Ch1, Snd_Cursor_Ch2, 0, 0 ; $15
        .addr Snd_Speed_Ch0, Snd_Speed_Ch1, Snd_Speed_Ch2, 0, 0 ; $16
        .addr 0, Snd_Vulcan_Ch1, 0, 0, 0 ; $17
        .addr 0, Snd_Laser_Ch1, 0, 0, 0 ; $18
        .addr 0, Snd_Homing_Ch1, 0, 0, 0 ; $19
        .addr 0, Snd_Beam_Ch1, 0, 0, 0  ; $1A
        .addr 0, Snd_FiveWay_Ch1, 0, 0, 0 ; $1B
        .addr 0, 0, 0, Snd_Bomb_Ch3, 0  ; $1C
        .addr 0, Snd_ShipLost_Ch1, Snd_ShipLost_Ch2, Snd_ShipLost_Ch3, 0 ; $1D
        .addr 0, Snd_ItemPoints_Ch1, Snd_ItemPoints_Ch2, 0, 0 ; $1E
        .addr 0, Snd_ItemWeapon_Ch1, Snd_ItemWeapon_Ch2, 0, 0 ; $1F
        .addr 0, 0, 0, Snd_ExplosionSmall_Ch3, 0 ; $20
        .addr 0, Snd_WreckSmall_Ch1, 0, Snd_WreckSmall_Ch3, 0 ; $21
        .addr 0, Snd_BossBeam_Ch1, 0, 0, 0 ; $22
        .addr 0, 0, 0, Snd_ExplosionBig_Ch3, 0 ; $23
        .addr 0, 0, Snd_TimeWarning_Ch2, 0, 0 ; $24
        .addr 0, Snd_OneUp_Ch1, Snd_OneUp_Ch2, 0, 0 ; $25
        .addr Snd_Unused1_Ch0, Snd_Unused1_Ch1, Snd_Unused1_Ch2, Snd_Unused1_Ch3, Snd_Unused1_Ch4 ; $26
        .addr 0, Snd_Unused2_Ch1, 0, 0, 0 ; $27
        .addr Snd_ThrobbinYou_Ch0, Snd_ThrobbinYou_Ch1, Snd_ThrobbinYou_Ch2, Snd_ThrobbinYou_Ch3, Snd_ThrobbinYou_Ch4 ; $28

Snd_Ad2302_Ch0:                         ; $819A
        m_Tempo $01
        m_Envelope0 $04
        m_Envelope1 $0B
        m_Vibrato0 $00
        m_Duty2

Snd_Ad2302_Ch0_Repeat1:                 ; $81A3
        .byte $2A,$0F, $2A,$23, $2A,$23, $2F,$25, $2D,$25, $2A,$1F, $54,$03, $28,$0F
        .byte $28,$23, $28,$23, $2A,$25, $28,$25, $25,$1F, $54,$03, $26,$17, $24,$25
        .byte $2B,$25, $24,$11, $22,$25, $21,$25, $22,$25, $28,$17, $26,$25, $2D,$25
        .byte $2B,$1F, $54,$03, $2A,$17, $28,$25, $2F,$25, $2D,$11, $2B,$25, $2A,$25
        .byte $28,$25
        m_Jump Snd_Ad2302_Ch0_Repeat1

Snd_Ad2302_Ch1:                         ; $81E8
        m_Envelope0 $04
        m_Envelope1 $0B
        m_Vibrato0 $00
        m_Duty1

Snd_Ad2302_Ch1_Repeat1:                 ; $81EF
        .byte $27,$17, $28,$0B, $25,$17, $23,$0B, $21,$17, $23,$25, $21,$25, $1E,$17
        .byte $1F,$0B, $21,$1F, $54,$03, $1F,$1F, $54,$03, $21,$1F, $54,$03, $26,$11
        .byte $24,$25, $23,$25, $24,$25, $23,$1F, $54,$03, $28,$1F, $54,$03
        m_Jump Snd_Ad2302_Ch1_Repeat1

Snd_Ad2302_Ch2:                         ; $8220
        m_Vibrato0 $00

Snd_Ad2302_Ch2_Repeat1:                 ; $8222
        .byte $17,$14, $54,$02, $18,$0B, $0F,$14, $54,$02, $0E,$0B, $12,$14, $54,$02
        .byte $13,$0B, $14,$14, $54,$02, $10,$0B, $16,$14, $54,$02, $0A,$0B, $15,$14
        .byte $54,$02, $10,$0B, $12,$14, $54,$02, $1E,$0B, $1D,$14, $54,$02, $11,$0B
        .byte $1A,$14, $54,$02, $0E,$0B, $0D,$14, $54,$02, $19,$0B
        m_Jump Snd_Ad2302_Ch2_Repeat1

Snd_Over_Ch0:                           ; $8261
        m_Tempo $03
        m_Envelope0 $19
        m_Envelope1 $17
        m_Envelope2 $05
        m_Envelope3 $11
        m_Vibrato0 $00
        m_Duty1
        m_Transpose $F6
        m_Call Snd_Over_Ch0_Phrase1
        .byte $2C,$40, $2D,$40
        m_Transpose $00
        m_Call Snd_Over_Ch0_Phrase1
        .byte $2C,$40, $2D,$40, $2E,$24, $19,$44, $2C,$24, $19,$44, $2E,$24, $19,$44
        .byte $2C,$04, $19,$44, $2E,$04, $19,$44, $2C,$04, $19,$44, $2F,$24, $19,$44
        .byte $2D,$24, $19,$44, $2F,$24, $19,$44, $2D,$04, $19,$44, $32,$24, $30,$24
        .byte $32,$04, $30,$04, $36,$04, $34,$04, $36,$04, $34,$04, $39,$04, $37,$04
        .byte $39,$04, $37,$04, $39,$64, $37,$64
        m_End

Snd_Over_Ch0_Phrase1:                   ; $82C5
        .byte $24,$40, $25,$40, $26,$40, $27,$40, $28,$40, $29,$40, $2A,$40, $2B,$40
        m_Return

Snd_Over_Ch1:                           ; $82D6
        m_Envelope0 $19
        m_Envelope1 $17
        m_Envelope2 $05
        m_Envelope3 $11
        m_Vibrato0 $05
        m_Duty3
        .byte $54,$01
        m_Transpose $F6
        m_Call Snd_Over_Ch0_Phrase1
        m_Transpose $FE
        m_Call Snd_Over_Ch0_Phrase1
        m_Transpose $00
        .byte $29,$24, $22,$44, $27,$24, $22,$44, $29,$24, $22,$44, $27,$04, $22,$44
        .byte $2A,$04, $22,$44, $27,$04, $22,$44, $2A,$24, $21,$44, $28,$24, $21,$44
        .byte $2A,$24, $21,$44, $28,$04, $21,$44, $2D,$24, $2B,$24, $2D,$04, $2B,$04
        .byte $31,$04, $2F,$04, $31,$04, $2F,$04, $34,$04, $32,$04, $34,$04, $32,$04
        .byte $34,$64
        m_End

Snd_Over_Ch2:                           ; $8332
        m_Vibrato0 $00
        .byte $54,$13, $17,$13, $18,$13, $13,$13, $12,$13, $13,$13, $15,$09, $16,$08
        .byte $54,$00, $18,$03, $54,$00, $19,$04, $1A,$03, $54,$00, $1B,$04, $1C,$03
        .byte $54,$00, $1D,$04, $1E,$03, $54,$00, $1F,$04
        m_End

Snd_Over_Ch3:                           ; $835F
        m_Envelope0 $00
        .byte $54,$13
        m_LoopStart $08

Snd_Over_Ch3_Loop1:                     ; $8365
        .byte $0A,$04, $08,$04, $09,$04, $08,$04
        m_LoopEnd Snd_Over_Ch3_Loop1
        m_End

Snd_Over_Ch4:                           ; $8371
        .byte $54,$13, $00,$04, $60,$02, $5C,$02, $58,$02, $50,$02, $4C,$02, $00,$04
        .byte $58,$02, $5C,$02, $60,$02, $64,$02, $68,$02, $00,$13, $00,$04, $10,$09
        .byte $0C,$04, $00,$04, $08,$04
        m_LoopStart $06

Snd_Over_Ch4_Loop1:                     ; $8399
        .byte $04,$04, $08,$04
        m_LoopEnd Snd_Over_Ch4_Loop1
        .byte $00,$01, $24,$1F
        m_End

Snd_Heiner_Ch0:                         ; $83A5
        m_Tempo $03
        m_Envelope0 $05
        m_Envelope1 $10
        m_Envelope2 $17
        m_Vibrato0 $05

Snd_Heiner_Ch0_Repeat1:                 ; $83AF
        m_Duty1
        m_LoopStart $0C

Snd_Heiner_Ch0_Loop1:                   ; $83B2
        m_Call Snd_Heiner_Ch0_Phrase1
        m_LoopEnd Snd_Heiner_Ch0_Loop1
        m_Call Snd_Heiner_Ch0_Phrase2
        m_Duty1
        m_LoopStart $14

Snd_Heiner_Ch0_Loop2:                   ; $83BE
        m_Call Snd_Heiner_Ch0_Phrase1
        m_LoopEnd Snd_Heiner_Ch0_Loop2
        m_Transpose $F4
        m_LoopStart $08

Snd_Heiner_Ch0_Loop3:                   ; $83C8
        m_Call Snd_Heiner_Ch0_Phrase3
        m_LoopEnd Snd_Heiner_Ch0_Loop3
        m_Transpose $00
        m_LoopStart $08

Snd_Heiner_Ch0_Loop4:                   ; $83D2
        m_Call Snd_Heiner_Ch0_Phrase3
        m_LoopEnd Snd_Heiner_Ch0_Loop4
        m_Call Snd_Heiner_Ch0_Phrase2
        m_Duty1
        m_LoopStart $04

Snd_Heiner_Ch0_Loop5:                   ; $83DE
        m_Call Snd_Heiner_Ch0_Phrase1
        m_LoopEnd Snd_Heiner_Ch0_Loop5
        m_Jump Snd_Heiner_Ch0_Repeat1

Snd_Heiner_Ch0_Phrase1:                 ; $83E7
        .byte $2E,$4E, $54,$04, $2D,$4E, $54,$04, $30,$4E, $2E,$4E, $2D,$4E, $54,$04
        .byte $2D,$49, $2E,$4E, $54,$04, $2B,$4E, $2E,$4E, $2D,$49
        m_Return

Snd_Heiner_Ch0_Phrase2:                 ; $8404
        m_Duty2
        m_LoopStart $55

Snd_Heiner_Ch0_Loop6:                   ; $8407
        .byte $32,$22, $54,$01, $32,$22, $54,$01, $26,$22, $54,$01
        m_LoopEnd Snd_Heiner_Ch0_Loop6
        .byte $32,$22, $54,$01
        m_Return

Snd_Heiner_Ch1:                         ; $841B
        m_Envelope0 $03
        m_Envelope1 $10
        m_Envelope2 $1D
        m_Vibrato0 $08

Snd_Heiner_Ch1_Repeat1:                 ; $8423
        m_Duty0
        m_Transpose $F0
        m_LoopStart $0C

Snd_Heiner_Ch1_Loop1:                   ; $8428
        m_Call Snd_Heiner_Ch0_Phrase1
        m_LoopEnd Snd_Heiner_Ch1_Loop1
        m_Transpose $F4
        m_LoopStart $08

Snd_Heiner_Ch1_Loop2:                   ; $8432
        m_Call Snd_Heiner_Ch0_Phrase3
        m_LoopEnd Snd_Heiner_Ch1_Loop2
        m_Transpose $00
        m_LoopStart $08

Snd_Heiner_Ch1_Loop3:                   ; $843C
        m_Call Snd_Heiner_Ch0_Phrase3
        m_LoopEnd Snd_Heiner_Ch1_Loop3
        m_Transpose $F0
        m_LoopStart $10

Snd_Heiner_Ch1_Loop4:                   ; $8446
        m_Call Snd_Heiner_Ch0_Phrase1
        m_LoopEnd Snd_Heiner_Ch1_Loop4
        m_Transpose $FC
        m_LoopStart $04

Snd_Heiner_Ch1_Loop5:                   ; $8450
        m_Call Snd_Heiner_Ch0_Phrase1
        m_LoopEnd Snd_Heiner_Ch1_Loop5
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Transpose $F4
        m_LoopStart $08

Snd_Heiner_Ch1_Loop6:                   ; $845D
        m_Call Snd_Heiner_Ch0_Phrase3
        m_LoopEnd Snd_Heiner_Ch1_Loop6
        m_Transpose $00
        m_LoopStart $08

Snd_Heiner_Ch1_Loop7:                   ; $8467
        m_Call Snd_Heiner_Ch0_Phrase3
        m_LoopEnd Snd_Heiner_Ch1_Loop7
        m_Transpose $F4
        m_LoopStart $04

Snd_Heiner_Ch1_Loop8:                   ; $8471
        m_Call Snd_Heiner_Ch0_Phrase3
        m_LoopEnd Snd_Heiner_Ch1_Loop8
        m_Call Snd_Recca_Ch3_Phrase1
        m_Duty0
        m_Transpose $F0
        m_LoopStart $04

Snd_Heiner_Ch1_Loop9:                   ; $847F
        m_Call Snd_Heiner_Ch0_Phrase1
        m_LoopEnd Snd_Heiner_Ch1_Loop9
        m_Jump Snd_Heiner_Ch1_Repeat1

Snd_Heiner_Ch2:                         ; $8488
        m_Vibrato0 $00

Snd_Heiner_Ch2_Repeat1:                 ; $848A
        m_LoopStart $38

Snd_Heiner_Ch2_Loop1:                   ; $848C
        m_Call Snd_Heiner_Ch0_Phrase3
        m_LoopEnd Snd_Heiner_Ch2_Loop1
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $30

Snd_Heiner_Ch2_Loop2:                   ; $8497
        m_Call Snd_Heiner_Ch0_Phrase3
        m_LoopEnd Snd_Heiner_Ch2_Loop2
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Jump Snd_Heiner_Ch2_Repeat1

Snd_Heiner_Ch0_Phrase3:                 ; $84A3
        .byte $1A,$02, $54,$01, $1A,$04, $0F,$04, $1B,$04, $1A,$02, $54,$01, $1A,$02
        .byte $54,$01, $14,$04, $1B,$04, $1A,$02, $54,$01, $1A,$04, $17,$02, $54,$01
        .byte $1D,$04, $16,$04, $1A,$02, $54,$01, $1F,$02, $54,$01, $18,$04
        m_Return

; no reader found: $84D2-$84E0
; A phrase of notes that no stream calls.
        .byte $18, $04, $19, $04, $16, $04, $18, $04, $1B, $04, $22, $04, $21, $09, $FE

Snd_Heiner_Ch3:                         ; $84E1
        m_Envelope0 $00
        m_Call Snd_Recca_Ch3_Phrase1
        m_Call Snd_Mom_Ch3_Repeat1

Snd_Heiner_Ch4:                         ; $84E9
        m_LoopStart $03

Snd_Heiner_Ch3_Loop1:                   ; $84EB
        m_Call Snd_Heiner_Ch3_Phrase1
        .byte $00,$13, $00,$13
        m_LoopEnd Snd_Heiner_Ch3_Loop1
        m_Call Snd_Heiner_Ch3_Phrase1
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $04

Snd_Heiner_Ch3_Loop2:                   ; $84FD
        m_Call Snd_Heiner_Ch3_Phrase2
        m_Call Snd_Heiner_Ch3_Phrase3
        m_LoopEnd Snd_Heiner_Ch3_Loop2
        m_LoopStart $03

Snd_Heiner_Ch3_Loop3:                   ; $8508
        m_Call Snd_Heiner_Ch3_Phrase4
        m_Call Snd_Heiner_Ch3_Phrase5
        m_LoopEnd Snd_Heiner_Ch3_Loop3
        m_Call Snd_Heiner_Ch3_Phrase4
        m_Call Snd_Heiner_Ch3_Phrase6
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $08

Snd_Heiner_Ch3_Loop4:                   ; $851C
        m_Call Snd_Heiner_Ch3_Phrase2
        m_Call Snd_Heiner_Ch3_Phrase3
        m_LoopEnd Snd_Heiner_Ch3_Loop4
        m_LoopStart $04

Snd_Heiner_Ch3_Loop5:                   ; $8527
        m_Call Snd_Heiner_Ch3_Phrase4
        m_Call Snd_Heiner_Ch3_Phrase5
        m_LoopEnd Snd_Heiner_Ch3_Loop5
        m_LoopStart $04

Snd_Heiner_Ch3_Loop6:                   ; $8532
        m_Call Snd_Heiner_Ch3_Phrase2
        m_Call Snd_Heiner_Ch3_Phrase3
        m_LoopEnd Snd_Heiner_Ch3_Loop6
        m_LoopStart $03

Snd_Heiner_Ch3_Loop7:                   ; $853D
        m_Call Snd_Heiner_Ch3_Phrase4
        m_Call Snd_Heiner_Ch3_Phrase5
        m_LoopEnd Snd_Heiner_Ch3_Loop7
        m_Call Snd_Heiner_Ch3_Phrase4
        m_Call Snd_Jetter_Ch2_Phrase1
        m_LoopStart $08

Snd_Heiner_Ch3_Loop8:                   ; $854E
        m_Call Snd_Heiner_Ch3_Phrase2
        m_Call Snd_Heiner_Ch3_Phrase3
        m_LoopEnd Snd_Heiner_Ch3_Loop8
        m_LoopStart $08

Snd_Heiner_Ch3_Loop9:                   ; $8559
        m_Call Snd_Heiner_Ch3_Phrase4
        m_Call Snd_Heiner_Ch3_Phrase5
        m_LoopEnd Snd_Heiner_Ch3_Loop9
        m_LoopStart $04

Snd_Heiner_Ch3_Loop10:                  ; $8564
        m_Call Snd_Heiner_Ch3_Phrase2
        m_Call Snd_Heiner_Ch3_Phrase3
        m_LoopEnd Snd_Heiner_Ch3_Loop10
        .byte $6C,$13
        m_Call Snd_Recca_Ch3_Phrase1
        m_LoopStart $04

Snd_Heiner_Ch3_Loop11:                  ; $8574
        .byte $00,$13, $54,$13
        m_LoopEnd Snd_Heiner_Ch3_Loop11
        m_LoopStart $03

Snd_Heiner_Ch3_Loop12:                  ; $857D
        .byte $00,$13
        m_LoopEnd Snd_Heiner_Ch3_Loop12
        .byte $00,$0E, $10,$04, $04,$09, $10,$09
        m_Call Snd_Recca_Ch4_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Jump Snd_Heiner_Ch4

Snd_Heiner_Ch3_Phrase4:                 ; $8593
        .byte $00,$01, $20,$11, $04,$0E, $08,$04, $00,$04, $08,$04, $10,$09, $04,$09
        .byte $10,$09
        m_Return

Snd_Heiner_Ch3_Phrase5:                 ; $85A6
        .byte $00,$13, $04,$0E, $08,$04, $00,$04, $08,$04, $10,$09, $04,$09, $10,$09
        m_Return

Snd_Heiner_Ch3_Phrase6:                 ; $85B7
        .byte $00,$09, $08,$09, $04,$04, $08,$09, $08,$04
        m_Return

Snd_Heiner_Ch3_Phrase1:                 ; $85C2
        .byte $00,$01, $20,$11
        m_LoopStart $05

Snd_Heiner_Ch3_Loop13:                  ; $85C8
        .byte $00,$13
        m_LoopEnd Snd_Heiner_Ch3_Loop13
        m_Return

Snd_Heiner_Ch3_Phrase2:                 ; $85CE
        .byte $00,$01, $20,$11, $04,$04, $48,$04, $1C,$04, $08,$04, $00,$04, $08,$04
        .byte $10,$04, $44,$04, $04,$04, $40,$04, $10,$04, $3C,$04
        m_Return

Snd_Heiner_Ch3_Phrase3:                 ; $85EB
        .byte $00,$13, $04,$04, $48,$04, $1C,$04, $08,$04, $00,$04, $08,$04, $10,$04
        .byte $44,$04, $04,$04, $40,$04, $10,$04, $3C,$04
        m_Return

Snd_Gelgoog_Ch0:                        ; $8606
        m_Tempo $03
        m_Envelope0 $1F
        m_Envelope1 $18
        m_Envelope3 $03
        m_Vibrato0 $05
        m_Vibrato1 $00
        m_Duty1

Snd_Gelgoog_Ch0_Repeat1:                ; $8613
        m_Transpose $F4
        m_LoopStart $20

Snd_Gelgoog_Ch0_Loop1:                  ; $8617
        m_Call Snd_Gelgoog_Ch0_Phrase1
        m_Call Snd_Gelgoog_Ch0_Phrase2
        m_LoopEnd Snd_Gelgoog_Ch0_Loop1
        m_LoopStart $08

Snd_Gelgoog_Ch0_Loop2:                  ; $8622
        m_Call Snd_Gelgoog_Ch0_Phrase3
        m_LoopEnd Snd_Gelgoog_Ch0_Loop2
        m_LoopStart $18

Snd_Gelgoog_Ch0_Loop3:                  ; $862A
        m_Call Snd_Gelgoog_Ch0_Phrase1
        m_Call Snd_Gelgoog_Ch0_Phrase2
        m_LoopEnd Snd_Gelgoog_Ch0_Loop3
        m_Transpose $FB
        m_LoopStart $18

Snd_Gelgoog_Ch0_Loop4:                  ; $8637
        m_Call Snd_Gelgoog_Ch0_Phrase2
        m_Call Snd_Gelgoog_Ch0_Phrase1
        m_LoopEnd Snd_Gelgoog_Ch0_Loop4
        m_Transpose $F4
        m_LoopStart $08

Snd_Gelgoog_Ch0_Loop5:                  ; $8644
        m_Call Snd_Gelgoog_Ch0_Phrase3
        m_LoopEnd Snd_Gelgoog_Ch0_Loop5
        m_LoopStart $08

Snd_Gelgoog_Ch0_Loop6:                  ; $864C
        m_Call Snd_Gelgoog_Ch0_Phrase4
        m_LoopEnd Snd_Gelgoog_Ch0_Loop6
        m_LoopStart $08

Snd_Gelgoog_Ch0_Loop7:                  ; $8654
        m_Call Snd_Gelgoog_Ch0_Phrase3
        m_LoopEnd Snd_Gelgoog_Ch0_Loop7
        m_LoopStart $07

Snd_Gelgoog_Ch0_Loop8:                  ; $865C
        m_Call Snd_Gelgoog_Ch0_Phrase4
        m_LoopEnd Snd_Gelgoog_Ch0_Loop8
        m_Call Snd_Gelgoog_Ch0_Phrase5
        .byte $1E,$24, $21,$24, $12,$24, $33,$24, $1B,$24, $1D,$24, $2D,$24, $18,$24
        m_Call Snd_Gelgoog_Ch0_Phrase5
        .byte $54,$13, $54,$13
        m_Jump Snd_Gelgoog_Ch0_Repeat1

Snd_Gelgoog_Ch0_Phrase6:                ; $867F
        .byte $15,$62, $54,$01, $15,$62, $54,$01, $17,$62, $54,$01, $15,$62, $54,$01
        m_Return

Snd_Gelgoog_Ch0_Phrase1:                ; $8690
        m_Call Snd_Gelgoog_Ch0_Phrase6
        .byte $17,$62, $54,$01, $20,$62, $54,$01, $1F,$62, $54,$01, $19,$62, $54,$01
        m_Return

Snd_Gelgoog_Ch0_Phrase2:                ; $86A4
        .byte $17,$62, $54,$01, $1E,$62, $54,$01, $18,$62, $54,$01, $1B,$62, $54,$01
        .byte $15,$62, $54,$01, $17,$62, $54,$01, $19,$62, $54,$01, $1D,$62, $54,$01
        m_Return

Snd_Gelgoog_Ch0_Phrase3:                ; $86C5
        m_Call Snd_Gelgoog_Ch0_Phrase6
        .byte $54,$09, $3C,$81, $54,$02, $3C,$84, $54,$04, $3C,$84, $54,$09, $3C,$81
        .byte $54,$02, $3C,$84, $54,$09
        m_Return

Snd_Gelgoog_Ch0_Phrase5:                ; $86DF
        .byte $2C,$24, $1E,$24, $21,$24, $29,$24, $1D,$24, $17,$24, $21,$24, $23,$24
        m_Return

Snd_Gelgoog_Ch0_Phrase4:                ; $86F0
        m_Call Snd_Gelgoog_Ch0_Phrase5
        .byte $1E,$24, $21,$24, $12,$24, $33,$24, $1B,$24, $1D,$24, $2D,$24, $18,$24
        m_Call Snd_Gelgoog_Ch0_Phrase5
        .byte $2A,$24, $21,$24, $12,$24, $18,$24, $33,$24, $1B,$24, $1D,$24, $21,$24
        m_Return

Snd_Gelgoog_Ch1:                        ; $8717
        m_Envelope0 $10
        m_Envelope1 $06
        m_Envelope3 $03
        m_Vibrato0 $08
        m_Vibrato1 $00
        m_Duty1

Snd_Gelgoog_Ch1_Repeat1:                ; $8722
        m_Call Snd_Recca_Ch3_Phrase1
        m_LoopStart $3C

Snd_Gelgoog_Ch1_Loop1:                  ; $8727
        m_Call Snd_Gelgoog_Ch1_Phrase1
        m_LoopEnd Snd_Gelgoog_Ch1_Loop1
        m_Transpose $FA
        m_LoopStart $18

Snd_Gelgoog_Ch1_Loop2:                  ; $8731
        m_Call Snd_Gelgoog_Ch0_Phrase2
        m_Call Snd_Gelgoog_Ch0_Phrase1
        m_LoopEnd Snd_Gelgoog_Ch1_Loop2
        m_Transpose $00
        m_LoopStart $08

Snd_Gelgoog_Ch1_Loop3:                  ; $873E
        m_Call Snd_Gelgoog_Ch1_Phrase1
        m_LoopEnd Snd_Gelgoog_Ch1_Loop3
        m_LoopStart $08

Snd_Gelgoog_Ch1_Loop4:                  ; $8746
        m_Call Snd_Gelgoog_Ch1_Phrase2
        m_LoopEnd Snd_Gelgoog_Ch1_Loop4
        m_LoopStart $08

Snd_Gelgoog_Ch1_Loop5:                  ; $874E
        m_Call Snd_Gelgoog_Ch1_Phrase1
        m_LoopEnd Snd_Gelgoog_Ch1_Loop5
        m_LoopStart $07

Snd_Gelgoog_Ch1_Loop6:                  ; $8756
        m_Call Snd_Gelgoog_Ch1_Phrase2
        m_LoopEnd Snd_Gelgoog_Ch1_Loop6
        m_Call Snd_Gelgoog_Ch1_Phrase3
        .byte $21,$24, $12,$24, $18,$24, $1B,$24, $1D,$24, $2D,$24, $1E,$24, $1E,$24
        m_Call Snd_Gelgoog_Ch1_Phrase3
        .byte $54,$13, $54,$13
        m_Jump Snd_Gelgoog_Ch1_Repeat1

Snd_Gelgoog_Ch1_Phrase1:                ; $8779
        .byte $54,$04, $40,$84, $54,$04, $40,$81, $54,$02, $40,$80, $54,$03, $40,$84
        .byte $54,$04, $40,$84, $54,$09, $39,$84, $40,$82, $54,$06, $39,$82, $54,$01
        .byte $39,$84, $40,$81, $54,$02
        m_Return

Snd_Gelgoog_Ch1_Phrase3:                ; $87A0
        .byte $25,$24, $54,$09, $21,$24, $54,$09, $19,$24, $54,$04
        m_Return

Snd_Gelgoog_Ch1_Phrase2:                ; $87AD
        m_Call Snd_Gelgoog_Ch1_Phrase3
        .byte $21,$24, $12,$24, $18,$24, $1B,$24, $1D,$24, $2D,$24, $1E,$24, $1E,$24
        m_Call Snd_Gelgoog_Ch1_Phrase3
        .byte $21,$24, $12,$24, $18,$24, $33,$24, $1B,$24, $1D,$24, $21,$24, $1B,$24
        m_Return

Snd_Gelgoog_Ch2:                        ; $87D4
        m_Vibrato0 $00
        m_Vibrato1 $00

Snd_Gelgoog_Ch2_Repeat1:                ; $87D8
        m_LoopStart $04

Snd_Gelgoog_Ch2_Loop1:                  ; $87DA
        m_Call Snd_Gelgoog_Ch2_Phrase1
        m_Call Snd_Jetter_Ch4_Phrase6
        m_LoopEnd Snd_Gelgoog_Ch2_Loop1
        m_LoopStart $14

Snd_Gelgoog_Ch2_Loop2:                  ; $87E5
        m_Call Snd_Gelgoog_Ch2_Phrase1
        m_Call Snd_Gelgoog_Ch2_Phrase2
        m_LoopEnd Snd_Gelgoog_Ch2_Loop2
        m_LoopStart $04

Snd_Gelgoog_Ch2_Loop3:                  ; $87F0
        m_Call Snd_Gelgoog_Ch2_Phrase1
        m_Call Snd_Jetter_Ch4_Phrase6
        m_LoopEnd Snd_Gelgoog_Ch2_Loop3
        m_LoopStart $0C

Snd_Gelgoog_Ch2_Loop4:                  ; $87FB
        m_Call Snd_Gelgoog_Ch2_Phrase1
        m_Call Snd_Gelgoog_Ch2_Phrase2
        m_LoopEnd Snd_Gelgoog_Ch2_Loop4
        m_Call Snd_Gelgoog_Ch2_Phrase3
        m_LoopStart $1C

Snd_Gelgoog_Ch2_Loop5:                  ; $8809
        m_Call Snd_Gelgoog_Ch0_Phrase1
        m_Call Snd_Gelgoog_Ch0_Phrase2
        m_LoopEnd Snd_Gelgoog_Ch2_Loop5
        m_Call Snd_Gelgoog_Ch2_Phrase3
        m_Call Snd_Gelgoog_Ch2_Phrase3
        m_LoopStart $08

Snd_Gelgoog_Ch2_Loop6:                  ; $881A
        m_Call Snd_Gelgoog_Ch0_Phrase1
        m_Call Snd_Gelgoog_Ch0_Phrase2
        m_LoopEnd Snd_Gelgoog_Ch2_Loop6
        m_Call Snd_Gelgoog_Ch2_Phrase3
        m_Call Snd_Gelgoog_Ch2_Phrase3
        m_Jump Snd_Gelgoog_Ch2_Repeat1

Snd_Gelgoog_Ch2_Phrase1:                ; $882C
        .byte $1A,$09, $54,$04, $1A,$07, $54,$01, $1A,$02, $54,$01, $1C,$04, $1D,$04
        m_Return

Snd_Gelgoog_Ch2_Phrase2:                ; $883D
        .byte $54,$04, $15,$02, $54,$06, $17,$04, $18,$02, $54,$06, $15,$02, $54,$01
        .byte $17,$02, $54,$06, $1A,$02, $54,$06, $1A,$07, $54,$01, $1A,$02, $54,$01
        .byte $1C,$04, $1D,$04, $54,$04, $15,$02, $54,$01, $17,$04, $18,$02, $54,$06
        .byte $15,$02, $54,$01, $17,$02, $54,$06
        m_Return

Snd_Gelgoog_Ch2_Phrase4:                ; $8876
        .byte $26,$02, $54,$01, $2C,$04, $33,$04, $35,$02, $54,$01, $27,$02, $54,$01
        .byte $2D,$02, $54,$01, $21,$04
        m_Return

Snd_Gelgoog_Ch2_Phrase3:                ; $888D
        m_Call Snd_Jetter_Ch4_Phrase6
        m_Call Snd_Jetter_Ch4_Phrase6
        .byte $54,$18
        m_Call Snd_Gelgoog_Ch2_Phrase4
        .byte $54,$13
        m_Return

Snd_Gelgoog_Ch3:                        ; $889B
        m_Envelope0 $00
        m_Call Snd_Mom_Ch3_Repeat1

Snd_Gelgoog_Ch4:                        ; $88A0
        m_LoopStart $02

Snd_Gelgoog_Ch3_Loop1:                  ; $88A2
        .byte $20,$13
        m_Call Snd_Jetter_Ch4_Phrase6
        m_Call Snd_Jetter_Ch4_Phrase6
        .byte $54,$1D, $54,$1D
        m_LoopEnd Snd_Gelgoog_Ch3_Loop1
        m_Call Snd_Gelgoog_Ch3_Phrase1
        .byte $00,$13, $00,$13
        m_Call Snd_Gelgoog_Ch3_Phrase1
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $04

Snd_Gelgoog_Ch3_Loop2:                  ; $88C0
        m_Call Snd_Gelgoog_Ch3_Phrase2
        m_Call Snd_Gelgoog_Ch3_Phrase3
        m_Call Snd_Gelgoog_Ch3_Phrase4
        m_Call Snd_Gelgoog_Ch3_Phrase3
        m_LoopEnd Snd_Gelgoog_Ch3_Loop2
        m_LoopStart $03

Snd_Gelgoog_Ch3_Loop3:                  ; $88D1
        m_Call Snd_Gelgoog_Ch3_Phrase5
        m_Call Snd_Gelgoog_Ch3_Phrase6
        m_Call Snd_Gelgoog_Ch3_Phrase7
        m_Call Snd_Gelgoog_Ch3_Phrase6
        m_LoopEnd Snd_Gelgoog_Ch3_Loop3
        m_Call Snd_Gelgoog_Ch3_Phrase5
        m_Call Snd_Gelgoog_Ch3_Phrase6
        m_Call Snd_Gelgoog_Ch3_Phrase7
        m_Call Snd_Recca_Ch4_Phrase5
        m_LoopStart $1F

Snd_Gelgoog_Ch3_Loop4:                  ; $88EE
        m_Call Snd_Gelgoog_Ch3_Phrase4
        m_Call Snd_Gelgoog_Ch3_Phrase3
        m_LoopEnd Snd_Gelgoog_Ch3_Loop4
        m_Call Snd_Gelgoog_Ch3_Phrase4
        m_Call Snd_Recca_Ch4_Phrase5
        m_LoopStart $04

Snd_Gelgoog_Ch3_Loop5:                  ; $88FF
        m_Call Snd_Gelgoog_Ch3_Phrase5
        m_Call Snd_Gelgoog_Ch3_Phrase6
        m_Call Snd_Gelgoog_Ch3_Phrase7
        m_Call Snd_Gelgoog_Ch3_Phrase6
        m_LoopEnd Snd_Gelgoog_Ch3_Loop5
        m_LoopStart $07

Snd_Gelgoog_Ch3_Loop6:                  ; $8910
        m_Call Snd_Gelgoog_Ch3_Phrase4
        m_Call Snd_Gelgoog_Ch3_Phrase3
        m_LoopEnd Snd_Gelgoog_Ch3_Loop6
        m_Call Snd_Gelgoog_Ch3_Phrase4
        m_Call Snd_Recca_Ch4_Phrase5
        m_Call Snd_Recca_Ch3_Phrase1
        m_LoopStart $0E

Snd_Gelgoog_Ch3_Loop7:                  ; $8924
        .byte $00,$13
        m_LoopEnd Snd_Gelgoog_Ch3_Loop7
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $10

Snd_Gelgoog_Ch3_Loop8:                  ; $892E
        m_Call Snd_Gelgoog_Ch3_Phrase4
        m_Call Snd_Gelgoog_Ch3_Phrase3
        m_LoopEnd Snd_Gelgoog_Ch3_Loop8
        m_LoopStart $0F

Snd_Gelgoog_Ch3_Loop9:                  ; $8939
        m_Call Snd_Gelgoog_Ch3_Phrase7
        m_Call Snd_Gelgoog_Ch3_Phrase6
        m_LoopEnd Snd_Gelgoog_Ch3_Loop9
        m_Call Snd_Gelgoog_Ch3_Phrase7
        m_Call Snd_Recca_Ch4_Phrase5
        m_LoopStart $07

Snd_Gelgoog_Ch3_Loop10:                 ; $894A
        m_Call Snd_Gelgoog_Ch3_Phrase4
        m_Call Snd_Gelgoog_Ch3_Phrase3
        m_LoopEnd Snd_Gelgoog_Ch3_Loop10
        m_Call Snd_Gelgoog_Ch3_Phrase4
        m_Call Snd_Recca_Ch4_Phrase5
        m_LoopStart $04

Snd_Gelgoog_Ch3_Loop11:                 ; $895B
        m_Call Snd_Gelgoog_Ch3_Phrase7
        m_Call Snd_Gelgoog_Ch3_Phrase6
        m_LoopEnd Snd_Gelgoog_Ch3_Loop11
        m_LoopStart $03

Snd_Gelgoog_Ch3_Loop12:                 ; $8966
        m_Call Snd_Gelgoog_Ch3_Phrase8
        .byte $6C,$04, $08,$04, $10,$04, $68,$04, $00,$04, $64,$04, $10,$09
        m_LoopEnd Snd_Gelgoog_Ch3_Loop12
        m_Call Snd_Gelgoog_Ch3_Phrase8
        .byte $54,$13, $54,$13
        m_Jump Snd_Gelgoog_Ch4

Snd_Gelgoog_Ch3_Phrase2:                ; $8984
        .byte $00,$01, $20,$11, $04,$0E, $08,$04, $00,$04, $08,$04, $10,$09
        m_Return

Snd_Gelgoog_Ch3_Phrase4:                ; $8993
        .byte $00,$13, $04,$0E, $08,$04, $00,$04, $08,$04, $10,$09
        m_Return

Snd_Gelgoog_Ch3_Phrase3:                ; $89A0
        .byte $04,$09, $10,$04, $0C,$04
        m_Return

Snd_Gelgoog_Ch3_Phrase7:                ; $89A7
        .byte $00,$09, $44,$04, $5C,$04, $04,$09, $4C,$04, $08,$04, $00,$04, $08,$04
        .byte $10,$04, $68,$04
        m_Return

Snd_Gelgoog_Ch3_Phrase6:                ; $89BC
        .byte $04,$04, $64,$04, $10,$04, $60,$04
        m_Return

Snd_Gelgoog_Ch3_Phrase1:                ; $89C5
        .byte $00,$01, $20,$11
        m_LoopStart $0D

Snd_Gelgoog_Ch3_Loop13:                 ; $89CB
        .byte $00,$13
        m_LoopEnd Snd_Gelgoog_Ch3_Loop13
        m_Return

Snd_Gelgoog_Ch3_Phrase5:                ; $89D1
        .byte $00,$01, $20,$11, $04,$09, $4C,$04, $08,$04, $00,$04, $08,$04, $10,$04
        .byte $68,$04
        m_Return

Snd_Gelgoog_Ch3_Phrase8:                ; $89E4
        .byte $6C,$09, $44,$04, $5C,$04, $00,$09, $4C,$04, $08,$04
        m_Return

Snd_Hyde_Ch0:                           ; $89F1
        m_Tempo $03
        m_Envelope0 $1D
        m_Envelope1 $17
        m_Envelope2 $10
        m_Envelope3 $11
        m_Vibrato0 $00
        m_Vibrato1 $05
        m_Duty1
        m_Transpose $22
        .byte $14,$00
        m_Call Snd_Hyde_Ch0_Phrase1
        m_Transpose $17
        .byte $14,$00
        m_Call Snd_Hyde_Ch0_Phrase1
        m_Transpose $0C
        .byte $15,$1D, $14,$00
        m_Call Snd_Hyde_Ch0_Phrase1

Snd_Hyde_Ch0_Repeat1:                   ; $8A17
        m_LoopStart $08

Snd_Hyde_Ch0_Loop1:                     ; $8A19
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch0_Loop1
        m_LoopStart $07

Snd_Hyde_Ch0_Loop2:                     ; $8A21
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch0_Loop2
        m_Call Snd_Jetter_Ch2_Phrase1
        m_LoopStart $08

Snd_Hyde_Ch0_Loop3:                     ; $8A2C
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch0_Loop3
        m_LoopStart $02

Snd_Hyde_Ch0_Loop4:                     ; $8A34
        m_Transpose $00
        m_Call Snd_Hyde_Ch0_Phrase3
        m_Call Snd_Hyde_Ch0_Phrase4
        m_Transpose $02
        m_Call Snd_Hyde_Ch0_Phrase5
        .byte $0C,$C4, $0D,$C4
        m_Transpose $00
        m_Call Snd_Hyde_Ch0_Phrase3
        m_Transpose $FE
        m_Call Snd_Hyde_Ch0_Phrase4
        m_Transpose $00
        m_Call Snd_Hyde_Ch0_Phrase5
        .byte $0F,$C4, $10,$C4
        m_LoopEnd Snd_Hyde_Ch0_Loop4
        m_Duty3
        m_Transpose $0C
        m_LoopStart $08

Snd_Hyde_Ch0_Loop5:                     ; $8A60
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch0_Loop5
        m_LoopStart $02

Snd_Hyde_Ch0_Loop6:                     ; $8A68
        m_Transpose $00
        m_Call Snd_Hyde_Ch0_Phrase3
        m_Call Snd_Hyde_Ch0_Phrase4
        m_Transpose $02
        m_Call Snd_Hyde_Ch0_Phrase5
        .byte $0C,$C4, $0D,$C4
        m_Transpose $00
        m_Call Snd_Hyde_Ch0_Phrase3
        m_Transpose $FE
        m_Call Snd_Hyde_Ch0_Phrase4
        m_Transpose $00
        m_Call Snd_Hyde_Ch0_Phrase5
        .byte $0F,$C4, $10,$C4
        m_LoopEnd Snd_Hyde_Ch0_Loop6
        m_Duty3
        m_Transpose $0C
        m_LoopStart $17

Snd_Hyde_Ch0_Loop7:                     ; $8A94
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch0_Loop7
        m_Call Snd_Jetter_Ch2_Phrase1
        m_Duty1
        m_Transpose $0C
        m_Call Snd_Hyde_Ch0_Phrase6
        m_Call Snd_Hyde_Ch0_Phrase7
        m_Call Snd_Hyde_Ch0_Phrase6
        m_Call Snd_Hyde_Ch0_Phrase8
        m_Call Snd_Hyde_Ch0_Phrase9
        .byte $1F,$04, $1F,$6C, $54,$01, $1D,$04, $1D,$6E, $1D,$04, $1D,$64
        m_Call Snd_Hyde_Ch0_Phrase6
        m_Call Snd_Hyde_Ch0_Phrase7
        m_Call Snd_Hyde_Ch0_Phrase6
        m_Call Snd_Hyde_Ch0_Phrase8
        m_Call Snd_Hyde_Ch0_Phrase9
        .byte $20,$04, $20,$6C, $54,$01, $20,$04, $20,$6E, $20,$04, $20,$64
        m_Transpose $00
        m_LoopStart $0F

Snd_Hyde_Ch0_Loop8:                     ; $8ADE
        m_Call Snd_Hyde_Ch0_Phrase10
        m_LoopEnd Snd_Hyde_Ch0_Loop8
        m_Call Snd_Jetter_Ch2_Phrase1
        m_Jump Snd_Hyde_Ch0_Repeat1

Snd_Hyde_Ch0_Phrase1:                   ; $8AEA
        .byte $13,$00, $12,$00, $11,$00, $10,$00, $0F,$00, $0E,$00, $0D,$00, $0C,$00
        .byte $0B,$00
        m_Return

Snd_Hyde_Ch0_Phrase2:                   ; $8AFD
        .byte $09,$07, $54,$01, $09,$07, $54,$01

Snd_Hyde_Ch1_Phrase1:                   ; $8B05
        .byte $0A,$07, $54,$01, $09,$02, $54,$01, $09,$05, $54,$03, $0C,$07, $54,$01
        .byte $09,$02, $54,$01, $09,$03, $54,$00, $0E,$03, $54,$00, $0D,$07, $54,$01
        m_Return

Snd_Hyde_Ch0_Phrase5:                   ; $8B26
        .byte $0D,$C4, $0E,$C4, $0F,$C4, $0E,$C4, $0F,$C4, $10,$C4
        m_Return

Snd_Hyde_Ch0_Phrase4:                   ; $8B33
        m_Duty2
        .byte $43,$64, $38,$64, $43,$63, $54,$00, $43,$62, $54,$01, $38,$64
        m_Duty0
        .byte $30,$CE, $26,$CE, $2A,$CE
        m_Duty3
        m_Call Snd_Hyde_Ch0_Phrase5
        m_Return

Snd_Hyde_Ch0_Phrase3:                   ; $8B4E
        m_Duty0
        m_LoopStart $0B

Snd_Hyde_Ch0_Loop9:                     ; $8B51
        .byte $2D,$A4, $2C,$A3, $54,$00, $2C,$A4
        m_LoopEnd Snd_Hyde_Ch0_Loop9
        .byte $2D,$A2, $2E,$A2, $2F,$A2, $30,$A2, $54,$02
        m_Return

Snd_Hyde_Ch0_Phrase9:                   ; $8B67
        .byte $1D,$04, $1D,$6C, $54,$01, $1D,$04, $1D,$6C, $54,$01, $1D,$04, $1D,$64
        .byte $1B,$03, $1B,$60, $1B,$04, $1B,$64, $1B,$03, $1B,$60, $1B,$04, $1B,$64
        m_Return

Snd_Hyde_Ch0_Phrase6:                   ; $8B88
        .byte $1B,$03, $1B,$60, $1B,$04, $1B,$64, $1B,$03, $1B,$60, $1B,$04, $1B,$64
        m_Call Snd_Hyde_Ch0_Phrase9
        .byte $1A,$04, $1A,$6C, $54,$01, $1A,$04, $1A,$6C, $54,$01, $1A,$04, $1A,$64
        m_Return

Snd_Hyde_Ch0_Phrase7:                   ; $8BAC
        .byte $18,$03, $18,$60, $18,$04, $18,$64, $18,$03, $18,$60, $18,$04, $18,$64
        m_Call Snd_Hyde_Ch0_Phrase9
        .byte $1F,$04, $1F,$6C, $54,$01, $1D,$04, $1D,$6E, $1D,$04, $1D,$64
        m_Return

Snd_Hyde_Ch0_Phrase8:                   ; $8BCE
        .byte $18,$03, $18,$60, $18,$04, $18,$64, $18,$03, $18,$60, $18,$04, $18,$64
        m_Return

Snd_Hyde_Ch1:                           ; $8BDF
        m_Envelope0 $05
        m_Envelope1 $1E
        m_Envelope2 $10
        m_Envelope3 $11
        m_Vibrato0 $06
        m_Vibrato1 $08
        m_Duty2
        .byte $54,$00
        m_Transpose $16
        m_Call Snd_Hyde_Ch0_Phrase1
        m_Transpose $0B
        .byte $14,$00
        m_Call Snd_Hyde_Ch0_Phrase1
        m_Transpose $00
        .byte $15,$1D, $14,$00
        m_Call Snd_Hyde_Ch0_Phrase1

Snd_Hyde_Ch1_Repeat1:                   ; $8C03
        m_Duty0
        m_LoopStart $0F

Snd_Hyde_Ch1_Loop1:                     ; $8C06
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch1_Loop1
        m_Call Snd_Jetter_Ch2_Phrase1
        m_Transpose $0C
        m_LoopStart $08

Snd_Hyde_Ch1_Loop2:                     ; $8C13
        m_Call Snd_Hyde_Ch0_Phrase10
        m_LoopEnd Snd_Hyde_Ch1_Loop2
        m_LoopStart $10

Snd_Hyde_Ch1_Loop3:                     ; $8C1B
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch1_Loop3
        m_Transpose $00
        m_LoopStart $08

Snd_Hyde_Ch1_Loop4:                     ; $8C25
        m_Call Snd_Hyde_Ch0_Phrase10
        m_LoopEnd Snd_Hyde_Ch1_Loop4
        m_LoopStart $04

Snd_Hyde_Ch1_Loop5:                     ; $8C2D
        m_Transpose $FA
        m_Call Snd_Hyde_Ch0_Phrase3
        m_Transpose $00
        m_Call Snd_Hyde_Ch1_Phrase1
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch1_Loop5
        m_LoopStart $08

Snd_Hyde_Ch1_Loop6:                     ; $8C3F
        m_Call Snd_Hyde_Ch0_Phrase10
        m_LoopEnd Snd_Hyde_Ch1_Loop6
        m_Transpose $07
        m_LoopStart $0F

Snd_Hyde_Ch1_Loop7:                     ; $8C49
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch1_Loop7
        m_Call Snd_Jetter_Ch2_Phrase1
        m_Transpose $FB
        m_Call Snd_Hyde_Ch1_Phrase2
        m_Call Snd_Hyde_Ch1_Phrase3
        m_Call Snd_Hyde_Ch1_Phrase2
        m_Call Snd_Hyde_Ch1_Phrase4
        .byte $1E,$04, $1E,$6C, $54,$01, $1E,$04, $1E,$6E, $1E,$04, $1E,$64
        m_Call Snd_Hyde_Ch1_Phrase2
        m_Call Snd_Hyde_Ch1_Phrase3
        m_Call Snd_Hyde_Ch1_Phrase2
        m_Call Snd_Hyde_Ch1_Phrase4
        .byte $20,$04, $20,$6C, $54,$01, $1E,$04, $1E,$6E, $1E,$04, $1E,$64
        m_Transpose $07
        m_LoopStart $0F

Snd_Hyde_Ch1_Loop8:                     ; $8C8C
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch1_Loop8
        m_Call Snd_Jetter_Ch2_Phrase1
        m_Jump Snd_Hyde_Ch1_Repeat1

Snd_Hyde_Ch0_Phrase10:                  ; $8C98
        .byte $2D,$02, $54,$01, $15,$02, $54,$01, $2D,$02, $54,$01, $2D,$02, $54,$01
        .byte $11,$04, $2D,$02, $54,$01, $2D,$02, $54,$01, $10,$04, $21,$02, $54,$01
        .byte $2D,$02, $54,$01, $2D,$02, $54,$01, $10,$04, $2D,$02, $54,$01, $2D,$02
        .byte $54,$01, $15,$02, $54,$01, $2D,$02, $54,$01
        m_Return

Snd_Hyde_Ch1_Phrase2:                   ; $8CD3
        .byte $1B,$03, $1B,$60, $1B,$04, $1B,$64, $1B,$03, $1B,$60, $1B,$04, $1B,$64
        m_Call Snd_Hyde_Ch0_Phrase9
        .byte $18,$04, $18,$6C, $54,$01, $18,$04, $18,$6C, $54,$01, $18,$04, $18,$64
        m_Return

Snd_Hyde_Ch1_Phrase3:                   ; $8CF7
        .byte $19,$03, $19,$60, $19,$04, $19,$64, $19,$03, $19,$60, $19,$04, $19,$64
        m_Call Snd_Hyde_Ch0_Phrase9
        .byte $20,$04, $20,$6C, $54,$01, $1E,$04, $1E,$6E, $1E,$04, $1E,$64
        m_Return

Snd_Hyde_Ch1_Phrase4:                   ; $8D19
        .byte $19,$03, $19,$60, $19,$04, $19,$64, $19,$03, $19,$60, $19,$04, $19,$64
        m_Call Snd_Hyde_Ch0_Phrase9
        m_Return

Snd_Hyde_Ch2:                           ; $8D2D
        m_Vibrato0 $00
        m_Transpose $16
        .byte $14,$00
        m_Call Snd_Hyde_Ch0_Phrase1
        m_Transpose $0B
        .byte $14,$00
        m_Call Snd_Hyde_Ch0_Phrase1
        m_Transpose $00
        .byte $15,$1D, $14,$00
        m_Call Snd_Hyde_Ch0_Phrase1

Snd_Hyde_Ch2_Repeat1:                   ; $8D46
        m_LoopStart $0F

Snd_Hyde_Ch2_Loop1:                     ; $8D48
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch2_Loop1
        m_Call Snd_Jetter_Ch2_Phrase1
        m_Transpose $0C
        m_LoopStart $40

Snd_Hyde_Ch2_Loop2:                     ; $8D55
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch2_Loop2
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Transpose $00
        m_Call Snd_Hyde_Ch2_Phrase1
        m_Call Snd_Hyde_Ch2_Phrase2
        m_Call Snd_Hyde_Ch2_Phrase1
        m_Call Snd_Hyde_Ch2_Phrase3
        m_Call Snd_Hyde_Ch2_Phrase4
        .byte $15,$24, $54,$0E, $15,$27, $54,$0B, $15,$24, $54,$04
        m_Call Snd_Hyde_Ch2_Phrase1
        m_Call Snd_Hyde_Ch2_Phrase2
        m_Call Snd_Hyde_Ch2_Phrase1
        m_Call Snd_Hyde_Ch2_Phrase3
        m_Call Snd_Hyde_Ch2_Phrase4
        .byte $10,$24, $54,$0E, $10,$27, $54,$0B, $10,$24, $54,$04
        m_Transpose $0C
        m_LoopStart $0F

Snd_Hyde_Ch2_Loop3:                     ; $8D9A
        m_Call Snd_Hyde_Ch0_Phrase2
        m_LoopEnd Snd_Hyde_Ch2_Loop3
        m_Call Snd_Jetter_Ch2_Phrase1
        m_Jump Snd_Hyde_Ch2_Repeat1

Snd_Hyde_Ch2_Phrase1:                   ; $8DA6
        .byte $14,$22, $54,$01, $14,$24, $54,$04, $14,$22, $54,$01, $14,$24, $54,$04
        m_Call Snd_Hyde_Ch2_Phrase4
        .byte $11,$24, $54,$0E, $11,$27, $54,$0B, $11,$24, $54,$04
        m_Return

Snd_Hyde_Ch2_Phrase2:                   ; $8DC6
        .byte $16,$22, $54,$01, $16,$24, $54,$04, $16,$22, $54,$01, $16,$24, $54,$04
        m_Call Snd_Hyde_Ch2_Phrase4
        .byte $15,$24, $54,$0E, $15,$27, $54,$0B, $15,$24, $54,$04
        m_Return

Snd_Hyde_Ch2_Phrase3:                   ; $8DE6
        .byte $14,$22, $54,$01, $14,$24, $54,$04, $14,$22, $54,$01, $14,$24, $54,$04
        m_Return

Snd_Hyde_Ch2_Phrase4:                   ; $8DF7
        .byte $19,$24, $54,$0E, $19,$27, $54,$0B, $19,$24, $54,$04, $18,$22, $54,$01
        .byte $18,$24, $54,$04, $18,$22, $54,$01, $18,$24, $54,$04
        m_Return

Snd_Hyde_Ch3:                           ; $8E14
        m_Envelope0 $00
        .byte $54,$1D, $54,$1D
        m_Call Snd_Hyde_Ch3_Phrase1

Snd_Hyde_Ch4:                           ; $8E1D
        .byte $54,$1D, $54,$1D

Snd_Hyde_Ch3_Repeat1:                   ; $8E21
        m_LoopStart $02

Snd_Hyde_Ch3_Loop1:                     ; $8E23
        .byte $18,$13
        m_Call Snd_Jetter_Ch4_Phrase6
        .byte $54,$13
        m_LoopEnd Snd_Hyde_Ch3_Loop1
        m_LoopStart $04

Snd_Hyde_Ch3_Loop2:                     ; $8E2F
        .byte $18,$13, $54,$1D, $54,$13, $1C,$09
        m_LoopEnd Snd_Hyde_Ch3_Loop2
        m_LoopStart $07

Snd_Hyde_Ch3_Loop3:                     ; $8E3C
        .byte $00,$01, $18,$11, $00,$13, $00,$13, $00,$09, $1C,$09
        m_LoopEnd Snd_Hyde_Ch3_Loop3
        m_Call Snd_Hyde_Ch3_Phrase2
        m_LoopStart $07

Snd_Hyde_Ch3_Loop4:                     ; $8E50
        m_Call Snd_Hyde_Ch3_Phrase3
        m_LoopEnd Snd_Hyde_Ch3_Loop4
        m_Call Snd_Hyde_Ch3_Phrase4
        m_LoopStart $0F

Snd_Hyde_Ch3_Loop5:                     ; $8E5B
        m_Call Snd_Hyde_Ch3_Phrase3
        m_LoopEnd Snd_Hyde_Ch3_Loop5
        m_Call Snd_Hyde_Ch3_Phrase4
        m_LoopStart $07

Snd_Hyde_Ch3_Loop6:                     ; $8E66
        m_Call Snd_Hyde_Ch3_Phrase3
        m_LoopEnd Snd_Hyde_Ch3_Loop6
        m_Call Snd_Hyde_Ch3_Phrase4
        m_LoopStart $0F

Snd_Hyde_Ch3_Loop7:                     ; $8E71
        m_Call Snd_Hyde_Ch3_Phrase3
        m_LoopEnd Snd_Hyde_Ch3_Loop7
        m_Call Snd_Hyde_Ch3_Phrase4
        m_LoopStart $17

Snd_Hyde_Ch3_Loop8:                     ; $8E7C
        m_Call Snd_Hyde_Ch3_Phrase3
        m_LoopEnd Snd_Hyde_Ch3_Loop8
        m_Call Snd_Hyde_Ch3_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $1E

Snd_Hyde_Ch3_Loop9:                     ; $8E8A
        .byte $00,$13
        m_LoopEnd Snd_Hyde_Ch3_Loop9
        m_Call Snd_Recca_Ch4_Phrase5
        .byte $04,$04, $08,$04, $1C,$09
        m_LoopStart $0F

Snd_Hyde_Ch3_Loop10:                    ; $8E9A
        m_Call Snd_Hyde_Ch3_Phrase3
        m_LoopEnd Snd_Hyde_Ch3_Loop10
        m_Call Snd_Hyde_Ch3_Phrase2
        m_Jump Snd_Hyde_Ch3_Repeat1

Snd_Hyde_Ch3_Phrase2:                   ; $8EA6
        .byte $10,$04, $68,$04, $10,$09, $08,$04, $3C,$04, $10,$04, $10,$09, $10,$04
        .byte $5C,$04, $10,$04, $08,$04, $68,$04, $1C,$09
        m_Return

Snd_Hyde_Ch3_Phrase3:                   ; $8EC1
        .byte $00,$01, $18,$11, $04,$09, $10,$04, $08,$04, $00,$04, $08,$04, $10,$09
        .byte $04,$09, $1C,$09
        m_Return

Snd_Hyde_Ch3_Phrase4:                   ; $8ED6
        .byte $00,$01, $18,$11, $04,$09, $10,$04, $08,$04
        m_Call Snd_Recca_Ch4_Phrase5
        .byte $04,$04, $08,$04, $1C,$09
        m_Return

Snd_Deepspace_Ch0:                      ; $8EEA
        m_Tempo $03
        m_Envelope0 $10
        m_Envelope1 $17
        m_Envelope2 $1A
        m_Envelope3 $03
        m_Vibrato0 $05
        m_Vibrato1 $00
        m_Duty3

Snd_Deepspace_Ch0_Repeat1:              ; $8EF9
        m_LoopStart $02

Snd_Deepspace_Ch0_Loop1:                ; $8EFB
        m_Transpose $06
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_Transpose $00
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_Transpose $0A
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_Transpose $10
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_LoopEnd Snd_Deepspace_Ch0_Loop1
        m_Transpose $12
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_Transpose $0C
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_Transpose $16
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_Transpose $1C
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_Jump Snd_Deepspace_Ch0_Repeat1

Snd_Deepspace_Ch1:                      ; $8F29
        m_Envelope0 $03
        m_Envelope1 $1F
        m_Vibrato0 $08
        m_Vibrato1 $00
        m_Duty1

Snd_Deepspace_Ch1_Repeat1:              ; $8F32
        m_LoopStart $20

Snd_Deepspace_Ch1_Loop1:                ; $8F34
        .byte $39,$A7, $54,$01, $39,$A7, $54,$0B, $39,$A2, $54,$01, $39,$A2, $54,$06
        .byte $39,$A7, $54,$01, $39,$A2, $54,$0B, $39,$A2, $54,$01, $39,$A2, $54,$01
        m_LoopEnd Snd_Deepspace_Ch1_Loop1
        m_LoopStart $04

Snd_Deepspace_Ch1_Loop6:                ; $8F59
        m_LoopStart $20

Snd_Deepspace_Ch1_Loop2:                ; $8F5B
        .byte $0F,$02, $54,$01, $1B,$02, $54,$01
        m_LoopEnd Snd_Deepspace_Ch1_Loop2
        m_LoopStart $20

Snd_Deepspace_Ch1_Loop3:                ; $8F68
        .byte $14,$02, $54,$01, $20,$02, $54,$01
        m_LoopEnd Snd_Deepspace_Ch1_Loop3
        m_LoopStart $20

Snd_Deepspace_Ch1_Loop4:                ; $8F75
        .byte $15,$02, $54,$01, $21,$02, $54,$01
        m_LoopEnd Snd_Deepspace_Ch1_Loop4
        m_LoopStart $20

Snd_Deepspace_Ch1_Loop5:                ; $8F82
        .byte $0E,$02, $54,$01, $1A,$02, $54,$01
        m_LoopEnd Snd_Deepspace_Ch1_Loop5
        m_LoopEnd Snd_Deepspace_Ch1_Loop6
        m_Transpose $00
        m_Jump Snd_Deepspace_Ch1_Repeat1

Snd_Deepspace_Ch2:                      ; $8F95
        m_Vibrato0 $00
        m_Vibrato1 $00

Snd_Deepspace_Ch2_Repeat1:              ; $8F99
        m_Transpose $06
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_Transpose $00
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_Transpose $06
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_Transpose $0C
        m_Call Snd_Deepspace_Ch0_Phrase1
        m_Jump Snd_Deepspace_Ch2_Repeat1

Snd_Deepspace_Ch0_Phrase1:              ; $8FB0
        .byte $09,$DF, $09,$9F, $09,$8F, $13,$DF, $13,$9F, $13,$8F, $12,$DF, $12,$9F
        .byte $12,$8F, $0F,$DF, $0F,$9F, $0F,$8F, $0E,$DF, $0E,$9F, $0E,$8F, $16,$DF
        .byte $16,$9F, $16,$8F, $15,$DF, $15,$9F, $15,$8F, $11,$DF, $11,$9F, $11,$8F
        m_Return

Snd_Deepspace_Ch3:                      ; $8FE1
        m_Envelope0 $00

Snd_Deepspace_Ch3_Repeat1:              ; $8FE3
        m_Call Snd_Recca_Ch3_Phrase2
        m_Jump Snd_Deepspace_Ch3_Repeat1

Snd_Deepspace_Ch4:                      ; $8FE9
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $3E

Snd_Deepspace_Ch4_Loop1:                ; $8FF1
        .byte $00,$13
        m_LoopEnd Snd_Deepspace_Ch4_Loop1
        m_Call Snd_Recca_Ch4_Phrase5
        m_Call Snd_Recca_Ch4_Phrase5
        m_LoopStart $1F

Snd_Deepspace_Ch4_Loop2:                ; $8FFE
        m_Call Snd_Deepspace_Ch4_Phrase1
        .byte $04,$09, $10,$04, $0C,$04
        m_LoopEnd Snd_Deepspace_Ch4_Loop2
        m_Call Snd_Deepspace_Ch4_Phrase1
        m_Call Snd_Recca_Ch4_Phrase5
        m_LoopStart $1F

Snd_Deepspace_Ch4_Loop3:                ; $9012
        m_Call Snd_Deepspace_Ch4_Phrase2
        .byte $04,$04, $60,$04, $10,$04, $0C,$04
        m_LoopEnd Snd_Deepspace_Ch4_Loop3
        m_Call Snd_Deepspace_Ch4_Phrase2
        m_Call Snd_Recca_Ch4_Phrase5
        m_Jump Snd_Deepspace_Ch4

Snd_Deepspace_Ch4_Phrase1:              ; $9029
        .byte $00,$13, $04,$0E, $08,$04, $00,$04, $08,$04, $10,$09
        m_Return

Snd_Deepspace_Ch4_Phrase2:              ; $9036
        .byte $00,$04, $58,$04, $5C,$04, $60,$04, $04,$04, $64,$04, $68,$04, $08,$04
        .byte $00,$04, $08,$04, $10,$04, $64,$04
        m_Return

Snd_Elm39_Ch0:                          ; $904F
        m_Tempo $03
        m_Envelope0 $10
        m_Envelope2 $11
        m_Vibrato0 $00
        m_Vibrato1 $09

Snd_Elm39_Ch0_Repeat1:                  ; $9059
        m_Envelope1 $12
        m_Duty2
        m_LoopStart $2D

Snd_Elm39_Ch0_Loop1:                    ; $905E
        m_Call Snd_Elm39_Ch0_Phrase1
        .byte $0E,$01
        m_LoopEnd Snd_Elm39_Ch0_Loop1
        .byte $09,$03, $0A,$01, $0B,$01, $0C,$01
        m_LoopStart $08

Snd_Elm39_Ch0_Loop2:                    ; $9070
        m_Call Snd_Elm39_Ch0_Phrase2
        m_LoopEnd Snd_Elm39_Ch0_Loop2
        .byte $10,$22, $54,$01, $09,$22, $54,$01, $09,$22, $54,$06, $15,$22, $54,$01
        .byte $11,$22, $54,$01, $10,$22, $54,$06
        m_LoopStart $04

Snd_Elm39_Ch0_Loop3:                    ; $9090
        m_Call Snd_Elm39_Ch0_Phrase3
        m_Call Snd_Elm39_Ch0_Phrase4
        m_LoopEnd Snd_Elm39_Ch0_Loop3
        m_Duty2
        m_LoopStart $16

Snd_Elm39_Ch0_Loop4:                    ; $909C
        m_Call Snd_Elm39_Ch0_Phrase1
        .byte $0E,$01
        m_LoopEnd Snd_Elm39_Ch0_Loop4
        .byte $09,$03, $0A,$01, $0B,$01, $0C,$01, $0D,$00
        m_Call Snd_Elm39_Ch0_Phrase5
        m_Call Snd_Elm39_Ch0_Phrase5
        m_Call Snd_Elm39_Ch0_Phrase6
        m_Call Snd_Elm39_Ch0_Phrase6
        m_LoopStart $02

Snd_Elm39_Ch0_Loop5:                    ; $90BC
        .byte $09,$04, $3E,$41, $54,$03
        m_LoopEnd Snd_Elm39_Ch0_Loop5
        m_LoopStart $04

Snd_Elm39_Ch0_Loop6:                    ; $90C7
        m_Call Snd_Elm39_Ch0_Phrase3
        m_Call Snd_Elm39_Ch0_Phrase4
        m_LoopEnd Snd_Elm39_Ch0_Loop6
        m_LoopStart $04

Snd_Elm39_Ch0_Loop9:                    ; $90D2
        m_Transpose $21
        .byte $54,$04
        m_Call Snd_Elm39_Ch0_Phrase2
        m_Call Snd_Elm39_Ch0_Phrase2
        .byte $10,$22, $54,$01
        m_Transpose $04
        m_Duty2
        m_LoopStart $03

Snd_Elm39_Ch0_Loop7:                    ; $90E5
        m_Call Snd_Elm39_Ch0_Phrase6
        m_LoopEnd Snd_Elm39_Ch0_Loop7
        m_LoopStart $03

Snd_Elm39_Ch0_Loop8:                    ; $90ED
        .byte $09,$04, $3E,$41, $54,$02
        m_LoopEnd Snd_Elm39_Ch0_Loop8
        m_Call Snd_Elm39_Ch0_Phrase4
        m_LoopEnd Snd_Elm39_Ch0_Loop9
        m_LoopStart $04

Snd_Elm39_Ch0_Loop12:                   ; $90FE
        m_Transpose $1E
        .byte $54,$04
        m_Call Snd_Elm39_Ch0_Phrase2
        m_Call Snd_Elm39_Ch0_Phrase2
        .byte $10,$22, $54,$01
        m_Transpose $01
        m_Duty2
        m_LoopStart $03

Snd_Elm39_Ch0_Loop10:                   ; $9111
        m_Call Snd_Elm39_Ch0_Phrase6
        m_LoopEnd Snd_Elm39_Ch0_Loop10
        m_LoopStart $03

Snd_Elm39_Ch0_Loop11:                   ; $9119
        .byte $09,$04, $3E,$41, $54,$02
        m_LoopEnd Snd_Elm39_Ch0_Loop11
        m_Call Snd_Elm39_Ch0_Phrase4
        m_LoopEnd Snd_Elm39_Ch0_Loop12
        m_LoopStart $04

Snd_Elm39_Ch0_Loop13:                   ; $912A
        m_Call Snd_Elm39_Ch0_Phrase3
        m_Call Snd_Elm39_Ch0_Phrase4
        m_LoopEnd Snd_Elm39_Ch0_Loop13
        m_Envelope1 $1D
        m_LoopStart $02

Snd_Elm39_Ch0_Loop14:                   ; $9137
        .byte $54,$04
        m_Call Snd_Elm39_Ch0_Phrase2
        m_Call Snd_Elm39_Ch0_Phrase2
        .byte $10,$22, $54,$01
        m_LoopEnd Snd_Elm39_Ch0_Loop14
        m_Call Snd_Elm39_Ch0_Phrase5
        m_Call Snd_Elm39_Ch0_Phrase5
        m_Call Snd_Elm39_Ch0_Phrase6
        m_Call Snd_Elm39_Ch0_Phrase6
        .byte $54,$12
        m_Jump Snd_Elm39_Ch0_Repeat1

Snd_Elm39_Ch0_Phrase1:                  ; $9157
        .byte $09,$03, $0A,$01, $0B,$01, $0C,$01, $0D,$01
        m_Return

Snd_Elm39_Ch0_Phrase2:                  ; $9162
        m_Duty0
        .byte $10,$22, $54,$01, $09,$22, $54,$01, $09,$22, $54,$06, $15,$22, $54,$01
        .byte $09,$22, $54,$01, $0A,$22, $54,$06, $09,$22, $54,$01, $09,$22, $54,$01
        .byte $09,$22, $54,$01, $0A,$22, $54,$01, $09,$22, $54,$06, $11,$22, $54,$01
        m_Return

Snd_Elm39_Ch0_Phrase6:                  ; $9194
        .byte $09,$04, $3E,$47, $54,$01, $3E,$41, $54,$02, $3E,$43, $54,$05
        m_Return

Snd_Elm39_Ch0_Phrase4:                  ; $91A3
        m_Duty0
        .byte $11,$C4, $10,$CB, $0F,$CB, $0E,$CA
        m_Return

Snd_Elm39_Ch0_Phrase3:                  ; $91AD
        m_Envelope1 $1D
        m_Transpose $1D
        .byte $54,$04
        m_Call Snd_Elm39_Ch0_Phrase2
        m_Call Snd_Elm39_Ch0_Phrase2
        .byte $10,$22, $54,$01

Snd_Elm39_Ch0_Phrase5:                  ; $91BD
        m_Duty2
        m_Transpose $00
        m_LoopStart $03

Snd_Elm39_Ch0_Loop15:                   ; $91C2
        m_Call Snd_Elm39_Ch0_Phrase6
        m_LoopEnd Snd_Elm39_Ch0_Loop15
        m_LoopStart $03

Snd_Elm39_Ch0_Loop16:                   ; $91CA
        .byte $09,$04, $3E,$41, $54,$02
        m_LoopEnd Snd_Elm39_Ch0_Loop16
        m_Return

Snd_Elm39_Ch1:                          ; $91D4
        m_Envelope0 $10
        m_Envelope1 $12
        m_Envelope2 $11
        m_Envelope3 $05
        m_Vibrato0 $00
        m_Vibrato1 $09

Snd_Elm39_Ch1_Repeat1:                  ; $91E0
        m_Duty2
        m_LoopStart $40

Snd_Elm39_Ch1_Loop1:                    ; $91E3
        m_Call Snd_Elm39_Ch1_Phrase1
        m_LoopEnd Snd_Elm39_Ch1_Loop1
        m_LoopStart $04

Snd_Elm39_Ch1_Loop2:                    ; $91EB
        m_Call Snd_Elm39_Ch1_Phrase2
        m_LoopEnd Snd_Elm39_Ch1_Loop2
        m_Duty2
        m_LoopStart $20

Snd_Elm39_Ch1_Loop3:                    ; $91F4
        m_Call Snd_Elm39_Ch1_Phrase1
        m_LoopEnd Snd_Elm39_Ch1_Loop3
        m_LoopStart $04

Snd_Elm39_Ch1_Loop4:                    ; $91FC
        m_Call Snd_Elm39_Ch1_Phrase2
        m_LoopEnd Snd_Elm39_Ch1_Loop4
        m_Transpose $04
        m_LoopStart $04

Snd_Elm39_Ch1_Loop5:                    ; $9206
        m_Call Snd_Elm39_Ch1_Phrase2
        m_LoopEnd Snd_Elm39_Ch1_Loop5
        m_Transpose $01
        m_LoopStart $04

Snd_Elm39_Ch1_Loop6:                    ; $9210
        m_Call Snd_Elm39_Ch1_Phrase2
        m_LoopEnd Snd_Elm39_Ch1_Loop6
        m_Transpose $00
        m_Call Snd_Elm39_Ch1_Phrase2
        m_Call Snd_Elm39_Ch1_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Call Snd_Recca_Ch3_Phrase1
        m_LoopStart $10

Snd_Elm39_Ch1_Loop7:                    ; $9226
        m_Call Snd_Elm39_Ch1_Phrase1
        m_LoopEnd Snd_Elm39_Ch1_Loop7
        m_Jump Snd_Elm39_Ch1_Repeat1

Snd_Elm39_Ch1_Phrase1:                  ; $922F
        .byte $11,$03, $12,$03, $13,$03, $14,$03, $15,$03
        m_Return

Snd_Elm39_Ch1_Phrase2:                  ; $923A
        m_Call Snd_Elm39_Ch0_Phrase2
        m_Call Snd_Elm39_Ch0_Phrase2
        .byte $10,$22, $54,$01, $09,$22, $54,$01
        m_LoopStart $02

Snd_Elm39_Ch1_Loop8:                    ; $924A
        m_Duty3
        .byte $0C,$84, $0B,$98, $0A,$98, $09,$98
        m_LoopEnd Snd_Elm39_Ch1_Loop8
        m_Return

Snd_Elm39_Ch2:                          ; $9257
        m_Vibrato0 $00

Snd_Elm39_Ch2_Repeat1:                  ; $9259
        m_LoopStart $08

Snd_Elm39_Ch2_Loop1:                    ; $925B
        .byte $2D,$00, $09,$03, $21,$00, $09,$03, $2D,$00, $54,$03, $21,$00, $54,$03
        .byte $2D,$00, $09,$03, $2D,$00, $09,$03, $22,$00, $0A,$03, $2D,$00, $0A,$03
        .byte $21,$00, $09,$03, $2D,$00, $09,$03, $2D,$00, $54,$03, $21,$00, $54,$03
        .byte $2D,$00, $09,$03, $2D,$00, $09,$03, $22,$00, $0A,$03, $2D,$00, $0A,$03
        m_LoopEnd Snd_Elm39_Ch2_Loop1
        m_LoopStart $1C

Snd_Elm39_Ch2_Loop2:                    ; $92A0
        m_Call Snd_Elm39_Ch2_Phrase1
        m_LoopEnd Snd_Elm39_Ch2_Loop2
        m_LoopStart $04

Snd_Elm39_Ch2_Loop3:                    ; $92A8
        m_Call Snd_Elm39_Ch2_Phrase2
        m_LoopEnd Snd_Elm39_Ch2_Loop3
        m_LoopStart $10

Snd_Elm39_Ch2_Loop4:                    ; $92B0
        m_Call Snd_Elm39_Ch2_Phrase1
        m_LoopEnd Snd_Elm39_Ch2_Loop4
        m_Transpose $04
        m_LoopStart $10

Snd_Elm39_Ch2_Loop5:                    ; $92BA
        m_Call Snd_Elm39_Ch2_Phrase1
        m_LoopEnd Snd_Elm39_Ch2_Loop5
        m_Transpose $01
        m_LoopStart $10

Snd_Elm39_Ch2_Loop6:                    ; $92C4
        m_Call Snd_Elm39_Ch2_Phrase1
        m_LoopEnd Snd_Elm39_Ch2_Loop6
        m_Transpose $00
        m_LoopStart $08

Snd_Elm39_Ch2_Loop7:                    ; $92CE
        m_Call Snd_Elm39_Ch2_Phrase1
        m_LoopEnd Snd_Elm39_Ch2_Loop7
        m_LoopStart $10

Snd_Elm39_Ch2_Loop8:                    ; $92D6
        m_Call Snd_Elm39_Ch2_Phrase2
        m_LoopEnd Snd_Elm39_Ch2_Loop8
        m_Jump Snd_Elm39_Ch2_Repeat1

Snd_Elm39_Ch2_Phrase2:                  ; $92DF
        .byte $2D,$00, $54,$08, $2D,$00, $54,$08, $2D,$00, $54,$03, $2D,$00, $54,$08
        .byte $2D,$00, $54,$08, $2D,$00, $54,$03, $2D,$00, $54,$08, $2D,$00, $54,$03
        .byte $2D,$00, $54,$08, $2D,$00, $54,$03
        m_Return

Snd_Elm39_Ch2_Phrase1:                  ; $9308
        .byte $2D,$00, $15,$02, $54,$00, $15,$04, $2D,$00, $54,$03, $15,$02, $54,$01
        .byte $2D,$00, $09,$03, $2D,$00, $09,$03, $16,$04, $2D,$00, $13,$03, $15,$02
        .byte $54,$01, $2D,$00, $15,$03, $2D,$00, $09,$03, $15,$01, $54,$02, $2D,$00
        .byte $09,$03, $2D,$00, $09,$03, $16,$04, $2D,$00, $13,$03
        m_Return

Snd_Elm39_Ch3:                          ; $9345
        m_Envelope0 $00

Snd_Hyde_Ch3_Phrase1:                   ; $9347
        .byte $02,$04, $01,$04, $02,$04, $01,$04, $0A,$04, $01,$04, $02,$04, $01,$04
        m_Jump Snd_Hyde_Ch3_Phrase1

Snd_Elm39_Ch4:                          ; $935A
        m_Call Snd_Recca_Ch3_Phrase1
        m_LoopStart $0E

Snd_Elm39_Ch4_Loop1:                    ; $935F
        .byte $00,$13
        m_LoopEnd Snd_Elm39_Ch4_Loop1
        m_Call Snd_Recca_Ch4_Phrase5
        m_Call Snd_Recca_Ch4_Phrase5
        m_LoopStart $07

Snd_Elm39_Ch4_Loop2:                    ; $936C
        m_Call Snd_Elm39_Ch4_Phrase1
        m_LoopEnd Snd_Elm39_Ch4_Loop2
        m_Call Snd_Elm39_Ch4_Phrase2
        m_LoopStart $0F

Snd_Elm39_Ch4_Loop3:                    ; $9377
        m_Call Snd_Elm39_Ch4_Phrase1
        m_LoopEnd Snd_Elm39_Ch4_Loop3
        m_Call Snd_Elm39_Ch4_Phrase2
        m_LoopStart $04

Snd_Elm39_Ch4_Loop4:                    ; $9382
        m_Call Snd_Elm39_Ch4_Phrase1
        m_LoopEnd Snd_Elm39_Ch4_Loop4
        m_LoopStart $03

Snd_Elm39_Ch4_Loop5:                    ; $938A
        m_Call Snd_Elm39_Ch4_Phrase1
        m_LoopEnd Snd_Elm39_Ch4_Loop5
        m_Call Snd_Jetter_Ch2_Phrase1
        m_LoopStart $0F

Snd_Elm39_Ch4_Loop6:                    ; $9395
        m_Call Snd_Elm39_Ch4_Phrase1
        m_LoopEnd Snd_Elm39_Ch4_Loop6
        m_Call Snd_Elm39_Ch4_Phrase2
        m_LoopStart $0F

Snd_Elm39_Ch4_Loop7:                    ; $93A0
        m_Call Snd_Elm39_Ch4_Phrase1
        m_LoopEnd Snd_Elm39_Ch4_Loop7
        m_Call Snd_Elm39_Ch4_Phrase2
        m_LoopStart $0F

Snd_Elm39_Ch4_Loop8:                    ; $93AB
        m_Call Snd_Elm39_Ch4_Phrase1
        m_LoopEnd Snd_Elm39_Ch4_Loop8
        m_Call Snd_Elm39_Ch4_Phrase2
        m_LoopStart $07

Snd_Elm39_Ch4_Loop9:                    ; $93B6
        m_Call Snd_Elm39_Ch4_Phrase1
        m_LoopEnd Snd_Elm39_Ch4_Loop9
        m_Call Snd_Elm39_Ch4_Phrase2
        m_LoopStart $10

Snd_Elm39_Ch4_Loop10:                   ; $93C1
        m_Call Snd_Elm39_Ch4_Phrase1
        m_LoopEnd Snd_Elm39_Ch4_Loop10
        m_Jump Snd_Elm39_Ch4

Snd_Elm39_Ch4_Phrase2:                  ; $93CA
        .byte $00,$13, $04,$0E, $08,$04
        m_Call Snd_Recca_Ch4_Phrase5
        m_Call Snd_Recca_Ch4_Phrase5
        m_Return

Snd_Elm39_Ch4_Phrase1:                  ; $93D7
        .byte $00,$13, $04,$0E, $08,$04, $00,$04, $08,$0E, $04,$09, $00,$09
        m_Return

Snd_Recca_Ch0:                          ; $93E6
        m_Tempo $03
        m_Envelope0 $19
        m_Envelope1 $10
        m_Envelope2 $03
        m_Vibrato0 $08
        m_Vibrato1 $07

Snd_Recca_Ch0_Repeat1:                  ; $93F2
        m_Transpose $00
        m_Duty1
        m_LoopStart $02

Snd_Recca_Ch0_Loop2:                    ; $93F7
        m_LoopStart $02

Snd_Recca_Ch0_Loop1:                    ; $93F9
        .byte $22,$13, $22,$3D, $22,$3D, $21,$13, $21,$3D, $21,$3D, $20,$13, $20,$3D
        .byte $20,$3D, $1F,$13, $1F,$3D, $1F,$3D
        m_LoopEnd Snd_Recca_Ch0_Loop1
        m_Transpose $0C
        m_LoopEnd Snd_Recca_Ch0_Loop2
        m_Transpose $05
        m_LoopStart $04

Snd_Recca_Ch0_Loop3:                    ; $941D
        m_Call Snd_Recca_Ch0_Phrase1
        .byte $15,$B3
        m_LoopEnd Snd_Recca_Ch0_Loop3
        m_Jump Snd_Recca_Ch0_Repeat1

; no reader found: $9428-$943F
; Two phrases of notes that no stream calls.
        .byte $30, $09, $2F, $09, $32, $0E, $30, $09, $30, $04, $2F, $09, $33, $09, $32, $09
        .byte $FE, $30, $09, $2F, $09, $32, $13, $FE

Snd_Recca_Ch0_Phrase1:                  ; $9440
        .byte $09,$B8, $0A,$B8, $0B,$B8, $0C,$B8, $0D,$B8, $0E,$B8, $0F,$B8, $10,$B8
        .byte $11,$B8, $12,$B8, $13,$B8, $14,$B8
        m_Return

Snd_Recca_Ch1:                          ; $9459
        m_Envelope0 $05
        m_Envelope1 $10
        m_Vibrato0 $05
        m_Vibrato1 $07
        m_Duty0

Snd_Recca_Ch1_Repeat1:                  ; $9462
        m_Transpose $E8
        m_LoopStart $02

Snd_Recca_Ch1_Loop2:                    ; $9466
        m_LoopStart $2A

Snd_Recca_Ch1_Loop1:                    ; $9468
        .byte $33,$02, $54,$01, $27,$02, $54,$01, $33,$02, $54,$01
        m_LoopEnd Snd_Recca_Ch1_Loop1
        .byte $33,$02, $54,$01, $27,$02, $54,$01
        m_Transpose $00
        m_LoopEnd Snd_Recca_Ch1_Loop2
        m_LoopStart $04

Snd_Recca_Ch1_Loop3:                    ; $9486
        m_Call Snd_Recca_Ch0_Phrase1
        .byte $15,$B3
        m_LoopEnd Snd_Recca_Ch1_Loop3
        m_Jump Snd_Recca_Ch1_Repeat1

Snd_Recca_Ch2:                          ; $9491
        m_Vibrato0 $00

Snd_Recca_Ch2_Repeat1:                  ; $9493
        .byte $18,$44, $0C,$44, $18,$44, $54,$04, $15,$44, $54,$04, $16,$44, $18,$44
        .byte $0C,$04, $18,$44, $11,$49, $12,$44, $54,$04, $13,$44, $54,$04
        m_Jump Snd_Recca_Ch2_Repeat1

Snd_Recca_Ch3:                          ; $94B4
        m_Envelope0 $00
        m_Call Snd_Recca_Ch3_Phrase1

Snd_Recca_Ch3_Repeat1:                  ; $94B9
        m_Call Snd_Recca_Ch3_Phrase2
        m_Jump Snd_Recca_Ch3_Repeat1

Snd_Recca_Ch3_Phrase2:                  ; $94BF
        .byte $02,$04, $0A,$04, $02,$04, $0A,$04, $02,$04, $01,$04, $0A,$04, $0A,$04
        m_Return

Snd_Recca_Ch4:                          ; $94D0
        m_LoopStart $07

Snd_Recca_Ch4_Loop1:                    ; $94D2
        m_Call Snd_Recca_Ch4_Phrase1
        .byte $00,$09, $64,$04, $68,$04, $00,$01, $68,$02, $6C,$0E
        m_LoopEnd Snd_Recca_Ch4_Loop1
        m_Call Snd_Recca_Ch4_Phrase1
        m_Call Snd_Recca_Ch4_Phrase2

Snd_Recca_Ch4_Repeat1:                  ; $94EA
        m_LoopStart $07

Snd_Recca_Ch4_Loop2:                    ; $94EC
        m_Call Snd_Recca_Ch4_Phrase3
        m_LoopEnd Snd_Recca_Ch4_Loop2
        .byte $00,$13
        m_Call Snd_Recca_Ch4_Phrase4
        m_Jump Snd_Recca_Ch4_Repeat1

Snd_Recca_Ch4_Phrase1:                  ; $94FA
        .byte $00,$01, $24,$11, $00,$0E, $68,$04
        m_Return

Snd_Recca_Ch4_Phrase3:                  ; $9503
        .byte $00,$01, $24,$11, $04,$09, $10,$04, $24,$04, $00,$01, $68,$02, $08,$04
        .byte $24,$09, $04,$04, $64,$04, $68,$04, $08,$04
        m_Return

Snd_Recca_Ch4_Phrase4:                  ; $951E
        .byte $04,$09, $54,$04, $10,$04

Snd_Recca_Ch4_Phrase2:                  ; $9524
        m_LoopStart $02

Snd_Recca_Ch4_Loop3:                    ; $9526
        m_Call Snd_Recca_Ch4_Phrase5
        m_LoopEnd Snd_Recca_Ch4_Loop3
        m_Return

Snd_Mom_Ch0:                            ; $952D
        m_Tempo $03
        m_Envelope0 $1A
        m_Envelope1 $10
        m_Envelope2 $1B
        m_Envelope3 $03
        m_Vibrato0 $06
        m_Vibrato1 $05
        m_Duty1

Snd_Mom_Ch0_Repeat1:                    ; $953C
        m_LoopStart $04

Snd_Mom_Ch0_Loop1:                      ; $953E
        m_Call Snd_Mom_Ch0_Phrase1
        m_Call Snd_Mom_Ch0_Phrase2
        m_LoopEnd Snd_Mom_Ch0_Loop1
        m_LoopStart $04

Snd_Mom_Ch0_Loop2:                      ; $9549
        m_Call Snd_Mom_Ch0_Phrase3
        m_LoopEnd Snd_Mom_Ch0_Loop2
        m_Duty0
        m_LoopStart $08

Snd_Mom_Ch0_Loop3:                      ; $9552
        m_Call Snd_Mom_Ch0_Phrase4
        m_LoopEnd Snd_Mom_Ch0_Loop3
        m_Transpose $04
        m_LoopStart $08

Snd_Mom_Ch0_Loop4:                      ; $955C
        m_Call Snd_Mom_Ch0_Phrase4
        m_LoopEnd Snd_Mom_Ch0_Loop4
        m_Transpose $00
        m_LoopStart $08

Snd_Mom_Ch0_Loop6:                      ; $9566
        m_Call Snd_Mom_Ch0_Phrase5
        m_LoopStart $03

Snd_Mom_Ch0_Loop5:                      ; $956B
        .byte $54,$09
        m_Call Snd_Mom_Ch0_Phrase6
        m_Call Snd_Mom_Ch0_Phrase7
        m_Call Snd_Mom_Ch0_Phrase7
        m_Call Snd_Mom_Ch0_Phrase6
        m_LoopEnd Snd_Mom_Ch0_Loop5
        m_LoopEnd Snd_Mom_Ch0_Loop6
        m_Duty1
        m_Transpose $08
        m_LoopStart $02

Snd_Mom_Ch0_Loop7:                      ; $9584
        m_Call Snd_Mom_Ch0_Phrase1
        m_Call Snd_Mom_Ch0_Phrase2
        m_LoopEnd Snd_Mom_Ch0_Loop7
        m_LoopStart $04

Snd_Mom_Ch0_Loop8:                      ; $958F
        m_Call Snd_Mom_Ch0_Phrase3
        m_LoopEnd Snd_Mom_Ch0_Loop8
        m_Duty0
        m_LoopStart $08

Snd_Mom_Ch0_Loop9:                      ; $9598
        m_Call Snd_Mom_Ch0_Phrase4
        m_LoopEnd Snd_Mom_Ch0_Loop9
        m_Transpose $00
        m_LoopStart $08

Snd_Mom_Ch0_Loop10:                     ; $95A2
        m_Call Snd_Mom_Ch0_Phrase4
        m_LoopEnd Snd_Mom_Ch0_Loop10
        m_LoopStart $08

Snd_Mom_Ch0_Loop12:                     ; $95AA
        m_Transpose $08
        m_Call Snd_Mom_Ch0_Phrase5
        m_Transpose $00
        m_LoopStart $03

Snd_Mom_Ch0_Loop11:                     ; $95B3
        .byte $54,$09
        m_Call Snd_Mom_Ch0_Phrase6
        m_Call Snd_Mom_Ch0_Phrase7
        m_Call Snd_Mom_Ch0_Phrase7
        m_Call Snd_Mom_Ch0_Phrase6
        m_LoopEnd Snd_Mom_Ch0_Loop11
        m_LoopEnd Snd_Mom_Ch0_Loop12
        m_Transpose $00
        m_Jump Snd_Mom_Ch0_Repeat1

Snd_Mom_Ch0_Phrase3:                    ; $95CC
        .byte $29,$8F, $29,$BF, $29,$BF, $2D,$8F, $2D,$B7, $2C,$8F, $2C,$B7, $29,$8F
        .byte $29,$BF, $29,$BF, $2E,$8F, $2E,$B7, $28,$8F, $28,$B7
        m_Return

Snd_Mom_Ch1:                            ; $95E9
        m_Envelope0 $1A
        m_Envelope1 $10
        m_Envelope2 $1B
        m_Envelope3 $03
        m_Vibrato0 $00
        m_Duty1
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $04

Snd_Mom_Ch1_Loop3:                      ; $95F9
        m_LoopStart $02

Snd_Mom_Ch1_Loop1:                      ; $95FB
        m_Call Snd_Mom_Ch0_Phrase5
        m_Transpose $F4
        m_LoopEnd Snd_Mom_Ch1_Loop1
        m_Transpose $00
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $F5
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $00
        m_LoopStart $02

Snd_Mom_Ch1_Loop2:                      ; $9611
        m_Call Snd_Mom_Ch0_Phrase5
        m_Transpose $F4
        m_LoopEnd Snd_Mom_Ch1_Loop2
        m_Transpose $01
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $F4
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $00
        m_LoopEnd Snd_Mom_Ch1_Loop3

Snd_Mom_Ch1_Repeat1:                    ; $9628
        m_Duty0
        m_LoopStart $10

Snd_Mom_Ch1_Loop4:                      ; $962B
        m_Call Snd_Mom_Ch0_Phrase4
        m_LoopEnd Snd_Mom_Ch1_Loop4
        m_LoopStart $02

Snd_Mom_Ch1_Loop5:                      ; $9633
        m_Call Snd_Mom_Ch0_Phrase5
        m_Call Snd_Jetter_Ch4_Phrase6
        m_LoopEnd Snd_Mom_Ch1_Loop5
        m_LoopStart $08

Snd_Mom_Ch1_Loop6:                      ; $963E
        m_Call Snd_Mom_Ch0_Phrase4
        m_LoopEnd Snd_Mom_Ch1_Loop6
        m_Transpose $06
        m_LoopStart $54

Snd_Mom_Ch1_Loop7:                      ; $9648
        m_Call Snd_Mom_Ch0_Phrase6
        m_Call Snd_Mom_Ch0_Phrase7
        m_LoopEnd Snd_Mom_Ch1_Loop7
        m_Call Snd_Mom_Ch0_Phrase6
        m_Call Snd_Mom_Ch0_Phrase7
        m_Call Snd_Mom_Ch0_Phrase6
        m_Transpose $08
        m_Duty1
        m_LoopStart $04

Snd_Mom_Ch1_Loop10:                     ; $965F
        m_LoopStart $02

Snd_Mom_Ch1_Loop8:                      ; $9661
        m_Call Snd_Mom_Ch0_Phrase5
        m_Transpose $FC
        m_LoopEnd Snd_Mom_Ch1_Loop8
        m_Transpose $08
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $FD
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $08
        m_LoopStart $02

Snd_Mom_Ch1_Loop9:                      ; $9677
        m_Call Snd_Mom_Ch0_Phrase5
        m_Transpose $FC
        m_LoopEnd Snd_Mom_Ch1_Loop9
        m_Transpose $09
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $FC
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $08
        m_LoopEnd Snd_Mom_Ch1_Loop10
        m_Duty0
        m_LoopStart $10

Snd_Mom_Ch1_Loop11:                     ; $9691
        m_Call Snd_Mom_Ch0_Phrase4
        m_LoopEnd Snd_Mom_Ch1_Loop11
        m_LoopStart $02

Snd_Mom_Ch1_Loop12:                     ; $9699
        m_Call Snd_Mom_Ch0_Phrase5
        m_Call Snd_Jetter_Ch4_Phrase6
        m_LoopEnd Snd_Mom_Ch1_Loop12
        m_LoopStart $08

Snd_Mom_Ch1_Loop13:                     ; $96A4
        m_Call Snd_Mom_Ch0_Phrase4
        m_LoopEnd Snd_Mom_Ch1_Loop13
        m_LoopStart $54

Snd_Mom_Ch1_Loop14:                     ; $96AC
        m_Call Snd_Mom_Ch0_Phrase6
        m_Call Snd_Mom_Ch0_Phrase7
        m_LoopEnd Snd_Mom_Ch1_Loop14
        m_Call Snd_Mom_Ch0_Phrase6
        m_Call Snd_Mom_Ch0_Phrase7
        m_Call Snd_Mom_Ch0_Phrase6
        m_Duty1
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $04

Snd_Mom_Ch1_Loop17:                     ; $96C4
        m_Transpose $08
        m_LoopStart $02

Snd_Mom_Ch1_Loop15:                     ; $96C8
        m_Call Snd_Mom_Ch0_Phrase5
        m_Transpose $FC
        m_LoopEnd Snd_Mom_Ch1_Loop15
        m_Transpose $08
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $FD
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $08
        m_LoopStart $02

Snd_Mom_Ch1_Loop16:                     ; $96DE
        m_Call Snd_Mom_Ch0_Phrase5
        m_Transpose $FC
        m_LoopEnd Snd_Mom_Ch1_Loop16
        m_Transpose $09
        m_Call Snd_Mom_Ch1_Phrase1
        m_Transpose $FC
        m_Call Snd_Mom_Ch1_Phrase1
        m_LoopEnd Snd_Mom_Ch1_Loop17
        m_Transpose $00
        m_Jump Snd_Mom_Ch1_Repeat1

Snd_Mom_Ch1_Phrase1:                    ; $96F8
        .byte $43,$42, $54,$01, $37,$42, $54,$01, $3C,$42, $54,$01, $40,$42, $54,$01
        .byte $24,$42, $54,$01, $2B,$42, $54,$01, $30,$42, $54,$01, $34,$42, $54,$01
        m_Return

Snd_Mom_Ch0_Phrase5:                    ; $9719
        .byte $45,$42, $54,$01, $38,$42, $54,$01, $3C,$42, $54,$01, $41,$42, $54,$01
        .byte $24,$42, $54,$01, $2E,$42, $54,$01, $30,$42, $54,$01, $35,$42, $54,$01
        m_Return

Snd_Mom_Ch0_Phrase4:                    ; $973A
        .byte $11,$62, $54,$01, $11,$62, $54,$01, $10,$62, $54,$01, $11,$62, $54,$01
        .byte $11,$62, $54,$01, $0C,$62, $54,$01, $11,$62, $54,$01, $11,$62, $54,$01
        m_Return

Snd_Mom_Ch0_Phrase6:                    ; $975B
        .byte $27,$20, $25,$20, $23,$20, $21,$20, $1F,$20
        m_Return

Snd_Mom_Ch0_Phrase7:                    ; $9766
        m_Call Snd_Mom_Ch0_Phrase6
        .byte $1D,$20, $1B,$20, $19,$20, $17,$20, $15,$20
        m_Return

Snd_Mom_Ch2:                            ; $9774
        m_Vibrato0 $00
        m_LoopStart $06

Snd_Mom_Ch2_Loop1:                      ; $9778
        m_Call Snd_Mom_Ch0_Phrase1
        m_Call Snd_Mom_Ch0_Phrase2
        m_LoopEnd Snd_Mom_Ch2_Loop1

Snd_Mom_Ch2_Repeat1:                    ; $9781
        m_Transpose $00
        m_LoopStart $04

Snd_Mom_Ch2_Loop2:                      ; $9785
        m_Call Snd_Mom_Ch0_Phrase1
        m_Call Snd_Mom_Ch0_Phrase2
        m_LoopEnd Snd_Mom_Ch2_Loop2
        m_LoopStart $80

Snd_Mom_Ch2_Loop3:                      ; $9790
        .byte $11,$01, $54,$02
        m_LoopEnd Snd_Mom_Ch2_Loop3
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Transpose $08
        m_LoopStart $08

Snd_Mom_Ch2_Loop4:                      ; $979E
        m_Call Snd_Mom_Ch0_Phrase1
        m_Transpose $FC
        m_Call Snd_Mom_Ch0_Phrase2
        m_Transpose $08
        m_LoopEnd Snd_Mom_Ch2_Loop4
        m_LoopStart $80

Snd_Mom_Ch2_Loop5:                      ; $97AD
        .byte $11,$01, $54,$02
        m_LoopEnd Snd_Mom_Ch2_Loop5
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $06

Snd_Mom_Ch2_Loop6:                      ; $97B9
        m_Transpose $08
        m_Call Snd_Mom_Ch0_Phrase1
        m_Transpose $FC
        m_Call Snd_Mom_Ch0_Phrase2
        m_LoopEnd Snd_Mom_Ch2_Loop6
        m_Jump Snd_Mom_Ch2_Repeat1

Snd_Mom_Ch0_Phrase1:                    ; $97C9
        .byte $11,$0F, $11,$7F, $11,$7F, $0C,$0F, $0C,$77, $0D,$0F, $0D,$77, $11,$0F
        .byte $11,$7F, $11,$7F
        m_Return

Snd_Mom_Ch0_Phrase2:                    ; $97DE
        .byte $19,$0F, $19,$77, $18,$0F, $18,$77
        m_Return

Snd_Mom_Ch3:                            ; $97E7
        m_Envelope0 $00

Snd_Mom_Ch3_Repeat1:                    ; $97E9
        .byte $02,$04, $01,$04, $0A,$04, $01,$04, $02,$04, $0A,$04, $02,$04, $01,$04
        m_Jump Snd_Mom_Ch3_Repeat1

Snd_Mom_Ch4:                            ; $97FC
        m_Call Snd_Recca_Ch3_Phrase1
        m_LoopStart $0E

Snd_Mom_Ch4_Loop1:                      ; $9801
        .byte $00,$13
        m_LoopEnd Snd_Mom_Ch4_Loop1
        m_Call Snd_Recca_Ch4_Phrase5
        m_Call Snd_Recca_Ch4_Phrase5
        m_LoopStart $02

Snd_Mom_Ch4_Loop3:                      ; $980E
        m_LoopStart $07

Snd_Mom_Ch4_Loop2:                      ; $9810
        m_Call Snd_Mom_Ch4_Phrase1
        m_Call Snd_Mom_Ch4_Phrase2
        m_LoopEnd Snd_Mom_Ch4_Loop2
        m_Call Snd_Mom_Ch4_Phrase1
        m_Call Snd_Mom_Ch4_Phrase3
        m_LoopEnd Snd_Mom_Ch4_Loop3
        m_LoopStart $07

Snd_Mom_Ch4_Loop4:                      ; $9824
        m_Call Snd_Mom_Ch4_Phrase4
        m_Call Snd_Mom_Ch4_Phrase5
        m_LoopEnd Snd_Mom_Ch4_Loop4
        m_Call Snd_Mom_Ch4_Phrase4
        m_Call Snd_Mom_Ch4_Phrase3
        m_LoopStart $02

Snd_Mom_Ch4_Loop6:                      ; $9835
        m_LoopStart $07

Snd_Mom_Ch4_Loop5:                      ; $9837
        m_Call Snd_Mom_Ch4_Phrase1
        m_Call Snd_Mom_Ch4_Phrase2
        m_LoopEnd Snd_Mom_Ch4_Loop5
        m_Call Snd_Mom_Ch4_Phrase1
        m_Call Snd_Mom_Ch4_Phrase3
        m_LoopEnd Snd_Mom_Ch4_Loop6
        m_LoopStart $07

Snd_Mom_Ch4_Loop7:                      ; $984B
        m_Call Snd_Mom_Ch4_Phrase4
        m_Call Snd_Mom_Ch4_Phrase5
        m_LoopEnd Snd_Mom_Ch4_Loop7
        m_Call Snd_Mom_Ch4_Phrase4
        m_Call Snd_Mom_Ch4_Phrase3
        m_Jump Snd_Mom_Ch4

Snd_Recca_Ch4_Phrase5:                  ; $985D
        .byte $04,$04, $08,$04, $08,$04, $08,$04
        m_Return

Snd_Mom_Ch4_Phrase3:                    ; $9866
        m_Call Snd_Recca_Ch4_Phrase5
        .byte $04,$04, $0C,$04, $18,$02, $4C,$01, $14,$04
        m_Return

Snd_Mom_Ch4_Phrase1:                    ; $9874
        m_LoopStart $03

Snd_Mom_Ch4_Loop8:                      ; $9876
        .byte $00,$09, $68,$04, $64,$04, $04,$04, $60,$04, $10,$04, $5C,$04
        m_LoopEnd Snd_Mom_Ch4_Loop8
        m_Return

Snd_Mom_Ch4_Phrase2:                    ; $9888
        .byte $00,$09, $68,$04, $64,$04, $04,$04, $60,$04, $18,$02, $4C,$01, $14,$04
        m_Return

Snd_Mom_Ch4_Phrase4:                    ; $9899
        m_LoopStart $03

Snd_Mom_Ch4_Loop9:                      ; $989B
        .byte $00,$13, $04,$09, $10,$04, $68,$04
        m_LoopEnd Snd_Mom_Ch4_Loop9
        m_Return

Snd_Mom_Ch4_Phrase5:                    ; $98A7
        .byte $00,$13, $04,$09, $18,$02, $4C,$01, $14,$04
        m_Return

Snd_Jetter_Ch0:                         ; $98B2
        m_Tempo $03
        m_Envelope0 $18
        m_Envelope1 $0A
        m_Vibrato0 $08
        m_Vibrato1 $00
        m_Call Snd_Jetter_Ch0_Phrase1

Snd_Jetter_Ch0_Repeat1:                 ; $98BF
        m_LoopStart $04

Snd_Jetter_Ch0_Loop1:                   ; $98C1
        m_Duty0
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase3
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase2
        m_LoopEnd Snd_Jetter_Ch0_Loop1
        m_Duty1
        m_Transpose $F9
        m_LoopStart $04

Snd_Jetter_Ch0_Loop3:                   ; $98D6
        m_Call Snd_Recca_Ch3_Phrase1
        m_LoopStart $04

Snd_Jetter_Ch0_Loop2:                   ; $98DB
        m_Call Snd_Jetter_Ch0_Phrase4
        m_LoopEnd Snd_Jetter_Ch0_Loop2
        m_LoopEnd Snd_Jetter_Ch0_Loop3
        m_Transpose $00
        m_LoopStart $04

Snd_Jetter_Ch0_Loop4:                   ; $98E8
        m_Duty0
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase3
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase2
        m_LoopEnd Snd_Jetter_Ch0_Loop4
        m_Transpose $F9
        m_LoopStart $02

Snd_Jetter_Ch0_Loop6:                   ; $98FC
        m_Call Snd_Recca_Ch3_Phrase1
        m_LoopStart $04

Snd_Jetter_Ch0_Loop5:                   ; $9901
        m_Call Snd_Jetter_Ch0_Phrase4
        m_LoopEnd Snd_Jetter_Ch0_Loop5
        m_LoopEnd Snd_Jetter_Ch0_Loop6
        m_Transpose $00
        m_LoopStart $08

Snd_Jetter_Ch0_Loop7:                   ; $990E
        m_Duty0
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase3
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase2
        m_LoopEnd Snd_Jetter_Ch0_Loop7
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $10

Snd_Jetter_Ch0_Loop8:                   ; $9923
        m_Call Snd_Jetter_Ch0_Phrase2
        m_LoopEnd Snd_Jetter_Ch0_Loop8
        m_Jump Snd_Jetter_Ch0_Repeat1

Snd_Jetter_Ch0_Phrase2:                 ; $992C
        .byte $2D,$09, $54,$04, $2C,$09, $54,$04, $27,$09, $54,$04, $2D,$0E, $2C,$07
        .byte $54,$01, $27,$07, $54,$01
        m_Return

Snd_Jetter_Ch0_Phrase3:                 ; $9943
        .byte $54,$09, $2D,$07, $54,$01, $2C,$05, $54,$03, $27,$07, $54,$01, $2D,$0E
        .byte $2C,$09, $54,$04, $27,$07, $54,$01
        m_Return

Snd_Jetter_Ch1:                         ; $995C
        m_Envelope0 $18
        m_Envelope1 $1F
        m_Vibrato0 $05
        m_Call Snd_Jetter_Ch0_Phrase1

Snd_Jetter_Ch1_Repeat1:                 ; $9965
        m_Duty3
        m_Transpose $F0
        m_LoopStart $04

Snd_Jetter_Ch1_Loop1:                   ; $996A
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase3
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase2
        m_LoopEnd Snd_Jetter_Ch1_Loop1
        m_Transpose $00
        m_LoopStart $10

Snd_Jetter_Ch1_Loop2:                   ; $997D
        m_Call Snd_Jetter_Ch1_Phrase1
        m_LoopEnd Snd_Jetter_Ch1_Loop2
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Transpose $F0
        m_LoopStart $04

Snd_Jetter_Ch1_Loop3:                   ; $998D
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase3
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase2
        m_LoopEnd Snd_Jetter_Ch1_Loop3
        m_Transpose $00
        m_LoopStart $10

Snd_Jetter_Ch1_Loop4:                   ; $99A0
        m_Call Snd_Jetter_Ch1_Phrase1
        m_LoopEnd Snd_Jetter_Ch1_Loop4
        m_Transpose $F0
        m_LoopStart $08

Snd_Jetter_Ch1_Loop5:                   ; $99AA
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase3
        m_Call Snd_Jetter_Ch0_Phrase2
        m_Call Snd_Jetter_Ch0_Phrase2
        m_LoopEnd Snd_Jetter_Ch1_Loop5
        m_Call Snd_Jetter_Ch0_Phrase1
        m_LoopStart $10

Snd_Jetter_Ch1_Loop6:                   ; $99BE
        m_Call Snd_Jetter_Ch0_Phrase2
        m_LoopEnd Snd_Jetter_Ch1_Loop6
        m_Jump Snd_Jetter_Ch1_Repeat1

Snd_Jetter_Ch1_Phrase1:                 ; $99C7
        .byte $54,$04
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Call Snd_Jetter_Ch1_Phrase3
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Call Snd_Jetter_Ch1_Phrase3
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Call Snd_Jetter_Ch1_Phrase3
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Call Snd_Jetter_Ch1_Phrase3
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Call Snd_Jetter_Ch1_Phrase3
        m_Call Snd_Jetter_Ch1_Phrase2
        m_Return

Snd_Jetter_Ch1_Phrase2:                 ; $99F7
        .byte $29,$20, $28,$20, $27,$20, $26,$20, $25,$20
        m_Return

Snd_Jetter_Ch1_Phrase3:                 ; $9A02
        .byte $24,$20, $23,$20, $22,$20, $21,$20, $20,$20
        m_Return

Snd_Jetter_Ch2:                         ; $9A0D
        m_Vibrato0 $00
        m_LoopStart $07

Snd_Jetter_Ch2_Loop1:                   ; $9A11
        m_Call Snd_Jetter_Ch0_Phrase4
        m_LoopEnd Snd_Jetter_Ch2_Loop1
        m_Call Snd_Jetter_Ch2_Phrase1

Snd_Jetter_Ch2_Repeat1:                 ; $9A1A
        m_LoopStart $60

Snd_Jetter_Ch2_Loop2:                   ; $9A1C
        m_Call Snd_Jetter_Ch0_Phrase4
        m_LoopEnd Snd_Jetter_Ch2_Loop2
        m_LoopStart $10

Snd_Jetter_Ch2_Loop3:                   ; $9A24
        m_Call Snd_Jetter_Ch0_Phrase4
        m_LoopEnd Snd_Jetter_Ch2_Loop3
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Call Snd_Jetter_Ch0_Phrase1
        m_Jump Snd_Jetter_Ch2_Repeat1

Snd_Jetter_Ch0_Phrase4:                 ; $9A36
        .byte $19,$A2, $54,$01, $19,$A2, $54,$01, $1D,$A2, $54,$01, $19,$A2, $54,$01
        .byte $19,$A2, $54,$01, $1D,$A2, $54,$01, $14,$A2, $54,$01, $14,$A2, $54,$01
        .byte $19,$A2, $54,$01, $16,$A2, $54,$01, $16,$A2, $54,$01, $19,$A2, $54,$01
        .byte $16,$A2, $54,$01, $16,$A2, $54,$01, $19,$A2, $54,$01, $16,$A2, $54,$01
        m_Return

Snd_Jetter_Ch3:                         ; $9A77
        m_Envelope0 $00
        m_LoopStart $0E

Snd_Jetter_Ch3_Loop1:                   ; $9A7B
        m_Call Snd_Recca_Ch3_Phrase2
        m_LoopEnd Snd_Jetter_Ch3_Loop1
        m_Call Snd_Jetter_Ch2_Phrase1

Snd_Jetter_Ch3_Repeat1:                 ; $9A84
        m_Call Snd_Recca_Ch3_Phrase2
        m_Jump Snd_Jetter_Ch3_Repeat1

Snd_Jetter_Ch4:                         ; $9A8A
        .byte $00,$01, $1C,$11
        m_LoopStart $0F

Snd_Jetter_Ch4_Loop1:                   ; $9A90
        .byte $00,$13
        m_LoopEnd Snd_Jetter_Ch4_Loop1
        m_LoopStart $04

Snd_Jetter_Ch4_Loop2:                   ; $9A97
        m_Call Snd_Jetter_Ch4_Phrase1
        m_LoopEnd Snd_Jetter_Ch4_Loop2

Snd_Jetter_Ch4_Repeat1:                 ; $9A9D
        m_LoopStart $07

Snd_Jetter_Ch4_Loop3:                   ; $9A9F
        m_Call Snd_Jetter_Ch4_Phrase2
        m_LoopEnd Snd_Jetter_Ch4_Loop3
        m_Call Snd_Jetter_Ch4_Phrase3
        m_LoopStart $07

Snd_Jetter_Ch4_Loop4:                   ; $9AAA
        m_Call Snd_Jetter_Ch4_Phrase4
        m_LoopEnd Snd_Jetter_Ch4_Loop4
        m_Call Snd_Jetter_Ch4_Phrase3
        m_LoopStart $0F

Snd_Jetter_Ch4_Loop5:                   ; $9AB5
        m_Call Snd_Jetter_Ch4_Phrase5
        m_LoopEnd Snd_Jetter_Ch4_Loop5
        m_Call Snd_Jetter_Ch4_Phrase3
        m_LoopStart $0F

Snd_Jetter_Ch4_Loop6:                   ; $9AC0
        m_Call Snd_Jetter_Ch4_Phrase2
        m_LoopEnd Snd_Jetter_Ch4_Loop6
        m_Call Snd_Jetter_Ch4_Phrase3
        m_LoopStart $07

Snd_Jetter_Ch4_Loop7:                   ; $9ACB
        m_Call Snd_Jetter_Ch4_Phrase2
        m_LoopEnd Snd_Jetter_Ch4_Loop7
        m_Call Snd_Jetter_Ch4_Phrase3
        m_LoopStart $07

Snd_Jetter_Ch4_Loop8:                   ; $9AD6
        m_Call Snd_Jetter_Ch4_Phrase4
        m_LoopEnd Snd_Jetter_Ch4_Loop8
        m_Call Snd_Jetter_Ch4_Phrase3
        m_LoopStart $0F

Snd_Jetter_Ch4_Loop9:                   ; $9AE1
        m_Call Snd_Jetter_Ch4_Phrase2
        m_LoopEnd Snd_Jetter_Ch4_Loop9
        m_Call Snd_Jetter_Ch4_Phrase3
        m_Call Snd_Recca_Ch3_Phrase1
        m_LoopStart $0E

Snd_Jetter_Ch4_Loop10:                  ; $9AEF
        .byte $00,$13
        m_LoopEnd Snd_Jetter_Ch4_Loop10
        m_Call Snd_Recca_Ch4_Phrase2
        m_LoopStart $07

Snd_Jetter_Ch4_Loop11:                  ; $9AF9
        m_Call Snd_Jetter_Ch4_Phrase2
        m_LoopEnd Snd_Jetter_Ch4_Loop11
        m_Call Snd_Jetter_Ch4_Phrase3
        m_LoopStart $17

Snd_Jetter_Ch4_Loop12:                  ; $9B04
        m_Call Snd_Jetter_Ch4_Phrase4
        m_LoopEnd Snd_Jetter_Ch4_Loop12
        m_Call Snd_Jetter_Ch4_Phrase3
        .byte $00,$13
        m_Call Snd_Jetter_Ch4_Phrase6
        m_Call Snd_Jetter_Ch2_Phrase1
        m_Call Snd_Jetter_Ch2_Phrase1
        .byte $54,$13, $00,$01, $1C,$06
        m_Call Snd_Jetter_Ch4_Phrase7
        .byte $20,$07, $6C,$01
        m_LoopStart $03

Snd_Jetter_Ch4_Loop13:                  ; $9B27
        .byte $1C,$08
        m_Call Snd_Jetter_Ch4_Phrase7
        .byte $20,$07, $6C,$01
        m_LoopEnd Snd_Jetter_Ch4_Loop13
        m_LoopStart $07

Snd_Jetter_Ch4_Loop14:                  ; $9B35
        m_Call Snd_Jetter_Ch4_Phrase1
        m_LoopEnd Snd_Jetter_Ch4_Loop14
        .byte $00,$13, $54,$1D, $54,$1D
        m_Jump Snd_Jetter_Ch4_Repeat1

Snd_Jetter_Ch4_Phrase5:                 ; $9B44
        .byte $00,$04, $68,$04, $10,$04, $5C,$04, $04,$04, $10,$04, $3C,$04, $10,$04
        .byte $00,$04, $10,$04, $5C,$04, $10,$04, $04,$04, $68,$04, $28,$09
        m_Return

Snd_Jetter_Ch4_Phrase4:                 ; $9B63
        .byte $00,$04, $68,$04, $10,$04, $1C,$04, $04,$04, $10,$04, $1C,$04, $10,$04
        .byte $00,$04, $1C,$04, $5C,$04, $10,$04, $04,$04, $68,$04, $28,$09
        m_Return

Snd_Jetter_Ch4_Phrase3:                 ; $9B82
        .byte $00,$04, $68,$04, $08,$04, $10,$04, $04,$04, $08,$04, $10,$04, $08,$04
        .byte $04,$04, $08,$04, $08,$04, $08,$04, $04,$04, $08,$04, $28,$09
        m_Return

Snd_Jetter_Ch4_Phrase2:                 ; $9BA1
        .byte $00,$13, $04,$04, $10,$04, $3C,$04, $10,$04, $00,$13, $04,$09, $28,$09
        m_Return

Snd_Jetter_Ch4_Phrase7:                 ; $9BB2
        .byte $6C,$05, $1C,$07, $6C,$06, $1C,$07, $6C,$06, $1C,$07, $6C,$06, $1C,$07
        .byte $6C,$01
        m_Return

Snd_Jetter_Ch4_Phrase1:                 ; $9BC5
        .byte $00,$01, $1C,$06, $6C,$05, $1C,$04, $00,$09, $1C,$09, $00,$04, $1C,$09
        .byte $6C,$04, $00,$01, $1C,$05, $6C,$01, $20,$09
        m_Return

Snd_Crisis_Ch0:                         ; $9BE0
        m_Tempo $03
        m_Envelope0 $16
        m_Envelope1 $05
        m_Envelope2 $10
        m_Envelope3 $11
        m_Vibrato0 $00
        m_Duty1

Snd_Crisis_Ch0_Repeat1:                 ; $9BED
        m_LoopStart $04

Snd_Crisis_Ch0_Loop1:                   ; $9BEF
        m_Call Snd_Crisis_Ch0_Phrase1
        m_LoopEnd Snd_Crisis_Ch0_Loop1
        m_Transpose $FD
        m_LoopStart $02

Snd_Crisis_Ch0_Loop2:                   ; $9BF9
        m_Call Snd_Crisis_Ch0_Phrase1
        m_LoopEnd Snd_Crisis_Ch0_Loop2
        m_Transpose $02
        m_LoopStart $02

Snd_Crisis_Ch0_Loop3:                   ; $9C03
        m_Call Snd_Crisis_Ch0_Phrase1
        m_LoopEnd Snd_Crisis_Ch0_Loop3
        m_Transpose $00
        m_Jump Snd_Crisis_Ch0_Repeat1

Snd_Crisis_Ch0_Phrase1:                 ; $9C0E
        .byte $18,$17, $18,$37, $18,$4F, $18,$6F, $19,$17, $19,$27, $19,$47, $1D,$17
        .byte $1D,$27, $1D,$47, $1C,$17, $1C,$37, $1C,$4F, $1C,$6F, $20,$17, $20,$27
        .byte $20,$47, $1D,$17, $1D,$27, $1D,$47, $24,$17, $24,$37, $24,$4F, $24,$6F
        .byte $25,$17, $25,$27, $25,$47, $29,$17, $29,$27, $29,$47, $28,$17, $28,$37
        .byte $28,$4F, $28,$6F, $31,$17, $31,$27, $31,$47, $2E,$17, $2E,$27, $2E,$47
        m_Return

Snd_Crisis_Ch1:                         ; $9C5F
        m_Envelope1 $17
        m_Vibrato0 $00
        m_Duty0

Snd_Crisis_Ch1_Repeat1:                 ; $9C64
        m_LoopStart $04

Snd_Crisis_Ch1_Loop1:                   ; $9C66
        m_Call Snd_Crisis_Ch1_Phrase1
        m_LoopEnd Snd_Crisis_Ch1_Loop1
        m_Transpose $FD
        m_LoopStart $02

Snd_Crisis_Ch1_Loop2:                   ; $9C70
        m_Call Snd_Crisis_Ch1_Phrase1
        m_LoopEnd Snd_Crisis_Ch1_Loop2
        m_Transpose $02
        m_LoopStart $02

Snd_Crisis_Ch1_Loop3:                   ; $9C7A
        m_Call Snd_Crisis_Ch1_Phrase1
        m_LoopEnd Snd_Crisis_Ch1_Loop3
        m_Transpose $00
        m_Jump Snd_Crisis_Ch1_Repeat1

Snd_Crisis_Ch1_Phrase1:                 ; $9C85
        m_LoopStart $08

Snd_Crisis_Ch1_Loop4:                   ; $9C87
        .byte $10,$24, $0C,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop4
        m_LoopStart $04

Snd_Crisis_Ch1_Loop5:                   ; $9C90
        .byte $11,$24, $0C,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop5
        m_LoopStart $04

Snd_Crisis_Ch1_Loop6:                   ; $9C99
        .byte $14,$24, $11,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop6
        m_LoopStart $08

Snd_Crisis_Ch1_Loop7:                   ; $9CA2
        .byte $13,$24, $0C,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop7
        m_LoopStart $04

Snd_Crisis_Ch1_Loop8:                   ; $9CAB
        .byte $16,$24, $11,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop8
        m_LoopStart $04

Snd_Crisis_Ch1_Loop9:                   ; $9CB4
        .byte $13,$24, $10,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop9
        m_LoopStart $04

Snd_Crisis_Ch1_Loop10:                  ; $9CBD
        .byte $1C,$24, $18,$24, $13,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop10
        .byte $10,$24, $13,$24, $18,$24, $1C,$24
        m_LoopStart $02

Snd_Crisis_Ch1_Loop11:                  ; $9CD0
        .byte $22,$24, $1D,$24, $19,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop11
        .byte $1D,$24, $22,$24
        m_LoopStart $02

Snd_Crisis_Ch1_Loop12:                  ; $9CDF
        .byte $20,$24, $19,$24, $16,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop12
        .byte $19,$24, $20,$24
        m_LoopStart $04

Snd_Crisis_Ch1_Loop13:                  ; $9CEE
        .byte $1F,$24, $1C,$24, $18,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop13
        .byte $13,$24, $18,$24, $1C,$24, $1F,$24
        m_LoopStart $02

Snd_Crisis_Ch1_Loop14:                  ; $9D01
        .byte $29,$24, $25,$24, $20,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop14
        .byte $25,$24, $29,$24
        m_LoopStart $02

Snd_Crisis_Ch1_Loop15:                  ; $9D10
        .byte $26,$24, $22,$24, $1D,$24
        m_LoopEnd Snd_Crisis_Ch1_Loop15
        .byte $22,$24, $26,$24
        m_Return

Snd_Crisis_Ch2:                         ; $9D1E
        m_Vibrato0 $00

Snd_Crisis_Ch2_Repeat1:                 ; $9D20
        m_LoopStart $40

Snd_Crisis_Ch2_Loop1:                   ; $9D22
        m_Call Snd_Crisis_Ch2_Phrase1
        m_LoopEnd Snd_Crisis_Ch2_Loop1
        m_Transpose $FD
        m_LoopStart $20

Snd_Crisis_Ch2_Loop2:                   ; $9D2C
        m_Call Snd_Crisis_Ch2_Phrase1
        m_LoopEnd Snd_Crisis_Ch2_Loop2
        m_Transpose $02
        m_LoopStart $20

Snd_Crisis_Ch2_Loop3:                   ; $9D36
        m_Call Snd_Crisis_Ch2_Phrase1
        m_LoopEnd Snd_Crisis_Ch2_Loop3
        m_Transpose $00
        m_Jump Snd_Crisis_Ch2_Repeat1

Snd_Crisis_Ch2_Phrase1:                 ; $9D41
        .byte $18,$04, $0C,$04, $18,$02, $54,$01, $18,$02, $54,$01, $18,$04, $0C,$04
        .byte $18,$02, $54,$01, $16,$02, $54,$01
        m_Return

Snd_Crisis_Ch3:                         ; $9D5A
        m_Envelope0 $00

Snd_Crisis_Ch3_Repeat1:                 ; $9D5C
        .byte $02,$04, $01,$04
        m_Jump Snd_Crisis_Ch3_Repeat1

Snd_Crisis_Ch4:                         ; $9D63
        .byte $00,$01, $24,$11
        m_LoopStart $0B

Snd_Crisis_Ch4_Loop1:                   ; $9D69
        .byte $00,$13
        m_LoopEnd Snd_Crisis_Ch4_Loop1
        .byte $04,$04, $08,$04, $08,$04, $08,$04
        m_Call Snd_Crisis_Ch4_Phrase1
        m_LoopStart $0D

Snd_Crisis_Ch4_Loop2:                   ; $9D7B
        .byte $00,$01, $24,$11
        m_Call Snd_Crisis_Ch4_Phrase2
        m_Call Snd_Crisis_Ch4_Phrase3
        m_LoopEnd Snd_Crisis_Ch4_Loop2
        .byte $00,$01, $24,$11
        m_Call Snd_Crisis_Ch4_Phrase2
        m_Call Snd_Crisis_Ch4_Phrase1

Snd_Crisis_Ch4_Repeat1:                 ; $9D92
        m_LoopStart $07

Snd_Crisis_Ch4_Loop3:                   ; $9D94
        .byte $00,$01, $18,$11
        m_Call Snd_Crisis_Ch4_Phrase2
        m_Call Snd_Crisis_Ch4_Phrase3
        m_LoopEnd Snd_Crisis_Ch4_Loop3
        .byte $00,$01, $18,$11
        m_Call Snd_Crisis_Ch4_Phrase2
        m_Call Snd_Crisis_Ch4_Phrase1
        m_LoopStart $07

Snd_Crisis_Ch4_Loop4:                   ; $9DAD
        .byte $00,$01, $20,$11
        m_Call Snd_Crisis_Ch4_Phrase2
        m_Call Snd_Crisis_Ch4_Phrase3
        m_LoopEnd Snd_Crisis_Ch4_Loop4
        .byte $00,$01, $20,$11
        m_Call Snd_Crisis_Ch4_Phrase2
        m_Call Snd_Crisis_Ch4_Phrase1
        m_LoopStart $0F

Snd_Crisis_Ch4_Loop5:                   ; $9DC6
        .byte $00,$01, $24,$11
        m_Call Snd_Crisis_Ch4_Phrase2
        m_Call Snd_Crisis_Ch4_Phrase3
        m_LoopEnd Snd_Crisis_Ch4_Loop5
        .byte $00,$01, $24,$11
        m_Call Snd_Crisis_Ch4_Phrase2
        m_Call Snd_Crisis_Ch4_Phrase1
        m_Jump Snd_Crisis_Ch4_Repeat1

Snd_Crisis_Ch4_Phrase1:                 ; $9DE0
        .byte $04,$09, $08,$04, $08,$04, $00,$04, $08,$04, $08,$04, $08,$04, $04,$04
        .byte $08,$04, $08,$04, $08,$04
        m_Return

Snd_Crisis_Ch4_Phrase2:                 ; $9DF7
        .byte $04,$09, $68,$04, $64,$04, $00,$09, $68,$04, $64,$04, $04,$09, $5C,$09
        .byte $00,$09, $60,$04, $64,$04
        m_Return

Snd_Crisis_Ch4_Phrase3:                 ; $9E0E
        .byte $04,$09, $68,$04, $64,$04, $00,$09, $68,$04, $64,$04, $04,$09, $5C,$09
        m_Return

Snd_Tera_Ch0:                           ; $9E1F
        m_Tempo $03
        m_Envelope0 $19
        m_Envelope1 $16
        m_Envelope2 $11
        m_Vibrato0 $08
        m_Duty1

Snd_Tera_Ch0_Repeat1:                   ; $9E2A
        m_LoopStart $08

Snd_Tera_Ch0_Loop1:                     ; $9E2C
        m_Call Snd_Tera_Ch0_Phrase1
        m_LoopEnd Snd_Tera_Ch0_Loop1
        m_LoopStart $04

Snd_Tera_Ch0_Loop2:                     ; $9E34
        m_Call Snd_Tera_Ch0_Phrase2
        m_LoopEnd Snd_Tera_Ch0_Loop2
        m_Call Snd_Tera_Ch0_Phrase1
        m_Call Snd_Tera_Ch0_Phrase1
        m_LoopStart $04

Snd_Tera_Ch0_Loop3:                     ; $9E42
        m_Call Snd_Tera_Ch0_Phrase2
        m_LoopEnd Snd_Tera_Ch0_Loop3
        m_LoopStart $08

Snd_Tera_Ch0_Loop4:                     ; $9E4A
        m_Call Snd_Tera_Ch0_Phrase3
        m_LoopEnd Snd_Tera_Ch0_Loop4
        m_Transpose $02
        m_LoopStart $04

Snd_Tera_Ch0_Loop5:                     ; $9E54
        m_Call Snd_Tera_Ch0_Phrase3
        m_LoopEnd Snd_Tera_Ch0_Loop5
        m_Transpose $00
        m_LoopStart $04

Snd_Tera_Ch0_Loop6:                     ; $9E5E
        m_Call Snd_Tera_Ch0_Phrase3
        m_LoopEnd Snd_Tera_Ch0_Loop6
        m_LoopStart $04

Snd_Tera_Ch0_Loop7:                     ; $9E66
        m_Call Snd_Tera_Ch0_Phrase1
        m_LoopEnd Snd_Tera_Ch0_Loop7
        m_Jump Snd_Tera_Ch0_Repeat1

Snd_Tera_Ch0_Phrase1:                   ; $9E6F
        m_LoopStart $02

Snd_Tera_Ch0_Loop9:                     ; $9E71
        m_LoopStart $02

Snd_Tera_Ch0_Loop8:                     ; $9E73
        .byte $1D,$02, $54,$01, $1D,$05, $54,$03, $1C,$02, $54,$01, $1C,$05, $54,$03
        m_LoopEnd Snd_Tera_Ch0_Loop8
        .byte $1D,$05, $54,$03, $1C,$05, $54,$03
        m_LoopEnd Snd_Tera_Ch0_Loop9
        m_LoopStart $02

Snd_Tera_Ch0_Loop11:                    ; $9E93
        m_LoopStart $02

Snd_Tera_Ch0_Loop10:                    ; $9E95
        .byte $1B,$02, $54,$01, $1B,$05, $54,$03, $1A,$02, $54,$01, $1A,$05, $54,$03
        m_LoopEnd Snd_Tera_Ch0_Loop10
        .byte $1B,$05, $54,$03, $1A,$05, $54,$03
        m_LoopEnd Snd_Tera_Ch0_Loop11
        m_Return

Snd_Tera_Ch0_Phrase2:                   ; $9EB4
        m_Duty1
        m_LoopStart $02

Snd_Tera_Ch0_Loop13:                    ; $9EB7
        m_LoopStart $02

Snd_Tera_Ch0_Loop12:                    ; $9EB9
        .byte $1D,$02, $54,$01, $1D,$04, $38,$42, $54,$01, $1C,$02, $54,$01, $1C,$04
        .byte $2C,$42, $54,$01
        m_LoopEnd Snd_Tera_Ch0_Loop12
        .byte $1D,$04, $38,$42, $54,$01, $1C,$04, $2C,$42, $54,$01
        m_LoopEnd Snd_Tera_Ch0_Loop13
        m_LoopStart $02

Snd_Tera_Ch0_Loop15:                    ; $9EE1
        m_LoopStart $02

Snd_Tera_Ch0_Loop14:                    ; $9EE3
        .byte $1B,$02, $54,$01, $1B,$04, $38,$42, $54,$01, $1A,$02, $54,$01, $1A,$04
        .byte $2C,$42, $54,$01
        m_LoopEnd Snd_Tera_Ch0_Loop14
        .byte $1B,$04, $38,$42, $54,$01, $1A,$04, $2C,$42, $54,$01
        m_LoopEnd Snd_Tera_Ch0_Loop15
        m_Return

Snd_Tera_Ch0_Phrase3:                   ; $9F0A
        .byte $24,$33, $24,$5D, $24,$5D, $28,$33, $28,$5D, $28,$5D, $23,$33, $23,$5D
        .byte $23,$5D, $2B,$33, $2B,$5D, $2B,$5D
        m_Return

Snd_Tera_Ch1:                           ; $9F23
        m_Envelope0 $17
        m_Envelope1 $16
        m_Envelope2 $11
        m_Vibrato0 $08
        m_Duty3

Snd_Tera_Ch1_Repeat1:                   ; $9F2C
        m_LoopStart $08

Snd_Tera_Ch1_Loop1:                     ; $9F2E
        m_Call Snd_Tera_Ch1_Phrase1
        m_LoopEnd Snd_Tera_Ch1_Loop1
        m_LoopStart $04

Snd_Tera_Ch1_Loop2:                     ; $9F36
        m_Call Snd_Tera_Ch1_Phrase2
        m_LoopEnd Snd_Tera_Ch1_Loop2
        m_Call Snd_Tera_Ch1_Phrase1
        m_Call Snd_Tera_Ch1_Phrase1
        m_LoopStart $04

Snd_Tera_Ch1_Loop3:                     ; $9F44
        m_Call Snd_Tera_Ch1_Phrase2
        m_LoopEnd Snd_Tera_Ch1_Loop3
        m_LoopStart $08

Snd_Tera_Ch1_Loop4:                     ; $9F4C
        m_Call Snd_Tera_Ch0_Phrase2
        m_LoopEnd Snd_Tera_Ch1_Loop4
        m_Transpose $02
        m_LoopStart $04

Snd_Tera_Ch1_Loop5:                     ; $9F56
        m_Call Snd_Tera_Ch0_Phrase2
        m_LoopEnd Snd_Tera_Ch1_Loop5
        m_Transpose $00
        m_LoopStart $04

Snd_Tera_Ch1_Loop6:                     ; $9F60
        m_Call Snd_Tera_Ch0_Phrase2
        m_LoopEnd Snd_Tera_Ch1_Loop6
        m_LoopStart $04

Snd_Tera_Ch1_Loop7:                     ; $9F68
        m_Call Snd_Tera_Ch1_Phrase1
        m_LoopEnd Snd_Tera_Ch1_Loop7
        m_Jump Snd_Tera_Ch1_Repeat1

Snd_Tera_Ch1_Phrase1:                   ; $9F71
        m_LoopStart $02

Snd_Tera_Ch1_Loop9:                     ; $9F73
        m_LoopStart $02

Snd_Tera_Ch1_Loop8:                     ; $9F75
        .byte $18,$02, $54,$01, $18,$04, $54,$04, $18,$02, $54,$01, $18,$04, $54,$04
        m_LoopEnd Snd_Tera_Ch1_Loop8
        .byte $18,$04, $54,$04, $18,$04, $54,$04
        m_LoopEnd Snd_Tera_Ch1_Loop9
        m_LoopStart $02

Snd_Tera_Ch1_Loop11:                    ; $9F95
        m_LoopStart $02

Snd_Tera_Ch1_Loop10:                    ; $9F97
        .byte $17,$02, $54,$01, $17,$04, $54,$04, $17,$02, $54,$01, $17,$04, $54,$04
        m_LoopEnd Snd_Tera_Ch1_Loop10
        .byte $17,$04, $54,$04, $17,$04, $54,$04
        m_LoopEnd Snd_Tera_Ch1_Loop11
        m_Return

Snd_Tera_Ch1_Phrase2:                   ; $9FB6
        m_LoopStart $02

Snd_Tera_Ch1_Loop13:                    ; $9FB8
        m_LoopStart $02

Snd_Tera_Ch1_Loop12:                    ; $9FBA
        .byte $18,$02, $54,$01, $18,$04, $24,$44, $18,$02, $54,$01, $18,$04, $24,$44
        m_LoopEnd Snd_Tera_Ch1_Loop12
        .byte $18,$04, $24,$44, $18,$04, $24,$44
        m_LoopEnd Snd_Tera_Ch1_Loop13
        m_LoopStart $02

Snd_Tera_Ch1_Loop15:                    ; $9FDA
        m_LoopStart $02

Snd_Tera_Ch1_Loop14:                    ; $9FDC
        .byte $17,$02, $54,$01, $17,$04, $23,$44, $17,$02, $54,$01, $17,$04, $23,$44
        m_LoopEnd Snd_Tera_Ch1_Loop14
        .byte $17,$04, $23,$44, $17,$04, $23,$44
        m_LoopEnd Snd_Tera_Ch1_Loop15
        m_Return

Snd_Tera_Ch2:                           ; $9FFB
        m_Vibrato0 $00

Snd_Tera_Ch2_Repeat1:                   ; $9FFD
        m_LoopStart $04

Snd_Tera_Ch2_Loop1:                     ; $9FFF
        .byte $FC
