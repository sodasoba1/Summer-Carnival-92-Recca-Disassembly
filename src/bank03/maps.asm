; Bank 3: maps and demo input
; bank 3, $A000-$BFFF

Map06_Pages:                            ; $A000
        .incbin "bank03/Map06_Pages.bin"

Map06_Blocks:                           ; $A100
        .incbin "bank03/Map06_Blocks.bin"

Map06_BlockTiles:                       ; $AC00
        .incbin "bank03/Map06_BlockTiles.bin"

Map06_BlockAttrs:                       ; $AE84
        .incbin "bank03/Map06_BlockAttrs.bin"

Map06_Palette:                          ; $AF25
        .byte $0B, $17, $07, $22, $12, $02, $1B, $13, $03

Map07_Pages:                            ; $AF2E
        .incbin "bank03/Map07_Pages.bin"

Map07_Blocks:                           ; $B01E
        .incbin "bank03/Map07_Blocks.bin"

Map07_BlockTiles:                       ; $B81E
        .incbin "bank03/Map07_BlockTiles.bin"

Map07_BlockAttrs:                       ; $B996
        .incbin "bank03/Map07_BlockAttrs.bin"

Map07_Palette:                          ; $B9F4
        .byte $1C, $0C, $15, $1C, $0C, $01, $23, $14, $04

; Recorded input pairs: buttons, frames.
Demo_0_Input:                           ; $B9FD
        .byte $00

; no reader found: $B9FE-$B9FE
; Length of the first entry. The frame counter starts at 0 and wraps, so that entry always
; lasts 256 frames.
        .byte $18
        .incbin "bank03/Demo_0_Input_B9FF.bin"

; Recorded input pairs: buttons, frames.
Demo_1_Input:                           ; $BA53
        .incbin "bank03/Demo_1_Input.bin"

; Recorded input pairs: buttons, frames.
Demo_2_Input:                           ; $BAB5
        .incbin "bank03/Demo_2_Input.bin"

; no reader found: $BB5B-$BFFF
; Not an input recording. No data in here was recognised: most likely the bank was never filled up
; to its end. See docs/LEFTOVERS.md.
        .incbin "bank03/Unused_BB5B.bin"
