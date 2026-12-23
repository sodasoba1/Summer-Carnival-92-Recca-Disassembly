; Shared enemy steering, bouncing and backgrounds
; bank 10, $97C0-$99E6

; Turn enemy_angle toward the player by A. Carry set = already on target.
;   In: X = enemy, A = step
;   Out: carry set = already on target
;   Changes: A, Y
Enemy_TurnToPlayer:                     ; $97C0
        STA aim_step
        LDA enemy_x,X
        STA aim_x
        LDA enemy_y,X
        STA aim_y
        LDA enemy_angle,X
        STA aim_angle
        JSR Heading_TurnToPlayer
        BEQ @on_target
        CLC
        ADC enemy_angle,X
        STA enemy_angle,X
        CLC
        RTS
@on_target:
        SEC
        RTS

; Same for bullet X.
;   In: X = bullet (bullet_var = angle), A = step
;   Out: carry set = already on target
;   Changes: A, Y
Bullet_TurnToPlayer:                    ; $97E1
        STA aim_step
        LDA bullet_x,X
        STA aim_x
        LDA bullet_y,X
        STA aim_y
        LDA bullet_var,X
        STA aim_angle
        JSR Heading_TurnToPlayer
        BEQ @on_target
        CLC
        ADC bullet_var,X
        STA bullet_var,X
        CLC
        RTS
@on_target:
        SEC
        RTS

; Compare the distance to the player for headings -step, 0, +step; return the better turn in A.
Heading_TurnToPlayer:                   ; $9802
        TXA
        PHA
        LDA aim_angle
        JSR Heading_DistanceToPlayer    ; distance straight ahead
        LDA dist
        STA best_dist
        LDA dist+1
        STA best_dist+1
        LDA aim_angle                   ; a step to the left
        SEC
        SBC aim_step
        JSR Heading_DistanceToPlayer
        LDA dist+1
        CMP best_dist+1
        BNE @compare_left
        LDA dist
        CMP best_dist
@compare_left:
        BEQ @try_right
        BCC @turn_left
@try_right:
        LDA aim_angle                   ; a step to the right
        CLC
        ADC aim_step
        JSR Heading_DistanceToPlayer
        LDA dist+1
        CMP best_dist+1
        BNE @compare_right
        LDA dist
        CMP best_dist
@compare_right:
        BEQ @keep_heading
        BCC @turn_right
@keep_heading:
        PLA
        TAX
        LDA #$00
        RTS
@turn_right:
        PLA
        TAX
        LDA aim_step
        CLC
        RTS
@turn_left:
        PLA
        TAX
        LDA #$00
        SEC
        SBC aim_step
        SEC
        RTS

; Squared distance to the player from the point one step along heading A.
;   In: A = angle, aim_x, aim_y
;   Out: dist
;   Changes: A, X
Heading_DistanceToPlayer:               ; $9851
        JSR Heading_Offset
        LDA aim_x
        CLC
        ADC vec_x+1
        SEC
        SBC ship_x
        BCS @positive1
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive1:
        JSR Square
        LDA vec_x
        STA dist
        LDA vec_x+1
        STA dist+1
        LDA aim_y
        CLC
        ADC vec_y+1
        SEC
        SBC ship_y
        BCS @positive2
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive2:
        JSR Square
        CLC
        LDA dist
        ADC vec_x
        STA dist
        LDA dist+1
        ADC vec_x+1
        STA dist+1
        RTS

; no reader found: $9890-$989F
; Code without a caller: enemy_frame = 8-way frame of enemy_angle.
        .byte $BD, $31, $06, $18, $69, $08, $29, $7F, $4A, $4A, $4A, $4A, $9D, $91, $04, $60

; enemy_frame = 16-way frame for a 128-step angle.
;   In: X = enemy
;   Changes: A
Enemy_FrameFromAngle:                   ; $98A0
        LDA enemy_angle,X
        CLC
        ADC #$04                        ; nearest of 16 frames
        AND #$7F                        ; one turn = 128
        LSR A
        LSR A
        LSR A
        STA enemy_frame,X
        RTS

; Same, using frames $10-$1F.
Enemy_FrameFromAngle10:                 ; $98AF
        LDA enemy_angle,X
        CLC
        ADC #$04                        ; nearest of 16 frames
        AND #$7F                        ; one turn = 128
        LSR A
        LSR A
        LSR A
        ORA #$10                        ; frames 16-31
        STA enemy_frame,X
        RTS

; enemy_frame = 16-way frame for a 64-step angle.
Enemy_FrameFromHalfAngle:               ; $98C0
        LDA enemy_angle,X
        CLC
        ADC #$02                        ; nearest of 16 frames
        AND #$3F                        ; half a turn = 64: the object is symmetrical
        LSR A
        LSR A
        STA enemy_frame,X
        RTS

