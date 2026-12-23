; Bank 4: maps and boss pictures
; bank 4, $A000-$BFFF

Map14_Blocks:                           ; $A000
        .incbin "bank04/Map14_Blocks.bin"

Map14_BlockTiles:                       ; $A100
        .incbin "bank04/Map14_BlockTiles.bin"

Map14_BlockAttrs:                       ; $A224
        .incbin "bank04/Map14_BlockAttrs.bin"

Map14_Palette:                          ; $A26D
        .byte $25, $15, $05, $25, $15, $1B, $3B, $2B, $1B

Map14_Solid:                            ; $A276
        .incbin "bank04/Map14_Solid.bin"

Map15_Blocks:                           ; $A35D
        .incbin "bank04/Map15_Blocks.bin"

Map15_BlockTiles:                       ; $A45D
        .incbin "bank04/Map15_BlockTiles.bin"

Map15_BlockAttrs:                       ; $A501
        .incbin "bank04/Map15_BlockAttrs.bin"

; no reader found: $A52A-$A52C
; Attributes of blocks that map 15 does not use.
        .byte $00, $00, $00

Map15_Palette:                          ; $A52D
        .byte $30, $10, $0B, $30, $10, $15, $3B, $1B, $0B

Map15_Solid:                            ; $A536
        .incbin "bank04/Map15_Solid.bin"

Map18_Blocks:                           ; $A5D6
        .incbin "bank04/Map18_Blocks.bin"

Map18_BlockTiles:                       ; $A6D6
        .incbin "bank04/Map18_BlockTiles.bin"

Map18_BlockAttrs:                       ; $A7F2
        .incbin "bank04/Map18_BlockAttrs.bin"

Map18_Palette:                          ; $A839
        .byte $2C, $1C, $04, $2C, $1C, $0C, $2C, $1C, $37

Map18_Solid:                            ; $A842
        .incbin "bank04/Map18_Solid.bin"

Map19_Blocks:                           ; $A92E
        .incbin "bank04/Map19_Blocks.bin"

Map19_BlockTiles:                       ; $AA2E
        .incbin "bank04/Map19_BlockTiles.bin"

Map19_BlockAttrs:                       ; $AAEA
        .incbin "bank04/Map19_BlockAttrs.bin"

Map19_Palette:                          ; $AB19
        .byte $3C, $10, $02, $15, $10, $02, $25, $15, $05

Map19_Solid:                            ; $AB22
        .incbin "bank04/Map19_Solid.bin"

Map20_Blocks:                           ; $AB8B
        .incbin "bank04/Map20_Blocks.bin"

Map20_BlockTiles:                       ; $AD8B
        .incbin "bank04/Map20_BlockTiles.bin"

Map20_BlockAttrs:                       ; $AE87
        .incbin "bank04/Map20_BlockAttrs.bin"

Map20_Palette:                          ; $AEC6
        .byte $28, $19, $09, $37, $17, $09, $30, $21, $02

Map20_Pages:                            ; $AECF
        .byte $00, $01

Bomb_RowAddrLo:                         ; $AED1
        .incbin "bank04/Bomb_RowAddrLo.bin"

; no reader found: $AEEB-$AEEF
; Rows 26-30: bomb_row is 12 at most and a picture has 14 rows.
        .byte $49, $69, $89, $A9, $C9
        .byte $E9

Bomb_RowAddrHi:                         ; $AEF1
        .incbin "bank04/Bomb_RowAddrHi.bin"

; no reader found: $AF0B-$AF0C
; Rows 26 and 27: never reached, as above.
        .byte $27, $27
        .byte $27

; no reader found: $AF0E-$AF0F
; Rows 29 and 30: never reached.
        .byte $27, $27
        .byte $27

Flash_RowAddrLo:                        ; $AF11
        .byte $09, $29, $49, $69, $89, $A9, $C9, $E9, $09, $29, $49, $69, $89, $A9

Flash_RowAddrHi:                        ; $AF1F
        .byte $20, $20, $20, $20, $20, $20, $20, $20, $21, $21, $21, $21, $21, $21

Blast_Picture1:                         ; $AF2D
        .incbin "bank04/Blast_Picture1.bin"

Blast_Picture2:                         ; $AFB9
        .incbin "bank04/Blast_Picture2.bin"

Blast_Picture3:                         ; $B061
        .incbin "bank04/Blast_Picture3.bin"

Blast_Picture4:                         ; $B125
        .incbin "bank04/Blast_Picture4.bin"

Map17_Solid:                            ; $B1E9
        .incbin "bank04/Map17_Solid.bin"

Map16_Blocks:                           ; $B297
        .incbin "bank04/Map16_Blocks.bin"

Map16_BlockTiles:                       ; $B397
        .incbin "bank04/Map16_BlockTiles.bin"

Map16_BlockAttrs:                       ; $B4C7
        .incbin "bank04/Map16_BlockAttrs.bin"

Map16_Palette:                          ; $B513
        .byte $24, $14, $04, $23, $13, $03, $0F, $0F, $0F

Map17_Palette:                          ; $B51C
        .byte $02, $1A, $0B, $25, $3A, $1A, $2A, $1B, $0B

FinalBoss_RowAddrLo:                    ; $B525
        .byte $E9, $09, $29, $49, $69, $89, $A9, $C9, $E9, $09, $29, $49, $69, $89

FinalBoss_RowAddrHi:                    ; $B533
        .byte $20, $21, $21, $21, $21, $21, $21, $21, $21, $22, $22, $22, $22, $22

FinalBoss_PicturesLo:                   ; $B541
; no reader found: $B541-$B541
; Nothing asks for picture 0.
        .lobytes FinalBoss_Picture0
        .lobytes FinalBoss_Picture1, FinalBoss_Picture2, FinalBoss_Picture3, FinalBoss_Picture4
        .lobytes FinalBoss_Picture5, FinalBoss_Picture6, FinalBoss_Picture7

FinalBoss_PicturesHi:                   ; $B549
; no reader found: $B549-$B549
; Picture 0, as above.
        .hibytes FinalBoss_Picture0
        .hibytes FinalBoss_Picture1, FinalBoss_Picture2, FinalBoss_Picture3, FinalBoss_Picture4
        .hibytes FinalBoss_Picture5, FinalBoss_Picture6, FinalBoss_Picture7

; Never chosen as a picture, but TbcBoss reads 16 bytes at $B55B: its map runs past the end
; of its page table.
FinalBoss_Picture0:                     ; $B551
; no reader found: $B551-$B614
        .incbin "bank04/FinalBoss_Picture0.bin"

FinalBoss_Picture1:                     ; $B615
        .incbin "bank04/FinalBoss_Picture1.bin"

FinalBoss_Picture2:                     ; $B6D9
        .incbin "bank04/FinalBoss_Picture2.bin"

FinalBoss_Picture3:                     ; $B79D
        .incbin "bank04/FinalBoss_Picture3.bin"

FinalBoss_Picture4:                     ; $B861
        .incbin "bank04/FinalBoss_Picture4.bin"

FinalBoss_Picture5:                     ; $B925
        .incbin "bank04/FinalBoss_Picture5.bin"

FinalBoss_Picture6:                     ; $B9E9
        .incbin "bank04/FinalBoss_Picture6.bin"

FinalBoss_Picture7:                     ; $BAAD
        .incbin "bank04/FinalBoss_Picture7.bin"

; no reader found: $BB71-$BFFF
; No data in here was recognised: most likely the bank was never filled up to its end. See
; docs/LEFTOVERS.md.
        .incbin "bank04/Unused_BB71.bin"
