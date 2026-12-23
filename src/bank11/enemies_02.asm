; Enemies: MechSnakeHead to Battleship
; bank 11, $A000-$A4C7

        .addr Enemy_ShootAngle
        LDA #$70                        ; angle $70: down, an eighth turn to the left
        JMP Enemy_ShootAngle

; Type $15: head chases the player; the body follows.
; enemy_var counts up every 4 frames; when it wraps to 0 the chase is over.
MechSnakeHead_Update:                   ; $A007
        LDA enemy_frame,X
        CMP #FRAME_CHAIN_LINK
        BEQ @link
        LDA enemy_var,X
        BEQ @fly
        LDA game_frame
        AND #$03                        ; every 4 frames
        BNE @chase
        INC enemy_var,X
@chase:
        LDA #$03                        ; by 3 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
@fly:
        LDY #$04                        ; speed 4
        JSR Enemy_SetVelocity
        JMP Enemy_FrameFromAngle
@link:
        JMP Enemy_FollowPrevious

; Type $16: core with circling parts.
; The parts unwind to a larger radius while circling.
OrbitRing_Update:                       ; $A02C
        JSR Enemy_TurnToPlayerSlow
        LDA enemy_frame,X
        CMP #FRAME_CHAIN_LINK
        BEQ @core
        LDY enemy_anim,X
        LDA enemy_state,X
        CMP OrbitRing_Limits-1,Y        ; final radius by part number
        BEQ @orbit
        INC enemy_state,X
@orbit:
        TAY
        LDA enemy_angle,X
        JSR Enemy_OrbitPrevious
        JMP Enemy_FrameFromAngle
@core:
        LDA #$80                        ; keep the core at half a pixel per frame
        STA enemy_vy_frac,X
        RTS

OrbitRing_Limits:                       ; $A054
        .byte $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0F

; Type $17: long bouncing snake; mid-boss.
; enemy_state is the turn per frame, renewed every 16 frames.
Serpent_Update:                         ; $A05C
        LDA enemy_frame,X
        CMP #FRAME_CHAIN_LINK
        BEQ @link
        JSR Enemy_BounceX
        JSR Enemy_BounceY
        LDA game_frame
        AND #$0F                        ; every 16 frames
        BNE @not_this_frame
        LDA enemy_angle,X
        PHA
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        PLA
        SEC
        SBC enemy_angle,X
        LDY game_frame
        BEQ @store_turn                 ; every 256 frames it turns away from the player instead
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@store_turn:
        STA enemy_state,X
        JMP @fly
@not_this_frame:
        LDA enemy_angle,X
        CLC
        ADC enemy_state,X
        STA enemy_angle,X
@fly:
        LDY #$04                        ; speed 4
        JSR Enemy_SetVelocity
        JMP Enemy_FrameFromAngle
@link:
        JMP Enemy_FollowPrevious

; Type $18: sweeps sideways firing beam pairs.
; enemy_state: 0 fly down, 1 sweep, 2 leave. enemy_angle counts the sweeps.
BeamStraferShip_Update:                 ; $A0A1
        LDA #$55                        ; frames 0-5, 6 ticks each
        JSR Enemy_AnimLoop
        LDY enemy_state,X
        BEQ @fly_in
        DEY
        BNE @exit
        LDA enemy_x,X                   ; back in the starting column?
        SEC
        SBC enemy_x_frac,X
        BNE @sweeping                   ; not yet
        DEC enemy_angle,X
        BNE @sweeping
        STA enemy_vx,X
        LDA #$01
        STA enemy_vy,X
        INC enemy_state,X
        RTS
@sweeping:
        LDA enemy_frame,X               ; one pair per turn of the animation
        ORA enemy_anim,X
        BNE @move
        LDA #$10                        ; 16 pixels either side
        JSR Enemy_FireBeamPair
@move:
        JMP Enemy_ReverseVx
@fly_in:
        LDA enemy_y,X                   ; enemy_var: row where it stops
        SEC
        SBC enemy_var,X
        BNE @exit
        STA enemy_vy,X
        LDA #$01
        STA enemy_vx,X
        LDA enemy_x,X                   ; remember the starting column
        STA enemy_x_frac,X
        INC enemy_state,X
@exit:
        RTS

; Type $19: stops, charges, fires a wide beam.
LaserCannonShip_Update:                 ; $A0F3
        LDY enemy_state,X
        LDA LaserCannonShip_States,Y
        STA ptr
        LDA LaserCannonShip_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
