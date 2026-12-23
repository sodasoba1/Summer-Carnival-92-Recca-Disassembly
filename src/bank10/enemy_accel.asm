; Shared acceleration and orbits
; bank 10, $9A97-$9B6D

; enemy_vx += A/256.
;   In: X = enemy, A = amount
;   Changes: A
Enemy_AccelRight:                       ; $9A97
        CLC
        ADC enemy_vx_frac,X
        STA enemy_vx_frac,X
        BCC @no_carry
        INC enemy_vx,X
@no_carry:
        RTS

; enemy_vx -= A/256.
;   In: X = enemy, A = amount
;   Changes: A
Enemy_AccelLeft:                        ; $9AA4
        STA amount
        LDA enemy_vx_frac,X
        SEC
        SBC amount
        STA enemy_vx_frac,X
        BCS @no_borrow
        DEC enemy_vx,X
@no_borrow:
        RTS

; enemy_vy += A/256.
;   In: X = enemy, A = amount
;   Changes: A
Enemy_AccelDown:                        ; $9AB5
        CLC
        ADC enemy_vy_frac,X
        STA enemy_vy_frac,X
        BCC @no_carry
        INC enemy_vy,X
@no_carry:
        RTS

; enemy_vy -= A/256.
;   In: X = enemy, A = amount
;   Changes: A
Enemy_AccelUp:                          ; $9AC2
        STA amount
        LDA enemy_vy_frac,X
        SEC
        SBC amount
        STA enemy_vy_frac,X
        BCS @no_borrow
        DEC enemy_vy,X
@no_borrow:
        RTS

; Place enemy X at angle A, radius Y around enemy X-1; explode if that one is gone (returns to
; the caller's caller).
;   In: X = enemy, A = angle, Y = radius
;   Changes: A
Enemy_OrbitPrevious:                    ; $9AD3
        STA orbit_angle
        LDA enemy_flags-1,X
        BPL Enemy_ChainBroken
        LDA enemy_type-1,X
        CMP enemy_type,X
        BNE Enemy_ChainBroken
        LDA enemy_flags-1,X             ; part in front is off the screen: hide this one too
        AND #OBJ_COARSE
        BNE Enemy_Hide
        LDA orbit_angle
        JSR PolarToVector
        LDA #$00
        STA sign_x
        STA sign_y
        LDA vec_x
        CLC
        ADC enemy_x_frac-1,X
        STA enemy_x_frac,X
        LDA vec_x+1
        BPL @store_x
        DEC sign_x
@store_x:
        ADC enemy_x-1,X
        STA enemy_x,X
        LDA sign_x                      ; left the 0-255 range: hide
        ADC #$00
        BNE Enemy_Hide
        LDA vec_y
        CLC
        ADC enemy_y_frac-1,X
        STA enemy_y_frac,X
        LDA vec_y+1
        BPL @store_y
        DEC sign_y
@store_y:
        ADC enemy_y-1,X
        STA enemy_y,X
        LDA sign_y
        ADC #$00
        BNE Enemy_Hide

; Set or clear the "do not draw/move" mode from the position.
; OBJ_COARSE stands for "hidden" in chains and rings; they are placed, not moved.
Enemy_HideOffscreen:                    ; $9B28
        LDA enemy_x,X                   ; inside the screen: draw it
        CLC
        ADC #$08                        ; within 8 pixels of a side
        CMP #$10                        ; 16 = 8 on either side
        BCC Enemy_Hide
        LDA enemy_y,X
        CMP #$D0                        ; below the play field
        BCS Enemy_Hide
        LDA enemy_flags,X
        AND #<~OBJ_COARSE
        STA enemy_flags,X
        RTS

Enemy_Hide:                             ; $9B40
        LDA enemy_flags,X               ; park it out of sight
        ORA #OBJ_COARSE
        STA enemy_flags,X
        LDA #$00
        STA enemy_angle,X
        LDA #$D7                        ; below the play field
        STA enemy_x,X
        STA enemy_y,X
        RTS

Enemy_ChainBroken:                      ; $9B54
        PLA                             ; drop the return address of the caller
        PLA
        JMP Kill_Explode

; Turn toward the player once every enemy_anim frames.
Enemy_TurnToPlayerSlow:                 ; $9B59
        INC enemy_var,X
        LDA enemy_var,X
        SEC
        SBC enemy_anim,X
        BNE @exit
        STA enemy_var,X
        LDA #$02                        ; by 2 steps of 1/128 turn
        JMP Enemy_TurnToPlayer
@exit:
        RTS
