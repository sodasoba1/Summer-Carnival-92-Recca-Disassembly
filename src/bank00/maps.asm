; Bank 0: maps
; bank 0, $A000-$BFFF

Map00_FirstPages:                       ; $A000
        .incbin "bank00/Map00_FirstPages.bin"

Map00_Pages:                            ; $A010
        .incbin "bank00/Map00_Pages.bin"

Map00_Blocks:                           ; $A110
        .incbin "bank00/Map00_Blocks.bin"

Map00_BlockTiles:                       ; $A710
        .incbin "bank00/Map00_BlockTiles.bin"

Map00_BlockAttrs:                       ; $A8F8
        .incbin "bank00/Map00_BlockAttrs.bin"

Map00_Palette:                          ; $A972
        .byte $3B, $1B, $0B, $22, $12, $02, $25, $15, $05

Map01_Blocks:                           ; $A97B
        .incbin "bank00/Map01_Blocks.bin"

Map01_BlockTiles:                       ; $AA7B
        .incbin "bank00/Map01_BlockTiles.bin"

Map01_Palette:                          ; $AB13
        .byte $34, $14, $04, $22, $22, $22, $22, $22, $22

Map05_Palette:                          ; $AB1C
        .byte $31, $11, $01, $31, $11, $01, $31, $11, $01

Map08_Blocks:                           ; $AB25
        .incbin "bank00/Map08_Blocks.bin"

Map08_BlockTiles:                       ; $AC25
        .incbin "bank00/Map08_BlockTiles.bin"

Map08_BlockAttrs:                       ; $AC9D
        .incbin "bank00/Map08_BlockAttrs.bin"

Map08_Palette:                          ; $ACBB
        .byte $27, $17, $07, $2B, $1B, $0B, $1B, $17, $0B

Map08_Solid:                            ; $ACC4
        .incbin "bank00/Map08_Solid.bin"

Map09_Palette:                          ; $AD1B
        .byte $22, $14, $04, $37, $26, $15, $0F, $19, $19

Map09_Solid:                            ; $AD24
        .incbin "bank00/Map09_Solid.bin"

MiniBoss5Hatch_RowAddrLo:               ; $ADEA
        .byte $46, $66, $86, $A6, $C6, $E6, $06, $26, $46, $66

MiniBoss5Hatch_RowAddrHi:               ; $ADF4
        .byte $20, $20, $20, $20, $20, $20, $21, $21, $21, $21

MiniBoss5Hatch_PicturesLo:              ; $ADFE
        .lobytes MiniBoss5Hatch_Picture0, MiniBoss5Hatch_Picture1, MiniBoss5Hatch_Picture2
        .lobytes MiniBoss5Hatch_Picture3

MiniBoss5Hatch_PicturesHi:              ; $AE02
        .hibytes MiniBoss5Hatch_Picture0, MiniBoss5Hatch_Picture1, MiniBoss5Hatch_Picture2
        .hibytes MiniBoss5Hatch_Picture3

MiniBoss5Hatch_Picture0:                ; $AE06
        .incbin "bank00/MiniBoss5Hatch_Picture0.bin"

MiniBoss5Hatch_Picture1:                ; $AECE
        .incbin "bank00/MiniBoss5Hatch_Picture1.bin"

MiniBoss5Hatch_Picture2:                ; $AF96
        .incbin "bank00/MiniBoss5Hatch_Picture2.bin"

MiniBoss5Hatch_Picture3:                ; $B05E
        .incbin "bank00/MiniBoss5Hatch_Picture3.bin"

; no reader found: $B126-$BFFF
; No data in here was recognised: most likely the bank was never filled up to its end. See
; docs/LEFTOVERS.md.
        .incbin "bank00/Unused_B126.bin"