LaserCannonShip_States:                 ; $A103
        .lobytes LaserCannonShip_PickSide, LaserCannonShip_FlyIn, LaserCannonShip_Open
        .lobytes LaserCannonShip_Fire
        .lobytes LaserCannonShip_CloseAndLeave, LaserCannonShip_Return

LaserCannonShip_StatesHi:               ; $A109
        .hibytes LaserCannonShip_PickSide, LaserCannonShip_FlyIn, LaserCannonShip_Open
        .hibytes LaserCannonShip_Fire
        .hibytes LaserCannonShip_CloseAndLeave, LaserCannonShip_Return

LaserCannonShip_PickSide:               ; $A10F
        LDA enemy_x,X
        BMI @from_right
        LDA #$07                        ; 7 pixels per frame toward the other side
        BNE @store
@from_right:
        LDA #$F9                        ; left at speed 7
@store:
        STA enemy_vx,X
        INC enemy_state,X
        RTS

LaserCannonShip_FlyIn:                  ; $A121
        DEC enemy_angle,X
        BNE @exit
        LDA #$00
        STA enemy_vy,X
        STA enemy_vx,X
        INC enemy_state,X
@exit:
        RTS

LaserCannonShip_Open:                   ; $A132
        LDA #$42                        ; frames 0-4, 3 ticks each
        JSR Enemy_AnimLoop
        BNE LaserCannonShip_Return

LaserCannonShip_NextState:              ; $A139
        INC enemy_state,X

LaserCannonShip_Return:                 ; $A13C
        RTS

LaserCannonShip_Fire:                   ; $A13D
        INC enemy_var,X
        BMI LaserCannonShip_NextState ; for 128 frames
        LDA enemy_var,X
        AND #$03                        ; a segment every 4 frames makes a solid beam
        BNE LaserCannonShip_Return
        JMP Enemy_FireLaserBeamWide

LaserCannonShip_CloseAndLeave:          ; $A14C
        LDA #$02                        ; back to frame 0, 3 ticks each
        JSR Enemy_AnimBack
        BNE @animating
        LDA #$FA                        ; up at speed 6
        STA enemy_vy,X
        INC enemy_state,X
@animating:
        RTS

; Type $1A: slows to a stop, fires at the turning point.
BeamDropGunnerShip_Update:              ; $A15C
        LDA #$20                        ; slows down, stops, leaves upward
        JSR Enemy_AccelUp
        LDA enemy_vy_frac,X
        ORA enemy_vy,X
        BNE @pick_frame                 ; exactly at the turning point?
        JSR Enemy_FireTwistBeam
@pick_frame:
        LDA enemy_vy,X                  ; frame from the speed: opens as it slows down
        CLC
        ADC #$08                        ; -8.. becomes 0..
        TAY
        LDA BeamDropGunnerShip_FramesBySpeed,Y
        STA enemy_frame,X
        RTS

BeamDropGunnerShip_FramesBySpeed:       ; $A17A
; no reader found: $A17A-$A17C
; Speeds -8 to -6: the ship never gets that fast.
        .byte $06, $06, $06
        .byte $06, $06, $06, $05, $04, $03, $02, $01, $00, $00

; no reader found: $A187-$A187
; Speed +6: it starts with 5.
        .byte $00

; Type $1B: hub with seven rotating arms.
; Enemy X is the hub and places its seven arms itself. Arms that lost the hub fly on alone.
LaserOrbJuggler_Update:                 ; $A188
        LDY enemy_frame,X
        CPY #FRAME_CHAIN_LINK
        BEQ @hub
        LDA enemy_flags,X
        AND #OBJ_STILL
        BEQ @alone
        LDA #HP_INVULNERABLE
        STA enemy_hp,X
        JMP Enemy_FrameFromAngle
@alone:
        LDY #$06                        ; speed 6
        JMP Enemy_SetVelocity
@hub:
        LDA enemy_y,X
        CMP #$C8                        ; off the bottom
        BCS @release
        INC enemy_angle,X               ; spin 2 steps per frame
        INC enemy_angle,X
        LDA enemy_angle,X
        LSR A                           ; radius swings between 16 and 48
        AND #$3F                        ; 64 steps per swing
        SEC
        SBC #32                         ; -32..31
        BPL @positive
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive:
        CLC
        ADC #$10                        ; at least 16 pixels
        STA arm_radius
        LDA enemy_angle,X
        STA arm_angle
        LDA enemy_x,X
        STA hub_x
        LDA enemy_y,X
        STA hub_y
        TXA
        PHA
        LDA #$07                        ; seven arms, 1/8 turn apart
        STA arms_left
