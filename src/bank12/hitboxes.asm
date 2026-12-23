; Bank entry points and hit box sizes
; bank 12, $8000-$816B

; entry: Background_Update
Background_UpdateEntry:                 ; $8000
        JMP Background_Update

; entry: Map_BuildRow
Map_BuildRowEntry:                      ; $8003
        JMP Map_BuildRow

; entry: Map_BuildAttr
Map_BuildAttrEntry:                     ; $8006
        JMP Map_BuildAttr

; entry: Collisions_Update
Collisions_UpdateEntry:                 ; $8009
        JMP Collisions_Update

; no reader found: $800C-$800E
; Spare slot of the jump table; it leads into the middle of a routine.
        .byte $4C, $BE, $8B

; entry: StatusRow_BuildTop
StatusRow_BuildTopEntry:                ; $800F
        JMP StatusRow_BuildTop

; entry: StatusRow_BuildBottom
StatusRow_BuildBottomEntry:             ; $8012
        JMP StatusRow_BuildBottom

; entry: Enemies_KillAll0
Enemies_KillAllEntry0:                  ; $8015
        JMP Enemies_KillAll0

; entry: Enemies_KillAll1
Enemies_KillAllEntry1:                  ; $8018
        JMP Enemies_KillAll1

; entry: Enemies_KillAll2
Enemies_KillAllEntry2:                  ; $801B
        JMP Enemies_KillAll2

; entry: Title_Wave
Title_WaveEntry:                        ; $801E
        JMP Title_Wave

; entry: Palette_UpdateFades
Palette_FadeEntry:                      ; $8021
        JMP Palette_UpdateFades

; half width (4) and half height (4) per ship slot.
Ship_HitboxTable:                       ; $8024
        .byte $03, $08, $08, $10

Ship_HalfHeight:                        ; $8028
        .byte $03, $08, $08, $10

; per enemy_type, in 2-pixel units.
Enemy_HalfWidth:                        ; $802C
        .byte $04, $04, $04, $04, $04, $04, $06, $08, $08, $04, $04, $04, $04, $04, $04, $04
        .byte $04, $04, $04, $04, $06, $04, $04, $04, $08, $08, $08, $04, $04, $04, $02, $04
        .byte $04, $04, $04, $06, $04, $02, $08, $0C, $06, $04, $06, $04, $04, $04, $04, $06
        .byte $08, $04, $04, $04, $04, $08, $08, $08, $04, $04, $04, $04, $04, $04, $04, $04
        .byte $04, $04, $02, $04, $04, $07, $04, $04, $02, $04, $02, $07, $00, $04, $04, $04
        .byte $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
        .byte $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $06, $06, $06, $00, $00, $06, $04, $00

; per enemy_type, in 2-pixel units.
Enemy_HalfHeight:                       ; $80AC
        .byte $04, $04, $04, $04, $04, $04, $04, $08, $08, $04, $04, $04, $04, $04, $04, $04
        .byte $04, $04, $04, $04, $06, $04, $04, $04, $08, $08, $08, $04, $04, $04, $08, $04
        .byte $04, $04, $04, $08, $04, $08, $0C, $0C, $08, $04, $08, $04, $04, $04, $04, $08
        .byte $04, $08, $04, $04, $04, $08, $08, $04, $04, $04, $04, $04, $04, $04, $04, $04
        .byte $04, $04, $04, $04, $04, $07, $04, $04, $03, $04, $02, $07, $04, $04, $04, $04
        .byte $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
        .byte $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $04, $04, $04, $00, $00, $04, $04, $00

; per bullet_type.
Bullet_HalfWidth:                       ; $812C
        .byte $03, $03, $03, $06, $03, $03, $03, $06, $07, $03, $03, $06, $08, $08, $08, $03
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

; per bullet_type.
Bullet_HalfHeight:                      ; $814C
        .byte $03, $03, $03, $06, $18, $20, $10, $06, $07, $03, $10, $06, $10, $10, $10, $10
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
