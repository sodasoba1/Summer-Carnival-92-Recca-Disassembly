; Bank 1: maps
; bank 1, $A000-$BFFF

Map02_Pages:                            ; $A000
        .incbin "bank01/Map02_Pages.bin"

Map02_Blocks:                           ; $A063
        .incbin "bank01/Map02_Blocks.bin"

Map02_BlockTiles:                       ; $AE63
        .incbin "bank01/Map02_BlockTiles.bin"

Map02_BlockAttrs:                       ; $AF97
        .incbin "bank01/Map02_BlockAttrs.bin"

Map02_Palette:                          ; $AFE4
        .byte $16, $15, $05, $30, $29, $19, $14, $04, $28

Map03_Pages:                            ; $AFED
        .incbin "bank01/Map03_Pages.bin"

Map03_Blocks:                           ; $B00D
        .incbin "bank01/Map03_Blocks.bin"

Map03_BlockTiles:                       ; $B70D
        .incbin "bank01/Map03_BlockTiles.bin"

Map03_BlockAttrs:                       ; $B9B9
        .incbin "bank01/Map03_BlockAttrs.bin"

Map03_Palette:                          ; $BA64
        .byte $26, $15, $05, $00, $1B, $0B, $37, $1B, $0B

Map10_Blocks:                           ; $BA6D
        .incbin "bank01/Map10_Blocks.bin"

Map10_BlockTiles:                       ; $BB6D
        .incbin "bank01/Map10_BlockTiles.bin"

Map10_Palette:                          ; $BBD9
        .byte $28, $18, $08, $28, $18, $08, $28, $18, $08

Map10_Solid:                            ; $BBE2
        .incbin "bank01/Map10_Solid.bin"

Map11_Blocks:                           ; $BC3B
        .incbin "bank01/Map11_Blocks.bin"

Map11_BlockTiles:                       ; $BD3B
        .incbin "bank01/Map11_BlockTiles.bin"

Map11_BlockAttrs:                       ; $BE6F
        .incbin "bank01/Map11_BlockAttrs.bin"

Map11_Palette:                          ; $BEBC
        .byte $3C, $1C, $0C, $15, $1C, $0C, $32, $12, $02

Map11_Solid:                            ; $BEC5
        .incbin "bank01/Map11_Solid.bin"

; no reader found: $BFC5-$BFFF
; No data in here was recognised: most likely the bank was never filled up to its end. See
; docs/LEFTOVERS.md.
        .incbin "bank01/Unused_BFC5.bin"
