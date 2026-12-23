; Bank 2: maps
; bank 2, $A000-$BFFF

Map12_Blocks:                           ; $A000
        .incbin "bank02/Map12_Blocks.bin"

Map12_BlockTiles:                       ; $A100
        .incbin "bank02/Map12_BlockTiles.bin"

Map12_BlockAttrs:                       ; $A1D8
        .incbin "bank02/Map12_BlockAttrs.bin"

Map12_Palette:                          ; $A20E
        .byte $24, $14, $04, $22, $12, $02, $35, $15, $02

Map12_Solid:                            ; $A217
        .incbin "bank02/Map12_Solid.bin"

Map13_Blocks:                           ; $A2BD
        .incbin "bank02/Map13_Blocks.bin"

Map13_BlockTiles:                       ; $A3BD
        .incbin "bank02/Map13_BlockTiles.bin"

Map13_BlockAttrs:                       ; $A471
        .incbin "bank02/Map13_BlockAttrs.bin"

Map13_Palette:                          ; $A49E
        .byte $16, $17, $07, $20, $10, $07, $37, $17, $07

Map13_Solid:                            ; $A4A7
        .incbin "bank02/Map13_Solid.bin"

Map22_Pages:                            ; $A524
        .incbin "bank02/Map22_Pages.bin"

Map22_Blocks:                           ; $A544
        .incbin "bank02/Map22_Blocks.bin"

; no reader found: $A644-$A743
; One 256-byte page of map blocks that the page list of map 22 leaves out.
        .incbin "bank02/Unused_A644.bin"
        .incbin "bank02/Map22_Blocks_A744.bin"

Map22_BlockTiles:                       ; $AB44
        .incbin "bank02/Map22_BlockTiles.bin"

Map22_BlockAttrs:                       ; $ACF8
        .incbin "bank02/Map22_BlockAttrs.bin"

Map22_Palette:                          ; $AD65
        .byte $1B, $0B, $0C, $0B, $11, $01, $25, $15, $05

; no reader found: $AD6E-$BFFF
; No data in here was recognised: most likely the bank was never filled up to its end. See
; docs/LEFTOVERS.md.
        .incbin "bank02/Unused_AD6E.bin"
