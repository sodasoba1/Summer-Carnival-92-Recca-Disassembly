; Hit tests and damage
; bank 12, $816C-$82A7

; Bomb timer, backdrop flash, then shots/enemies on odd frames and player/bomb hits on even
; ones.
Collisions_Update:                      ; $816C
        JSR Bomb_TickTimer              ; count down the bomb
        LDA palette                     ; backdrop flash fades
        CMP #COLOR_BLACK
        BEQ @hits
        SEC
        SBC #$10                        ; one step darker
        BCS @in_range
        LDA #COLOR_BLACK
@in_range:
        STA palette
@hits:
        LDA paused
        BNE Kill_Nothing
        LDA a:ship_type
        CMP #SHIP_PLAYER_AUTOPILOT
        BEQ Kill_Nothing
        LDA frame_counter
        LSR A                           ; odd frames: shots against enemies
        BCC @even_frame
        JMP Shots_HitEnemies
@even_frame:
        JSR Ship_HitEnemies             ; even frames: enemies and bullets against the player
        JSR Bullets_HitShips
        LDA frame_counter
        AND #$03                        ; the bomb works every 4th frame
        BNE Kill_Nothing
        LDA bomb_timer
        BEQ Kill_Nothing
        LDA bomb_x
        LSR A                           ; work in 2-pixel units
        STA hit_x
        LDA bomb_row
        ASL A                           ; rows of 8 pixels
        ASL A
        STA hit_y
        JSR Bomb_HitEnemies
        JMP Bomb_ClearBullets

; Kill handler of objects that cannot be destroyed; also a shared RTS.
Kill_Nothing:                           ; $81B4
        RTS

; Test every shot against every enemy.
Shots_HitEnemies:                       ; $81B5
        LDX #$00
@enemy_loop:
        TXA
        PHA
        LDA enemy_flags,X
        BPL @next_enemy
        LDA enemy_hp,X                  ; vulnerable ones only
        BEQ @next_enemy
        LDA enemy_x,X                   ; work in 2-pixel units
        LSR A
        STA hit_x
        LDA enemy_y,X
        LSR A
        STA hit_y
        LDY enemy_type,X                ; shot size 4 is added
        LDA Enemy_HalfWidth,Y
        CLC
        ADC #$04                        ; half the size of a shot
        STA hit_w
        LDA Enemy_HalfHeight,Y
        CLC
        ADC #$04                        ; half the size of a shot
        STA hit_h
        LDY #SHOT_SLOTS-1
@shot_loop:
        TYA
        PHA
        LDA a:shot_flags,Y
        BPL @next_shot
        LDA shot_type,Y                 ; a spark hits nothing
        BEQ @next_shot
        LDA shot_x,Y                    ; distance in x
        LSR A
        SEC
        SBC hit_x
        BPL @positive1
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive1:
        CMP hit_w                       ; |dx| < half widths
        BCS @next_shot
        LDA shot_y,Y                    ; distance in y
        LSR A
        SEC
        SBC hit_y
        BPL @positive2
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive2:
        CMP hit_h                       ; |dy| < half heights
        BCS @next_shot
        JSR Enemy_TakeHit
        PLA                             ; one hit per enemy and frame
        JMP @next_enemy
@next_shot:
        PLA
        TAY
        DEY
        BPL @shot_loop
@next_enemy:
        PLA
        TAX
        INX
        CPX #ENEMY_SLOTS
        BNE @enemy_loop
        RTS

; Kill every vulnerable enemy.
Enemies_KillAll0:                       ; $8227
        LDX #ENEMY_SLOTS-1
@next_slot:
        LDA enemy_flags,X
        BPL @next
        JSR Enemy_Kill
@next:
        DEX
        BPL @next_slot
        RTS

; Same.
Enemies_KillAll1:                       ; $8234
        LDX #ENEMY_SLOTS-1
@next_slot:
        LDA enemy_flags,X
        BPL @next
        JSR Enemy_Kill
@next:
        DEX
        BPL @next_slot
        RTS

; Same.
Enemies_KillAll2:                       ; $8241
        LDX #ENEMY_SLOTS-1
@next_slot:
        LDA enemy_flags,X
        BPL @next
        JSR Enemy_Kill
@next:
        DEX
        BPL @next_slot
        RTS

; Shot Y hits enemy X: turn the shot into a spark, then damage.
Enemy_TakeHit:                          ; $824E
        LDA enemy_hp,X
        BMI Shot_ToSpark                ; invulnerable: just a spark
        CMP #$01                        ; last hit point?
        BNE @use_up_shot
        LDA a:shot_flags,Y
        AND #SHOT_PIERCES               ; piercing shots go on through a dying enemy
        BNE Enemy_Damage
@use_up_shot:
        JSR Shot_ToSpark

; Take one hit point; at zero, score it and run its kill handler.
;   In: X = enemy
;   Changes: A, Y
Enemy_Damage:                           ; $8261
        TXA                             ; enemy slot 0 with the map standing still: a boss was hit
        ORA script_running
        ORA scroll_speed
        BNE @count_hit
        LDA #COLOR_RED                  ; flash the backdrop
        STA palette
        JSR Zanki_RevengeShot           ; Zanki Attack: bosses shoot back with every hit
@count_hit:
        DEC enemy_hp,X                  ; still alive?
        BNE @exit
        JSR Score_AddEnemy
        LDY enemy_type,X
        LDA Enemy_KillTableLo,Y         ; kill handler
        STA ptr
        LDA Enemy_KillTableHi,Y
        STA ptr+1
        JMP (ptr)
@exit:
        RTS

; Turn shot Y into the hit spark (type 0).
Shot_ToSpark:                           ; $8289
        LDA #$00
        STA shot_type,Y
        STA shot_frame,Y
        RTS

; Run enemy X's kill handler unless it is invulnerable.
;   In: X = enemy
;   Changes: A, Y
Enemy_Kill:                             ; $8292
        LDA enemy_hp,X
        BMI @exit
        LDY enemy_type,X
        LDA Enemy_KillTableLo,Y
        STA ptr
        LDA Enemy_KillTableHi,Y
        STA ptr+1
        JMP (ptr)
@exit:
        RTS
