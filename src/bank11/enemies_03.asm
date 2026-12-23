; Enemies: PodEscort and Hatch
; bank 11, $A5E4-$A732

; Type $28: bounces off the walls with two armed pods.
; Three parts: frames 0-3 the ship, 4 a pod, 5 a pod on its own.
PodEscort_Update:                       ; $A5E4
        LDA enemy_frame,X
        CMP #4                          ; frames 4 and 5 are the pod
        BEQ @pod
        CMP #$05                        ; frames 4 and 5 are the pod
        BEQ @pod_fire
        LDA #$31                        ; frames 0-3, 2 ticks each
        JSR Enemy_AnimLoop
        LDY enemy_state,X
        BNE @bounce                     ; first frame at mid-screen: pick a course
        LDA enemy_y,X
        BPL @exit1
        LDA enemy_x,X                   ; toward the player's side
        CMP ship_x
        BCS @go_left
        LDA #$24                        ; right, slightly upward
        BNE @store
@go_left:
        LDA #$5C                        ; left, slightly upward
@store:
        STA enemy_angle,X
        INC enemy_state,X
@exit1:
        RTS
@bounce:
        JSR Enemy_BounceX
        LDY #$08                        ; speed 8
        JMP Enemy_SetVelocity
@pod:
        LDA #HP_INVULNERABLE
        STA enemy_hp,X
        LDA enemy_angle,X               ; circle around the ship
        CLC
        ADC #$04                        ; 4 steps of 1/128 turn a frame
        STA enemy_angle,X
        TXA
        SEC                             ; enemy_state = distance to the ship's slot
        SBC enemy_state,X
        TAY
        LDA enemy_x,Y
        STA centre_x
        LDA enemy_y,Y
        STA centre_y
        LDA enemy_angle,Y
        CLC
        ADC enemy_angle,X
        PHA
        LDY #$20                        ; radius 32
        JSR PodEscort_SetX
        PLA
        LDY #$20                        ; circle radius 32
        JSR PodEscort_SetY
@pod_fire:
        INC enemy_var,X
        LDA enemy_var,X
        AND #$0F                        ; a beam every 16 frames
        BNE @exit2
        JMP Enemy_FireBeam
@exit2:
        RTS

; x = centre + radius * cosine, kept on the screen.
PodEscort_SetX:                         ; $A65A
        JSR MulCosine
        LDA vec_x+1
        BMI @left_side
        CLC
        ADC centre_x
        BCS @clamp_right
        CMP #$F8                        ; no further than x 248
        BCC @in_range1
@clamp_right:
        LDA #$F8                        ; no further than x 248
@in_range1:
        STA enemy_x,X
        RTS
@left_side:
        CLC
        ADC centre_x
        BCC @clamp_left
        CMP #$08                        ; no further than x 8
        BCS @in_range2
@clamp_left:
        LDA #$08                        ; no further than x 8
@in_range2:
        STA enemy_x,X
        RTS

; y = centre + radius * sine, kept on the screen.
PodEscort_SetY:                         ; $A67F
        JSR MulSine
        LDA vec_x+1
        BMI @above
        CLC
        ADC centre_y
        BCS @clamp_bottom
        CMP #$D8                        ; no further than row 216
        BCC @in_range1
@clamp_bottom:
        LDA #$D8                        ; no further than row 216
@in_range1:
        STA enemy_y,X
        RTS
@above:
        CLC
        ADC centre_y
        BCS @in_range2
        LDA #$00
@in_range2:
        STA enemy_y,X
        RTS

; Type $29: releases growing swarmers.
; Frame 0 is the hatch; the swarmers use the same type with frames 1-7.
Hatch_Update:                           ; $A6A0
        LDY enemy_frame,X
        BNE @swarmer                    ; swarmer
        INC enemy_var,X
        LDA enemy_var,X
        AND #$07                        ; a new one every 8 frames
        BNE @exit
        JSR FindFreeEnemy
        BMI @exit
        LDA enemy_flags,X
        AND #<~(ENEMY_SCROLLS|OBJ_STILL|OBJ_COARSE)
        STA a:enemy_flags,Y
        LDA #ENEMY_HATCH
        STA enemy_type,Y
        LDA #$01
        STA enemy_frame,Y
        LSR A
        STA enemy_x_frac,Y
        STA enemy_y_frac,Y
        STA enemy_anim,Y
        STA enemy_hp,Y
        LDA #$04                        ; frames of straight flight
        STA enemy_var,Y
        LDA #$40                        ; leaves upward
        STA enemy_angle,Y
        LDA enemy_x,X
        STA enemy_x,Y
        LDA enemy_y,X
        STA enemy_y,Y
        LDA #$12                        ; 100 points
        STA enemy_score,Y
@exit:
        RTS
@swarmer:
        CPY #$07                        ; full grown?
        BEQ @weave
        LDA enemy_angle,X
        CLC
        ADC #$04                        ; spiral outward while growing; the frame number is the speed
        STA enemy_angle,X
        LDA #$77                        ; frames 0-7, 8 ticks each
        JSR Enemy_AnimLoop
        BNE @animating
        LDA #$01                        ; can be hit when grown
        STA enemy_hp,X
@animating:
        LDY enemy_frame,X
        LDA enemy_angle,X
        JMP Enemy_SetVelocity
@weave:
        LDA enemy_angle,X
        CLC
        ADC enemy_var,X
        STA enemy_angle,X
        CLC
        ADC #$20                        ; angles -32..31 become 0-63
        AND #$3F                        ; swing half a turn to each side
        BNE @fly
        LDA #$00
        SEC
        SBC enemy_var,X
        STA enemy_var,X
@fly:
        LDY enemy_frame,X
        LDA enemy_angle,X
        JMP Enemy_SetVelocity
