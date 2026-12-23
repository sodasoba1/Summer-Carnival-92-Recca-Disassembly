; Hits on the player, items and the bomb
; bank 12, $84CE-$871C

; Test the player against enemies, items and solid background.
Ship_HitEnemies:                        ; $84CE
        LDA a:ship_type
        BNE @exit                       ; only while the player flies it
        LDA solid_bg_on                 ; background collision
        BEQ @off
        LDA ship_hit_wall               ; set by the IRQ probe
        BNE @crash
@off:
        LDA ship_x
        LSR A
        STA hit_x
        LDA ship_y
        LSR A
        STA hit_y
        LDA #ENEMY_SLOTS-1
        STA slot
@next_slot:
        LDX slot
        LDA enemy_flags,X
        BPL @next
        LDY enemy_type,X
        LDA Enemy_HalfWidth,Y
        CLC
        ADC #$02                        ; size of the player
        STA hit_w
        LDA enemy_x,X                   ; distance in x
        LSR A
        SEC
        SBC hit_x
        BPL @positive1
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive1:
        CMP hit_w
        BCS @next
        LDA Enemy_HalfHeight,Y          ; distance in y
        CLC
        ADC #$02                        ; half the size of the ship's core
        STA hit_h
        LDA enemy_y,X
        LSR A
        SEC
        SBC hit_y
        BPL @positive2
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive2:
        CMP hit_h
        BCC @touched
@next:
        DEC slot
        BPL @next_slot
@exit:
        RTS
@touched:
        LDA enemy_type,X                ; type $78 and up are items
        SEC
        SBC #$78                        ; first item type
        BCS Item_Collect
        BIT ship_flags                  ; invincible
        BVS @next
        LDA enemy_hp,X                  ; open or closing hatches and explosions do no harm
        BEQ @next
@crash:
        JMP Ship_Explode

; Jump to the pick-up handler for item X.
Item_Collect:                           ; $8542
        ASL A
        TAY
        LDA Item_CollectTable,Y
        STA ptr
        LDA Item_CollectTable+1,Y
        STA ptr+1
        JMP (ptr)

; per enemy_type $78-$7F.
Item_CollectTable:                      ; $8551
        .addr Item_Points, Item_Option, Item_MainWeapon, Kill_Nothing
        .addr Kill_Nothing, Item_ExtraShip, Kill_Nothing, Kill_Nothing

; Test the player, options and charge glow against bullets.
Bullets_HitShips:                       ; $8561
        LDA #$02                        ; 100 points per bullet absorbed
        STA score_digit
        LDX #SHIP_SLOTS-1
@ship_loop:
        LDA ship_flags,X
        BPL @next_ship
        LDA ship_x,X
        STA hit_x
        LDA ship_y,X
        STA hit_y
        LDA Ship_HitboxTable,X
        STA hit_w
        LDA Ship_HalfHeight,X
        STA hit_h
        CPX #SHIP_SLOTS-1
        BNE @test_bullets
        LDA ship_frame,X                ; charge glow protects only when lit
        BEQ @next_ship
@test_bullets:
        LDY #BULLET_SLOTS-1
@bullet_loop:
        LDA bullet_flags,Y
        BPL @next_bullet
        TXA
        PHA
        LDX bullet_type,Y
        LDA Bullet_HalfWidth,X
        CLC
        ADC hit_w
        STA reach_x
        LDA Bullet_HalfHeight,X
        CLC
        ADC hit_h
        STA reach_y
        PLA
        TAX
        LDA bullet_x,Y                  ; distance in x
        SEC
        SBC hit_x
        BPL @positive1
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive1:
        CMP reach_x
        BCS @next_bullet
        LDA bullet_y,Y                  ; distance in y
        SEC
        SBC hit_y
        BPL @positive2
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive2:
        CMP reach_y
        BCS @next_bullet
        LDA bullet_flags,Y              ; beams are not used up
        ASL A                           ; bit 6: BULLET_PIERCES
        BMI @not_used_up
        STA bullet_flags,Y              ; shifted out of the active bit: slot free
        LDA #$01
        JSR Score_Add
@not_used_up:
        CPX #$00                        ; slot 0 = the player
        BEQ Ship_Explode
@next_bullet:
        DEY
        BPL @bullet_loop
@next_ship:
        DEX
        BPL @ship_loop
        RTS

; Destroy the player unless invincible.
Ship_Explode:                           ; $85E1
        BIT ship_flags
        BVS @exit
        LDY #2                          ; 3 times
@next_slot:
        LDA a:ship_flags,Y              ; player and both options explode
        ORA #OBJ_CHR1
        STA a:ship_flags,Y
        LDA #SHIP_PLAYER_EXPLODING
        STA a:ship_type,Y
        LDA #$00
        STA ship_frame,Y
        STA ship_timer,Y
        DEY
        BPL @next_slot
        LDA ship_flags
        ORA #SHIP_INVINCIBLE|OBJ_CHR1
        STA ship_flags
        LDA #$00
        STA a:charge
        LDA #SFX_SHIP_LOST
        STA snd_request_sfx
