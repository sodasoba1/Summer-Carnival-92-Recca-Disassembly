; Enemies used as projectiles
; bank 10, $9639-$97BF

; New enemy of type $41 at enemy X with angle A and speed Y.
;   In: X = parent, A = angle, Y = speed
;   Changes: A, Y
Enemy_FireHomingMissile:                ; $9639
        STA new_angle
        STY new_speed
        JSR FindFreeEnemy
        BMI @no_slot
        LDA enemy_flags,X               ; palette and tiles of the parent
        AND #<~(ENEMY_SCROLLS|OBJ_STILL|OBJ_COARSE)
        STA a:enemy_flags,Y
        LDA #ENEMY_HOMING_MISSILE
        STA enemy_type,Y
        LDA #$01                        ; one hit destroys it
        STA enemy_hp,Y
        LSR A
        STA enemy_frame,Y
        LDA enemy_x,X
        STA enemy_x,Y
        LDA enemy_y,X
        STA enemy_y,Y
        LDA new_angle
        STA enemy_angle,Y
        LDA new_speed                   ; enemy_var keeps the speed
        STA enemy_var,Y
        LDA #$31                        ; 30 points
        STA enemy_score,Y
@no_slot:
        RTS

; Type $41: turns to the player at constant speed.
HomingMissile_Update:                   ; $9673
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        JSR Enemy_FrameFromAngle
        LDY enemy_var,X
        JMP Enemy_SetVelocity

; Type $43: turns to the player once, then accelerates.
SpreadHomingShips_Update:               ; $9681
        LDA enemy_anim,X
        BNE @accelerate                 ; lined up already?
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        BCC @still_turning
        INC enemy_anim,X
@still_turning:
        JSR Enemy_FrameFromAngle
        JMP @fly
@accelerate:
        LDA enemy_var,X
        CMP #$0C                        ; top speed 12
        BEQ @fly
        INC enemy_var,X
@fly:
        LDY enemy_var,X
        JMP Enemy_SetVelocity

; Type $46: gains speed with every bounce.
; Carry clear from the bounce routines means a wall was hit.
HeavyBouncingOrb_Update:                ; $96A6
        JSR Enemy_BounceX
        BCC @bounced
        JSR Enemy_BounceY
        BCS @exit
@bounced:
        INC enemy_var,X
        LDY enemy_var,X
        CPY #$10                        ; too fast: gone
        BEQ @vanish
        JMP Enemy_SetVelocity
@vanish:
        LSR enemy_flags,X               ; clears the active bit
@exit:
        RTS

; Type $47: thrown by Boss4Form1ClusterBomber; blast picture where it lands.
ThrownFlash_Update:                     ; $96C0
        LDY enemy_anim,X
        BNE @blast                      ; already exploding
        INC enemy_angle,X
        LDA enemy_angle,X
        LSR A                           ; next frame every 8 frames
        LSR A
        LSR A
        STA enemy_frame,X
        CMP #$07                        ; last frame
        BEQ @explode
        LDA #$38                        ; the bomb is drawn as background, like a boss
        JMP Boss_ScrollBgToEnemy
@explode:
        JMP Kill_StartSequence
@blast:
        LDA #JOB_ENEMY_BLAST            ; copy the blast picture to the screen in the IRQ
        STA split_job
        INC enemy_var,X
        BPL @exit                       ; for 128 frames
        LSR a:enemy_flags,X
@exit:
        RTS

; Type $4A: falls back in an arc.
Caltrop_Update:                         ; $96EA
        LDA #$11                        ; frames 0-1, 2 ticks each
        JSR Enemy_AnimLoop
        LDA #$40                        ; gravity: 1/4 pixel per frame
        JMP Enemy_AccelDown

; Type $4B: flies out, then drops straight down.
DelayedRocket_Update:                   ; $96F4
        DEC enemy_var,X                 ; frames until it drops
        BNE @spin
        LDA #$06                        ; down at speed 6
        STA enemy_vy,X
        LDA #$00
        STA enemy_vx,X
@spin:
        LDA #$10                        ; frames 0-1, 1 tick each
        JMP Enemy_AnimLoop

; Type $4C: pulls the player in.
GravityWell_Update:                     ; $9708
        LDY enemy_state,X
        BEQ @falling                    ; still falling
        JSR Ship_PullX                  ; two pixels per frame each way
        JSR Ship_PullX
        JSR Ship_PullY
        JSR Ship_PullY
        LDA #$33                        ; frames 0-3, 4 ticks each
        JSR Enemy_AnimLoop
        DEC enemy_var,X                 ; frames it stays open
        BNE @exit1
        LSR enemy_flags,X
@exit1:
        RTS
@falling:
        DEC enemy_var,X
        BNE @exit2
        LDA #$00
        STA enemy_vy,X
        INC enemy_state,X
@exit2:
        RTS

; Move the player one pixel toward enemy X, horizontally.
Ship_PullX:                             ; $9734
        LDA ship_x
        CMP enemy_x,X
        BCS @go_left
        CMP #SHIP_MAX_X
        BEQ @exit
        INC ship_x
        RTS
@go_left:
        CMP #SHIP_MIN_X
        BEQ @exit
        DEC ship_x
@exit:
        RTS

; Move the player one pixel toward enemy X, vertically.
Ship_PullY:                             ; $974C
        LDA ship_y
        CMP enemy_y,X
        BCS @go_up
        CMP #SHIP_MAX_Y
        BEQ @exit
        INC ship_y
        RTS
@go_up:
        CMP #SHIP_MIN_Y
        BEQ @exit
        DEC ship_y
@exit:
        RTS

; Type $4D: pushes the player away.
RepulsorWell_Update:                    ; $9764
        LDY enemy_state,X
        BEQ @falling                    ; still falling
        JSR Ship_PushX
        JSR Ship_PushX
        JSR Ship_PushY
        JSR Ship_PushY
        LDA #$33                        ; frames 0-3, 4 ticks each
        JSR Enemy_AnimLoop
        DEC enemy_var,X
        BNE @exit1
        LSR enemy_flags,X
@exit1:
        RTS
@falling:
        DEC enemy_var,X
        BNE @exit2
        LDA #$00
        STA enemy_vy,X
        INC enemy_state,X
@exit2:
        RTS

; Move the player one pixel away from enemy X, horizontally.
Ship_PushX:                             ; $9790
        LDA ship_x
        CMP enemy_x,X
        BCC @go_left
        CMP #SHIP_MAX_X
        BEQ @exit
        INC ship_x
        RTS
@go_left:
        CMP #SHIP_MIN_X
        BEQ @exit
        DEC ship_x
@exit:
        RTS

; Move the player one pixel away from enemy X, vertically.
Ship_PushY:                             ; $97A8
        LDA ship_y
        CMP enemy_y,X
        BCC @go_up
        CMP #SHIP_MAX_Y
        BEQ @exit
        INC ship_y
        RTS
@go_up:
        CMP #SHIP_MIN_Y
        BEQ @exit
        DEC ship_y
@exit:
        RTS