@loop:
        INX                             ; next slot is the next arm
        LDY arm_radius
        LDA arm_angle
        JSR PolarToVector
        LDA hub_x
        CLC
        ADC vec_x+1
        STA enemy_x,X
        LDA hub_y
        CLC
        ADC vec_y+1
        STA enemy_y,X
        JSR Enemy_HideOffscreen         ; marks arms outside the screen
        LDA arm_angle
        STA enemy_angle,X
        CLC
        ADC #$10                        ; 1/8 turn to the next one
        STA arm_angle
        DEC arms_left
        BNE @loop
        PLA
        TAX
        RTS
@release:
        JMP Kill_ReleaseGroup7

; Type $1C: chain that points at the player and stretches.
; Slot 0 of the group is the base. enemy_var is the length of a link, passed down the chain.
ClawArm_Update:                         ; $A208
        LDA enemy_frame,X
        CMP #FRAME_CHAIN_LINK
        BEQ @base
        LDA #HP_INVULNERABLE
        STA enemy_hp,X
        LDA enemy_flags,X
        ASL A                           ; bit 6: detached
        BMI ClawArm_Return
        LDA enemy_var-1,X
        STA enemy_var,X
        TAY
        LDA enemy_angle-1,X
        STA enemy_angle,X
        JSR Enemy_OrbitPrevious
        LDA enemy_frame,X
        JMP Enemy_FrameFromAngle
@base:
        LDA enemy_y,X
        CMP #$C8                        ; row 200
        BCS @detach
        LDY enemy_anim,X
        LDA ClawArm_States,Y
        STA ptr
        LDA ClawArm_StatesHi,Y
        STA ptr+1
        JMP (ptr)
@detach:
        JMP Kill_DetachGroup7

; State handlers, low bytes then high bytes.
ClawArm_States:                         ; $A249
        .lobytes ClawArm_Aim, ClawArm_Stretch

ClawArm_StatesHi:                       ; $A24B
        .hibytes ClawArm_Aim, ClawArm_Stretch

ClawArm_Aim:                            ; $A24D
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        BCC ClawArm_Return
        INC enemy_anim,X

ClawArm_Return:                         ; $A257
        RTS

; One stretch takes 32 frames, then it aims again.
ClawArm_Stretch:                        ; $A258
        INC enemy_state,X
        LDA enemy_state,X
        AND #$1F                        ; 32 steps per swing
        TAY
        BNE @set_length
        STA enemy_anim,X
@set_length:
        LDA ClawArm_Lengths,Y
        STA enemy_var,X
        RTS

ClawArm_Lengths:                        ; $A26D
        .byte $04, $05, $06, $07, $08, $09, $0A, $0B, $0C, $0D, $0E, $0F, $10, $10, $10, $10
        .byte $10, $10, $10, $10, $0F, $0E, $0D, $0C, $0B, $0A, $09, $08, $07, $06, $05, $04

; Type $1D: rigid chain that turns to the player.
MechArm_Update:                         ; $A28D
        LDY enemy_frame,X
        CPY #FRAME_MECH_ARM_BASE
        BEQ @base
        CPY #FRAME_MECH_ARM_ELBOW
        BEQ @elbow
        LDA enemy_angle-1,X
        STA enemy_angle,X
        LDY #$0E                        ; length of a link
        JSR Enemy_OrbitPrevious
        LDA enemy_frame,X
        AND #$10                        ; the last part is the hand
        BNE @hand
        JMP Enemy_FrameFromHalfAngle
@hand:
        JMP Enemy_FrameFromAngle10
@elbow:
        LDA enemy_angle-1,X
        LDY #$0E                        ; 14 pixels from the part before
        JSR Enemy_OrbitPrevious
@turn:
        JMP Enemy_TurnToPlayerSlow

; no reader found: $A2BB-$A2BE
; Turn delays of the base and the three elbows, now in the script command that creates the arm.
        .byte $09, $05, $03, $01
@base:
        LDA enemy_y,X
        CMP #$D0
        BCS @off_bottom
        JMP @turn
@off_bottom:
        JMP Kill_Explode

