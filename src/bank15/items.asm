; Item drops
; bank 15, $EB4A-$EC35

; Every 16 kills drop an item; periodically an extra ship.
;   In: X = dead enemy
;   Changes: A, Y
Item_CountKill:                         ; $EB4A
        INC item_kills                  ; 16 kills per item
        BNE @check_16th                 ; every kill counts
        INC item_kills_hi
        LDA item_kills_hi
        LDY a:game_mode                 ; every 256 kills, by mode, an extra ship
        AND Item_ExtraShipMask,Y
        BEQ @extra_ship
@check_16th:
        LDA item_kills
        AND #$0F                        ; every 16 kills
        BNE @exit
        LDA item_kills
        LSR A                           ; drops take turns, 8 in a row
        LSR A
        LSR A
        LSR A
        AND #$07                        ; eight tables
        TAY
        LDA Item_DropTableLo,Y
        STA ptr
        LDA Item_DropTableHi,Y
        STA ptr+1
        JMP (ptr)
@exit:
        RTS
@extra_ship:
        JMP Item_DropExtraShip

; item routine per drop number.
Item_DropTableLo:                       ; $EB7F
        .lobytes Item_DropOption, Item_DropPoints, Item_DropMainWeapon, Item_DropPoints
        .lobytes Item_DropOption, Item_DropPoints, Item_DropMainWeapon, Item_DropPoints

Item_DropTableHi:                       ; $EB87
        .hibytes Item_DropOption, Item_DropPoints, Item_DropMainWeapon, Item_DropPoints
        .hibytes Item_DropOption, Item_DropPoints, Item_DropMainWeapon, Item_DropPoints

; per game_mode.
; An extra ship when item_kills_hi AND this is 0: every 512 kills in a normal game, 1024 in
; Score and Time Attack, 256 in Zanki Attack.
Item_ExtraShipMask:                     ; $EB8F
        .byte $01

; no reader found: $EB90-$EB90
; game_mode is always even, so every second entry is never read.
        .byte $01
        .byte $03

; no reader found: $EB92-$EB92
; Odd game_mode, as above.
        .byte $03
        .byte $03

; no reader found: $EB94-$EB94
; Odd game_mode, as above.
        .byte $03
        .byte $00

; no reader found: $EB96-$EB96
; Odd game_mode, as above.
        .byte $00

; Type $78.
Item_DropPoints:                        ; $EB97
        JSR FindFreeEnemy
        BMI @no_slot
        LDA #ENEMY_ITEM_POINTS
        STA enemy_type,Y
        LDA #$00
        STA enemy_frame,Y
        LDA #$02                        ; sprite palette
        BPL Item_Init
@no_slot:
        DEC item_kills                  ; no room: try again with the next kill
        RTS

; Type $79.
Item_DropOption:                        ; $EBAE
        JSR FindFreeEnemy
        BMI @no_slot
        LDA #ENEMY_ITEM_OPTION
        STA enemy_type,Y
        LDA option_type                 ; starts as the option in use and changes from there
        STA enemy_frame,Y
        LDA #$14                        ; 10000 points
        STA enemy_score,Y
        LDA #$03                        ; sprite palette
        BPL Item_Init
@no_slot:
        RTS

; Type $7A.
Item_DropMainWeapon:                    ; $EBC7
        JSR FindFreeEnemy
        BMI @no_slot
        LDA #ENEMY_ITEM_WEAPON
        STA enemy_type,Y
        LDA main_weapon                 ; starts as the weapon in use and changes from there
        STA enemy_frame,Y
        LDA #$14                        ; 10000 points
        STA enemy_score,Y
        LDA #$02                        ; sprite palette
        BPL Item_Init
@no_slot:
        RTS

; Type $7D.
Item_DropExtraShip:                     ; $EBE0
        JSR FindFreeEnemy
        BMI @no_slot
        LDA #ENEMY_ITEM_ONE_UP
        STA enemy_type,Y
        LDA #$00
        STA enemy_frame,Y
        LDA #$23                        ; 2000 points
        STA enemy_score,Y
        LDA #$02                        ; sprite palette
        BPL Item_Init
@no_slot:
        RTS

; Place item Y at enemy X.
;   In: X = dead enemy, Y = new slot, A = palette bits
;   Changes: A
Item_Init:                              ; $EBF9
        STA item_palette
        LDA game_active
        BEQ @run_over
        LDA #OBJ_ACTIVE|OBJ_CHR2
        ORA item_palette
        STA a:enemy_flags,Y
        LDA #$60                        ; sinks 3/8 pixel per frame
        STA enemy_vy_frac,Y
        LDA #$00
        STA enemy_vx_frac,Y
        STA enemy_vx,Y
        STA enemy_vy,Y
        STA enemy_anim,Y
        STA enemy_hp,Y
        LDA enemy_y,X
        STA enemy_y,Y
        LDA enemy_x,X
        STA enemy_x,Y
        BMI @from_right                 ; sway around a point 24 pixels nearer to the centre
        CLC
        ADC #$18                        ; 24 pixels
        BNE @store
@from_right:
        SEC
        SBC #$18                        ; 24 pixels
@store:
        STA enemy_var,Y
@run_over:
        RTS