@exit:
        RTS

; Point item: worth more for each one in a row.
Item_Points:                            ; $860F
        LDA #SFX_ITEM_POINTS
        STA snd_request_sfx
        LSR enemy_flags,X               ; item is gone
        LDY ship_target
        LDA Item_PointValues,Y          ; longer chains are worth more
        STA enemy_score,X
        JSR Score_AddEnemy
        LDA ship_target
        CMP #15                         ; end of the value table
        BEQ @exit
        INC ship_target
@exit:
        RTS

; enemy_score value per chain step.
Item_PointValues:                       ; $862C
        .byte $51, $61, $71, $81, $91, $12, $22, $32, $42, $52, $62, $72, $82, $92, $13, $23

; Main weapon item: same type raises the level, another type switches.
Item_MainWeapon:                        ; $863C
        LDA #SFX_ITEM_WEAPON
        STA snd_request_sfx
        LSR enemy_flags,X
        LDA #$00
        STA ship_aux
        LDA enemy_frame,X
        CMP main_weapon                 ; same letter: level up
        BNE @switch_weapon
        LDA main_weapon_level           ; already at the top level: points
        CMP #2                          ; top level
        BNE @level_up
        JMP Score_AddEnemy
@level_up:
        INC main_weapon_level
        RTS
@switch_weapon:
        STA main_weapon                 ; the level stays
        RTS

; Option item: create the options or switch their type.
Item_Option:                            ; $865D
        LDA #SFX_ITEM_WEAPON
        STA snd_request_sfx
        LSR enemy_flags,X
        LDA ship_flags+1
        BMI @have_one                   ; no option yet: create the first
        LDA #OBJ_ACTIVE|OBJ_CHR2|OBJ_PAL3
        STA ship_flags+1
        LDA #SHIP_OPTION
        STA a:ship_type+1
        BPL @set_type
@have_one:
        LDA ship_flags+2
        BMI @have_both
        LDA #OBJ_ACTIVE|OBJ_CHR2|OBJ_PAL3 ; create the second
        STA ship_flags+2
        LDA #SHIP_OPTION
        STA a:ship_type+2
        BPL @set_type
@have_both:
        LDA enemy_frame,X               ; same letter twice: points
        CMP option_type
        BNE @set_type
        JMP Score_AddEnemy
@set_type:
        LDA enemy_frame,X
        STA option_type
        LDA #$20                        ; one on each side
        STA ship_timer+1
        LDA #$60                        ; angle: left
        STA ship_timer+2
        RTS

; Extra ship, up to the mode's limit; otherwise points.
Item_ExtraShip:                         ; $869B
        LDA #SFX_ONE_UP
        STA snd_request_sfx
        LSR enemy_flags,X
        LDY a:game_mode
        LDA lives
        CMP Item_ShipLimits,Y
        BEQ @at_limit
        INC lives
        RTS
@at_limit:
        JMP Score_AddEnemy

; highest value of lives per game_mode.
Item_ShipLimits:                        ; $86B1
        .byte $07, $07, $07, $07, $07, $07, $63, $63

; Damage every enemy inside the blast.
Bomb_HitEnemies:                        ; $86B9
        LDX #ENEMY_SLOTS-1
@next_slot:
        LDA enemy_flags,X
        BPL @next
        LDA enemy_hp,X
        BMI @next
        BEQ @next
        LDA enemy_x,X
        LSR A
        SBC hit_x
        ADC #$1C                        ; within 56 pixels to each side
        CMP #$38                        ; 112 pixels, halved
        BCS @next
        LDA enemy_y,X
        LSR A
        SBC hit_y                       ; and from its top row to 112 pixels below
        CMP #$38                        ; 112 pixels, halved
        BCS @next
        JSR Enemy_Damage
@next:
        DEX
        BPL @next_slot
        RTS

; Remove every bullet inside the blast.
Bomb_ClearBullets:                      ; $86E3
        LDX #BULLET_SLOTS-1
@next_slot:
        LDA bullet_flags,X
        BPL @next
        LDA bullet_x,X
        LSR A
        SBC hit_x
        ADC #$1C                        ; 28 * 2 = 56 pixels
        CMP #$38                        ; 112 pixels, halved
        BCS @next
        LDA bullet_y,X
        LSR A
        SBC hit_y
        CMP #$38                        ; 112 pixels, halved
        BCS @next
        STA bullet_flags,X              ; A < $38: active bit clear
@next:
        DEX
        BPL @next_slot
        RTS

; Count bomb_timer down (or flicker it while paused).
Bomb_TickTimer:                         ; $8707
        LDA paused
        BNE @when_paused
        LDA bomb_timer
        BEQ @exit
        DEC bomb_timer
        RTS
@when_paused:
        LDA bomb_timer
        BEQ @exit
        LDA bomb_timer
        EOR #$01                        ; changes every frame while paused
        STA bomb_timer
@exit:
        RTS