; Type $1E: grows into view, fires beams, sinks away.
; enemy_state: 0 grow, 1 fire, 2 shrink, 3 leave.
Lancer_Update:                          ; $A2CC
        LDY enemy_state,X
        BEQ @grow
        DEY
        BEQ @fire
        DEY
        BNE @exit
        LDA #$67                        ; shrink, then drop away
        JSR Enemy_AnimBack
        BNE @animating
        LDA #$08                        ; down at speed 8
        STA enemy_vy,X
        INC enemy_state,X
@animating:
        RTS
@fire:
        INC enemy_var,X
        LDA enemy_var,X
        AND #$1F
        BNE @wait                       ; a beam every 32 frames
        JSR Enemy_FireBeam
@wait:
        INC enemy_angle,X               ; for 256 frames
        BEQ @next_state
        RTS
@grow:
        LDA #$A3                        ; frames 0-10, 4 ticks each
        JSR Enemy_AnimLoop
        BNE @exit
        LDA #$0A                        ; can be hit at full size
        STA enemy_hp,X
        LDA enemy_x,X                   ; its column decides when it fires first
        LSR A
        LSR A
        LSR A
        STA enemy_var,X
@next_state:
        INC enemy_state,X
@exit:
        RTS

; Type $1F: accelerates toward the player's column.
Slalom_Update:                          ; $A313
        LDA #$33                        ; frames 0-3, 4 ticks each
        JSR Enemy_AnimLoop
        LDA #$40                        ; 1/4 pixel per frame
        LDY enemy_x,X
        CPY ship_x
        BCS @go_left
        JMP Enemy_AccelRight
@go_left:
        JMP Enemy_AccelLeft

; Type $20: homes in, then hovers and strafes.
; enemy_anim: 0 coming in, 1 hovering.
Harrier_Update:                         ; $A328
        JSR Enemy_FrameFromAngle
        INC enemy_state,X
        LDA enemy_state,X
        AND #$03                        ; turn every 4th frame
        BNE @aimed
        LDA #$04                        ; by 4 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
@aimed:
        LDA enemy_state,X
        AND #$3F                        ; a shot every 64 frames
        BNE @move
        JSR Enemy_ShootForward
@move:
        LDA enemy_anim,X
        BNE @hover
        LDA enemy_y,X
        CMP #$40                        ; brake below row 64
        BCC @exit
        LDA #$30                        ; 3/16 pixel per frame faster each frame
        JSR Enemy_AccelUp
        LDA enemy_vy,X                  ; stopped: hover from now on
        BNE @exit
        INC enemy_anim,X
        LDA enemy_x,X                   ; drift toward the player
        CMP ship_x
        BCS @drift_left
        INC enemy_var,X
        RTS
@drift_left:
        DEC enemy_var,X
@exit:
        RTS
@hover:
        JSR Harrier_FollowHeight
        LDA #$04                        ; acceleration in 1/256 pixel
        LDY enemy_var,X
        BMI @accel_left
        JMP Enemy_AccelRight
@accel_left:
        JMP Enemy_AccelLeft

Harrier_FollowHeight:                   ; $A37D
        LDA #$04                        ; acceleration in 1/256 pixel
        LDY enemy_y,X
        CPY ship_y
        BCS @go_up
        JMP Enemy_AccelDown
@go_up:
        JMP Enemy_AccelUp

; Type $21: fires an aimed shot when destroyed.
RevengeSpinner_Update:                  ; $A38D
        LDA #$71                        ; frames 0-7, 2 ticks each
        JMP Enemy_AnimLoop

; Type $22: fires aimed shots at short intervals.
AimedShooter_Update:                    ; $A392
        INC enemy_var,X
        LDA enemy_var,X
        SEC                             ; every 15 frames
        SBC #$0F                        ; 15 frames
        BNE @animate
        STA enemy_var,X
        JSR Enemy_ShootAimed
@animate:
        LDA #$D1                        ; frames 0-13, 2 ticks each
        JMP Enemy_AnimLoop

; Type $23: lines up with the player, stops, fires.
; enemy_state: 0 line up, 1 open and fire, 2 leave.
PulseBeamSweeper_Update:                ; $A3A8
        LDY enemy_state,X
        BEQ @line_up
        DEY
        BNE @exit1
        LDA #$63                        ; frames 0-6, 4 ticks each
        JSR Enemy_AnimLoop
        BEQ @leave
        LDA enemy_anim,X                ; one beam per animation step
        BNE @exit1
        JMP Enemy_FirePulseBeamRed
@leave:
        LDA #$FC                        ; up at speed 4
        STA enemy_vy,X
        INC enemy_state,X