; Scroll the background so that a tile-drawn boss follows enemy X; A = its Y offset.
;   In: X = enemy, A = Y offset of the picture
;   Changes: A, Y
; The map position is 256 lines ahead so that it never gets negative.
Boss_ScrollBgToEnemy:                   ; $98CE
        STA boss_row
        LDA enemy_y,X
        SEC
        SBC boss_row
        STA boss_row
        LDA #$00
        SBC #$00
        STA boss_row+1
        LDA boss_row
        CLC
        ADC #$00
        STA boss_row
        LDA boss_row+1
        ADC #$01
        STA boss_row+1
        LDA #$00
        SEC
        SBC boss_row
        TAY
        LDA #$00
        SBC boss_row+1
        JSR MapPos_ToScrollY
        STA scroll_y

; Horizontal part only.
Boss_ScrollBgX:                         ; $98FA
        LDA enemy_x,X
        CLC
        ADC enemy_vx,X                  ; one frame ahead: the scroll is used in the next frame
        STA boss_x
        LDA #$80                        ; screen centre
        SEC
        SBC boss_x
        STA scroll_x
        LDA #$54                        ; $54 with the borrow gives $A8 or $A9: PPUCTRL with the name table bit
        ROL A
        EOR #$01
        STA ppuctrl_shadow
        RTS

; Reflect enemy_angle at the left/right edges. Carry clear = bounced.
;   In: X = enemy
;   Out: carry clear = bounced
;   Changes: A
Enemy_BounceX:                          ; $9912
        LDA enemy_x,X
        CLC                             ; within 16 pixels of an edge
        ADC #$10                        ; -16..15 becomes 0-31
        CMP #$20                        ; 32 = 16 on either side
        BCS @exit
        LDA #$80                        ; angle -> 128 - angle
        SEC
        SBC enemy_angle,X
        STA enemy_angle,X
        LDA enemy_x,X
        BMI @right_edge
        LDA #$10                        ; put it back inside
        BNE @store
@right_edge:
        LDA #$F0                        ; 16 pixels from the right edge
@store:
        STA enemy_x,X
        LDA #$00
        STA enemy_x_frac,X
        CLC
@exit:
        RTS

; Reflect enemy_angle at the top/bottom edges. Carry clear = bounced.
;   In: X = enemy
;   Out: carry clear = bounced
;   Changes: A
Enemy_BounceY:                          ; $993A
        LDA enemy_y,X
        CLC                             ; above row 16 or below row 208
        ADC #$30                        ; 208..271 becomes 0-63
        CMP #$40                        ; rows 208-255 or 0-15
        BCS @exit
        LDA #$40                        ; angle -> 64 - angle
        SEC
        SBC enemy_angle,X
        STA enemy_angle,X
        LDA enemy_y,X
        BMI @bottom_edge
        LDA #$10                        ; row 16
        BNE @store
@bottom_edge:
        LDA #$D0                        ; row 208
@store:
        STA enemy_y,X
        LDA #$00
        STA enemy_y_frac,X
        CLC
@exit:
        RTS

; Reverse horizontal velocity at the screen edges.
Enemy_ReverseVx:                        ; $9962
        LDA enemy_x,X
        SEC
        SBC #$10                        ; 16 becomes 0
        CMP #$E1                        ; between 16 and 240: nothing to do
        BCC @exit
        LDA #$00
        SEC
        SBC enemy_vx,X
        STA enemy_vx,X
@exit:
        RTS

; Reverse vertical velocity at the screen edges.
Enemy_ReverseVy:                        ; $9976
        LDA enemy_y,X
        SEC
        SBC #$10                        ; 16 becomes 0
        CMP #$B1                        ; between 16 and 192: nothing to do
        BCC @exit
        LDA #$00
        SEC
        SBC enemy_vy,X
        STA enemy_vy,X
@exit:
        RTS

; Chain segment: take over the path of enemy X-1.
; The unused speed fields are a queue of the positions of the part in front.
Enemy_FollowPrevious:                   ; $998A
        LDA enemy_flags-1,X             ; part in front gone?
        BPL @chain_broken
        LDA enemy_type-1,X
        CMP enemy_type,X
        BNE @chain_broken
        LDA #HP_INVULNERABLE
        STA enemy_hp,X
        LDA enemy_flags-1,X
        ORA #OBJ_STILL
        STA enemy_flags,X
        AND #$10                        ; every part moves only while it is on the move
        BNE @exit
        LDA enemy_vx,X                  ; position <- queue <- part in front
        STA enemy_x,X
        LDA enemy_vy,X
        STA enemy_y,X
        LDA enemy_vx_frac,X
        STA enemy_vx,X
        LDA enemy_vy_frac,X
        STA enemy_vy,X
        LDA enemy_state,X
        STA enemy_vx_frac,X
        LDA enemy_anim,X
        STA enemy_vy_frac,X
        LDA enemy_x-1,X
        STA enemy_state,X
        LDA enemy_y-1,X
        STA enemy_anim,X
@exit:
        RTS
@chain_broken:
        DEC enemy_var,X                 ; the rest explodes one after the other
        LDA enemy_var,X
        ASL A
        BNE @exit
        BCS @big                        ; carry still set: the last one goes with a bigger bang
        JMP Kill_Explode
@big:
        JMP Kill_ExplodeBig
