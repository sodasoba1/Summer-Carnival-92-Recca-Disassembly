; Small data used by several banks
; bank 15, $FE54-$FF95

Map21_Palette:                          ; $FE54
        .byte $30, $21, $01, $30, $21, $01, $30, $21, $01

Text_CreditTop:                         ; $FE5D
        .byte $4A, $5A, $6A, $6A, $7A, $00, $4C, $5C, $6C, $7C, $4E, $5E, $6E, $7E, $FF

Text_CreditBottom:                      ; $FE6C
        .byte $4B, $5B, $6B, $6B, $7B, $00, $4D, $5D, $6D, $7D, $4F, $5F, $6F, $7F, $FF

Text_ToBeContinued:                     ; $FE7B
        ; "TO BE CONTINUED..."
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $F4, $C0, $00, $D6, $DC, $00, $D8, $C0
        .byte $EC, $F4, $E4, $EC, $F6, $DC, $DA, $B0, $B0, $B0
        .byte $FF

; per-tile solidity table used by map 0; also the blank blast picture.
Map_Solid0:                             ; $FE96
        .res 256, $00