@exit1:
        RTS
@line_up:
        LDA enemy_y,X
        CMP #$28                        ; from row 40 on; at row 96 it stops wherever it is
        BCC @exit2
        CMP #$60                        ; row 96
        BCS @stop
        LDA enemy_x,X                   ; same 8-pixel column as the player?
        AND #$F8                        ; 8-pixel column
        STA own_column
        LDA ship_x
        AND #$F8                        ; 8-pixel column
        CMP own_column
        BEQ @stop
        BCC @go_left
        LDA #$04                        ; right at speed 4
        BNE @store
@go_left:
        LDA #$FC                        ; left at speed 4
@store:
        STA enemy_vx,X
        RTS
@stop:
        LDA #$00
        STA enemy_vx,X
        STA enemy_vy,X
        INC enemy_state,X
@exit2:
        RTS

; Type $24: ground turret; turns steadily and fires.
Turret2_Update:                         ; $A3FB
        LDA #$01
        JSR Enemy_TurnAndShoot
        JMP Enemy_FrameFromAngle

; Type $25: falls fast; large explosion.
DropRocket_Update:                      ; $A403
        LDA #$10                        ; frames 0-1, 1 tick each
        JMP Enemy_AnimLoop

; Type $26: large; darts, bullet spreads.
Battleship_Update:                      ; $A408
        LDA #$53                        ; frames 0-5, 4 ticks each
        JSR Enemy_AnimLoop
        LDA enemy_vx,X                  ; still flying in
        BEQ @fly_in
        JSR Enemy_ReverseVx
        LDA enemy_x,X
        STA gun_x                       ; muzzle below the hull
        LDA enemy_y,X
        CLC
        ADC #$18                        ; 24 lines down
        STA gun_y
        DEC enemy_var,X
        LDA enemy_var,X
        AND #$3F                        ; a spread every 64 frames
        BNE @darts
        PHA
        JSR Battleship_FireSpread
        PLA
@darts:
        CMP #$17                        ; just before it six pairs of darts, 4 frames apart
        BCS @exit
        AND #$03
        BNE @exit
        JMP @fire_pair
@fly_in:
        LDA enemy_y,X
        SEC
        SBC #$30                        ; stops at row 48
        BNE @exit
        STA enemy_vy,X
        LDA enemy_x,X
        STA enemy_angle,X
        BPL @go_right                   ; start toward the middle
        DEC enemy_vx,X
        RTS
@go_right:
        INC enemy_vx,X
@exit:
        RTS
@fire_pair:
        LDA #$02                        ; two shots or none
        JSR FindFreeBullets
        BMI @no_slot
        TXA
        PHA
        LDX #$01
@loop:
        LDY slot_list+1,X
        LDA #OBJ_ACTIVE|BULLET_PIERCES|OBJ_COARSE|OBJ_CHR3|OBJ_PAL3
        STA bullet_flags,Y
        LDA #BULLET_DART
        STA bullet_type,Y
        LDA #$00
        STA bullet_frame,Y
        STA bullet_vx,Y
        LDA #$06                        ; down at speed 6
        STA bullet_vy,Y
        LDA gun_x
        CLC
        ADC Battleship_DartOffsetX,X
        STA bullet_x,Y
        LDA gun_y
        STA bullet_y,Y
        DEX
        BPL @loop
        PLA
        TAX
@no_slot:
        RTS

Battleship_DartOffsetX:                 ; $A48F
        .byte $F4, $0C

; Four shots, two from each side, angled outward.
Battleship_FireSpread:                  ; $A491
        LDA #$04                        ; four shots or none
        JSR FindFreeBullets
        BMI @no_slot
        TXA
        PHA
        LDX #$03                        ; 4 times
@loop:
        LDY #$04                        ; speed 4
        LDA Battleship_SpreadAngles,X
        JSR PolarToVector
        LDY slot_list+1,X
        JSR Bullet_InitPlain
        LDA gun_x
        CLC
        ADC Battleship_SpreadOffsetX,X
        STA bullet_x,Y
        LDA gun_y
        STA bullet_y,Y
        JSR Bullet_StoreVelocityY
        DEX
        BPL @loop
        PLA
        TAX
@no_slot:
        RTS

Battleship_SpreadOffsetX:               ; $A4C0
        .byte $FE, $FE, $02, $02

Battleship_SpreadAngles:                ; $A4C4
        .byte $78, $7C, $04, $08
