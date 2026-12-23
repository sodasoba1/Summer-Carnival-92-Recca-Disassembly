; Bank 5: maps and screens
; bank 5, $A000-$BFFF

Map26_Pages:                            ; $A000
        .incbin "bank05/Map26_Pages.bin"

Map26_Blocks:                           ; $A100
        .incbin "bank05/Map26_Blocks.bin"

Map26_BlockTiles:                       ; $B100
        .incbin "bank05/Map26_BlockTiles.bin"

Map26_BlockAttrs:                       ; $B208
        .incbin "bank05/Map26_BlockAttrs.bin"

Map26_Palette:                          ; $B24A
        .byte $24, $14, $05, $13, $03, $05, $32, $22, $12

Screen_1_Map:                           ; $B253
        .incbin "bank05/Screen_1_Map.bin"

Screen_2_Map:                           ; $B353
        .incbin "bank05/Screen_2_Map.bin"

Screen_3_Map:                           ; $B453
        .incbin "bank05/Screen_3_Map.bin"

Screen_1_BlockTiles:                    ; $B553
        .incbin "bank05/Screen_1_BlockTiles.bin"

Screen_1_BlockAttrs:                    ; $B60F
        .res 47, $00

; no reader found: $B63E-$B655
; A palette of 24 bytes (white, grey, black) that no screen uses.
        .repeat 8
        .byte $30, $10, $00
        .endrepeat

Screen_0_Map:                           ; $B656
        .incbin "bank05/Screen_0_Map.bin"

Screen_0_BlockTiles:                    ; $B756
        .incbin "bank05/Screen_0_BlockTiles.bin"

Screen_0_BlockAttrs:                    ; $B836
        .incbin "bank05/Screen_0_BlockAttrs.bin"

Screen_0_Palette:                       ; $B86E
        .incbin "bank05/Screen_0_Palette.bin"

Screen_8_Palette:                       ; $B886
        .incbin "bank05/Screen_8_Palette.bin"

Screen_5_Palette:                       ; $B89E
        .incbin "bank05/Screen_5_Palette.bin"

Screen_7_Map:                           ; $B8B6
        .incbin "bank05/Screen_7_Map.bin"

Screen_7_BlockTiles:                    ; $B9B6
        .byte $00, $00, $00, $00

; no reader found: $B9BA-$BAA9
; Blocks that no screen map uses.
        .incbin "bank05/Unused_B9BA.bin"
        .incbin "bank05/Screen_7_BlockTiles_BAAA.bin"

; no reader found: $BAE6-$BAF1
; Blocks that no screen map uses.
        .byte $D2, $DD, $D3, $DE, $D0, $DC, $D1, $DD, $D2, $DE, $D3, $DC
        .incbin "bank05/Screen_7_BlockTiles_BAF2.bin"

; no reader found: $BB06-$BB0D
; Blocks that no screen map uses.
        .byte $E7, $F6, $E9, $F7, $EA, $F8, $EB, $F9

Screen_7_BlockAttrs:                    ; $BB0E
        .byte $03

; no reader found: $BB0F-$BB4A
; Attributes of blocks that no screen map uses.
        .incbin "bank05/Unused_BB0F.bin"
        .res 16, $02

; no reader found: $BB5B-$BB5C
; Attributes of blocks that no screen map uses.
        .byte $02, $02
        .byte $02, $02, $02, $02, $02

; no reader found: $BB62-$BB63
; Attributes of blocks that no screen map uses.
        .byte $02, $02

Screen_4_Map:                           ; $BB64
        .incbin "bank05/Screen_4_Map.bin"

Screen_4_BlockTiles:                    ; $BC64
        .incbin "bank05/Screen_4_BlockTiles.bin"

Screen_4_BlockAttrs:                    ; $BD14
        .incbin "bank05/Screen_4_BlockAttrs.bin"

Screen_4_Palette:                       ; $BD40
        .incbin "bank05/Screen_4_Palette.bin"

Screen_1_Palette:                       ; $BD58
        .incbin "bank05/Screen_1_Palette.bin"

; no reader found: $BD70-$BFFF
; No data in here was recognised: most likely the bank was never filled up to its end. See
; docs/LEFTOVERS.md.
        .incbin "bank05/Unused_BD70.bin"
