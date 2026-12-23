; Enemies: LaserTurret to BounceDiver
; bank 11, $A85B-$AD58

; Type $2B: turns to the player, fires bent lasers.
LaserTurret_Update:                     ; $A85B
        INC enemy_var,X
        LDA enemy_var,X
        AND #$1F                        ; fire every 32 frames
        BEQ @fire
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        JMP Enemy_FrameFromAngle
@fire:
        LDA enemy_angle,X
        JMP Enemy_FireWhipArms

; Type $2C: stops, fires a double spiral of rockets, flies on.
SpinGunner_Update:                      ; $A873
        LDA #$20                        ; 1/8 pixel per frame
        LDY enemy_anim,X
        BEQ @brake
        DEY
        BEQ @spin
        JMP Enemy_AccelDown
@brake:
        JSR Enemy_AccelUp
        DEC enemy_var,X
        BNE @exit1
        INC enemy_anim,X
@exit1:
        RTS
@spin:
        INC enemy_var,X
        LDA enemy_var,X
        AND #$03                        ; a pair of rockets every 4 frames
        BNE @exit2
        LDA enemy_angle,X
        CLC
        ADC #$04                        ; 4 steps of 1/128 turn a frame
        STA enemy_angle,X
        BNE @fire                       ; one full turn: leave
        INC enemy_anim,X
@fire:
        JSR Enemy_FrameFromAngle
        JSR SpinGunner_FirePair
@exit2:
        RTS

SpinGunner_FirePair:                    ; $A8AB
        LDA enemy_angle,X
        JSR SpinGunner_FireRocket
        LDA enemy_angle,X
        EOR #$40                        ; the second one the other way

SpinGunner_FireRocket:                  ; $A8B6
        STA launch_angle
        LDY #$08                        ; speed 8
        JSR PolarToVector
        JSR FindFreeEnemy
        BMI @no_slot
        LDA a:enemy_flags,X
        AND #<~(ENEMY_SCROLLS|OBJ_STILL|OBJ_COARSE)
        STA a:enemy_flags,Y
        LDA #ENEMY_SPIRAL_ROCKET
        STA enemy_type,Y
        LDA launch_angle
        CLC                             ; nearest of 16 frames
        ADC #$04                        ; half a frame
        AND #$7F                        ; one turn = 128
        LSR A
        LSR A
        LSR A
        STA enemy_frame,Y
        LDA enemy_x,X
        STA enemy_x,Y
        LDA enemy_y,X
        STA enemy_y,Y
        JSR Enemy_StoreVelocityY
        LDA #$31                        ; 30 points
        STA enemy_score,Y
        LDA #$01
        STA enemy_hp,Y
@no_slot:
        RTS

; Type $2D: flies in sideways, then drops. Also type $2E, DiveBomberMirror.
DiveBomber_Update:                      ; $A8F6
        DEC enemy_var,X                 ; frames until the drop
        BNE @animate
        LDA #$00
        STA enemy_vx,X
        LDA #$04                        ; down at speed 4
        STA enemy_vy,X
@animate:
        LDA #$52                        ; frames 0-5, 3 ticks each
        JMP Enemy_AnimLoop

; Type $2F: opens and fires caltrops upward and lightning downward in turn.
CaltropCarrier_Update:                  ; $A90A
        LDY enemy_state,X
        LDA CaltropCarrier_States,Y
        STA ptr
        LDA CaltropCarrier_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
CaltropCarrier_States:                  ; $A91A
        .lobytes CaltropCarrier_FlyIn, CaltropCarrier_Open, CaltropCarrier_LaunchCaltrops
        .lobytes CaltropCarrier_FireBeam
        .lobytes CaltropCarrier_LaunchCaltrops, CaltropCarrier_FireBeam, CaltropCarrier_LaunchCaltrops
        .lobytes HeavyRocketer_Close
        .lobytes CaltropCarrier_Leave

CaltropCarrier_StatesHi:                ; $A923
        .hibytes CaltropCarrier_FlyIn, CaltropCarrier_Open, CaltropCarrier_LaunchCaltrops
        .hibytes CaltropCarrier_FireBeam
        .hibytes CaltropCarrier_LaunchCaltrops, CaltropCarrier_FireBeam, CaltropCarrier_LaunchCaltrops
        .hibytes HeavyRocketer_Close
        .hibytes CaltropCarrier_Leave

CaltropCarrier_FlyIn:                   ; $A92C
        LDA #$40                        ; 1/4 pixel per frame faster each frame
        JSR Enemy_AccelUp
        LDA enemy_vy,X                  ; slow down to a stop
        ORA enemy_vy_frac,X
        BEQ CaltropCarrier_NextState
        RTS

CaltropCarrier_Open:                    ; $A93A
        LDA #$33                        ; frames 0-3, 4 ticks each
        JSR Enemy_AnimLoop
        BEQ CaltropCarrier_NextState
        RTS

CaltropCarrier_LaunchCaltrops:          ; $A942
        DEC enemy_var,X
        BEQ CaltropCarrier_NextState
        TXA
        PHA
        LDA enemy_var,X
        AND #$03                        ; one every 4 frames
        BNE @wait
        JSR FindFreeEnemy
        BMI @wait
        LDA enemy_flags,X
        AND #OBJ_ACTIVE|OBJ_CHR3|OBJ_PAL2
        ORA #OBJ_ACTIVE|OBJ_PAL2
        STA a:enemy_flags,Y
        LDA #ENEMY_CALTROP
        STA enemy_type,Y
        LDA #$01
        STA enemy_hp,Y
        LSR A
        STA enemy_frame,Y
        STA enemy_vx_frac,Y
        STA enemy_vy_frac,Y
        LDA enemy_x,X
        STA enemy_x,Y
        LDA enemy_y,X
        SEC                             ; from the top of the hull
        SBC #$10                        ; 16 lines up
        STA enemy_y,Y
        LDA enemy_angle,X
        INC enemy_angle,X
        AND #$07                        ; eight launch speeds
        TAX
        LDA CaltropCarrier_LaunchVx,X
        STA enemy_vx,Y
        LDA #$FC                        ; 4 pixels up; gravity brings them back
        STA enemy_vy,Y
        LDA #$31                        ; 30 points
        STA enemy_score,Y
@wait:
        PLA
        TAX
        RTS

CaltropCarrier_NextState:               ; $A99D
        LDA #$40                        ; 64 frames per attack
        STA enemy_var,X
        INC enemy_state,X

CaltropCarrier_Return:                  ; $A9A5
        RTS

CaltropCarrier_FireBeam:                ; $A9A6
        DEC enemy_var,X
        BEQ CaltropCarrier_NextState
        LDA enemy_var,X
        AND #$03                        ; every 4 frames
        BNE CaltropCarrier_Return
        JMP Enemy_FirePulseBeamBlue

CaltropCarrier_LaunchVx:                ; $A9B5
        .byte $00, $01, $02, $01, $00, $FF, $FE, $FF

CaltropCarrier_Leave:                   ; $A9BD
        LDA #$40                        ; 1/4 pixel per frame faster each frame
        JMP Enemy_AccelDown

; Type $31: opens its wings, fires pairs of homing missiles.
MissileBombSeeker_Update:               ; $A9C2
        LDY enemy_state,X
        LDA MissileBombSeeker_States,Y
        STA ptr
        LDA MissileBombSeeker_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
MissileBombSeeker_States:               ; $A9D2
        .lobytes HeavyRocketer_FlyIn, MissileBombSeeker_Open, MissileBombSeeker_Fire
        .lobytes HeavyRocketer_Close
        .lobytes HeavyRocketer_BackOff

MissileBombSeeker_StatesHi:             ; $A9D7
        .hibytes HeavyRocketer_FlyIn, MissileBombSeeker_Open, MissileBombSeeker_Fire
        .hibytes HeavyRocketer_Close
        .hibytes HeavyRocketer_BackOff

MissileBombSeeker_Open:                 ; $A9DC
        LDA #$74                        ; frames 0-7, 5 ticks each
        JSR Enemy_AnimLoop
        BEQ MissileBombSeeker_NextState
        RTS

MissileBombSeeker_Fire:                 ; $A9E4
        INC enemy_var,X
        BEQ MissileBombSeeker_NextState ; 256 frames
        LDA enemy_var,X
        AND #$0F                        ; a pair every 16 frames
        BNE MissileBombSeeker_Return
        LDA #$30                        ; to both sides of straight up, speed 3
        LDY #$03                        ; speed 3
        JSR Enemy_FireHomingMissile
        LDA #$50                        ; angle: up, an eighth turn to the left
        LDY #$03                        ; speed 3
        JMP Enemy_FireHomingMissile

MissileBombSeeker_NextState:            ; $A9FE
        INC enemy_state,X

MissileBombSeeker_Return:               ; $AA01
        RTS

; Type $32: one dash at the player.
Dasher_Update:                          ; $AA02
        LDA enemy_var,X                 ; already on its way
        BNE @animate
        LDA #$01
        JSR AimAtPlayer
        BEQ @animate
        JSR Enemy_StoreVelocity
        INC enemy_var,X
@animate:
        LDA #$33                        ; frames 0-3, 4 ticks each
        JMP Enemy_AnimLoop

; Type $33: repeated dashes at the player.
HomingOrbs_Update:                      ; $AA19
        INC enemy_var,X
        LDA enemy_var,X
        AND #$07
        BNE @animate                    ; every 8 frames halve the speed, sign kept
        LDA enemy_vx,X
        CMP #$80                        ; carry = sign, so the shift keeps it
        ROR enemy_vx,X
        ROR enemy_vx_frac,X
        LDA enemy_vy,X
        CMP #$80                        ; carry = sign, so the shift keeps it
        ROR enemy_vy,X
        ROR enemy_vy_frac,X
        DEC enemy_angle,X               ; after 8 of those dash again
        BNE @animate
        LDA #$01
        JSR AimAtPlayer
        BEQ @animate
        JSR Enemy_StoreVelocity
        LDA #$08                        ; eight slowdowns until the next dash
        STA enemy_angle,X
@animate:
        LDA #$33                        ; frames 0-3, 4 ticks each
        JMP Enemy_AnimLoop

; Type $34: bounces inside a box, then leaves.
BoxBouncer_Update:                      ; $AA52
        LDA #$31                        ; frames 0-3, 2 ticks each
        JSR Enemy_AnimLoop
        LDY enemy_state,X
        LDA BoxBouncer_States,Y
        STA ptr
        LDA BoxBouncer_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
BoxBouncer_States:                      ; $AA67
        .lobytes BoxBouncer_PickSide, BoxBouncer_FlyIn, BoxBouncer_Bounce

BoxBouncer_StatesHi:                    ; $AA6A
        .hibytes BoxBouncer_PickSide, BoxBouncer_FlyIn, BoxBouncer_Bounce

BoxBouncer_PickSide:                    ; $AA6D
        LDA enemy_x,X
        BMI @from_right
        LDA #$04                        ; right at speed 4
        BNE @store
@from_right:
        LDA #$FC                        ; left at speed 4
@store:
        STA enemy_vx,X

BoxBouncer_NextState:                   ; $AA7B
        INC enemy_state,X
        RTS

BoxBouncer_FlyIn:                       ; $AA7F
        LDA enemy_y,X
        CMP #$30                        ; row 48
        BCS BoxBouncer_NextState
        RTS

BoxBouncer_Bounce:                      ; $AA87
        LDA enemy_var,X
        CMP #$08                        ; after 8 bounces it flies out
        BCS @exit
        LDA enemy_x,X
        CMP #$28                        ; box: x 40-216, y 48-176
        BEQ @bounce_x
        CMP #$D8                        ; right side of the box
        BNE @check_y
@bounce_x:
        LDA #$00
        SEC
        SBC enemy_vx,X
        STA enemy_vx,X
        INC enemy_var,X
@check_y:
        LDA enemy_y,X
        CMP #$30                        ; top
        BEQ @bounce_y
        CMP #$B0                        ; bottom
        BNE @exit
@bounce_y:
        LDA #$00
        SEC
        SBC enemy_vy,X
        STA enemy_vy,X
        INC enemy_var,X
@exit:
        RTS

; Type $35: sweeps sideways; dart fans and missile fans in turn.
MissileStrafer_Update:                  ; $AABD
        LDY enemy_state,X
        LDA MissileStrafer_States,Y
        STA ptr
        LDA MissileStrafer_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
MissileStrafer_States:                  ; $AACD
        .lobytes HeavyRocketer_FlyIn, MissileStrafer_Open, MissileStrafer_StartSweep
        .lobytes MissileStrafer_Sweep
        .lobytes HeavyRocketer_Close, MissileStrafer_Leave

MissileStrafer_StatesHi:                ; $AAD3
        .hibytes HeavyRocketer_FlyIn, MissileStrafer_Open, MissileStrafer_StartSweep
        .hibytes MissileStrafer_Sweep
        .hibytes HeavyRocketer_Close, MissileStrafer_Leave

MissileStrafer_StartSweep:              ; $AAD9
        INC enemy_state,X
        LDA enemy_x,X                   ; remember the starting column
        STA enemy_x_frac,X
        BMI @go_left
        INC enemy_vx,X
        RTS
@go_left:
        DEC enemy_vx,X
        RTS

MissileStrafer_Open:                    ; $AAEC
        LDA #$64                        ; frames 0-6, 5 ticks each
        JSR Enemy_AnimLoop
        BNE @animating
        INC enemy_state,X
@animating:
        RTS

MissileStrafer_Sweep:                   ; $AAF7
        JSR Enemy_ReverseVx
        JSR MissileStrafer_Attack
        LDA enemy_x,X                   ; one sweep ends in the starting column
        SEC
        SBC enemy_x_frac,X
        BNE MissileStrafer_Return
        DEC enemy_var,X                 ; enemy_var sweeps
        BNE MissileStrafer_Return
        STA enemy_vx,X
        INC enemy_state,X

MissileStrafer_Return:                  ; $AB11
        RTS

MissileStrafer_Attack:                  ; $AB12
        INC enemy_angle,X
        LDA enemy_x,X
        STA muzzle_x
        LDA enemy_y,X
        STA muzzle_y
        LDA enemy_angle,X               ; darts and rockets in turn, every 32 frames
        AND #$3F                        ; every 64 frames...
        BEQ @darts
        CMP #$20                        ; ...and half way between them
        BNE MissileStrafer_Return
        JMP MissileStrafer_FireRockets
@darts:
        JMP MissileStrafer_FireDarts

MissileStrafer_Leave:                   ; $AB30
        LDA #$02                        ; down at speed 2
        STA enemy_vy,X
        RTS

MissileStrafer_FireDarts:               ; $AB36
        LDA #$06                        ; six or none
        JSR FindFreeBullets
        BMI @no_slot
        TXA
        PHA
        LDX #$05                        ; 6 times
@loop:
        LDY slot_list+1,X
        LDA #OBJ_ACTIVE|OBJ_COARSE|OBJ_CHR3|OBJ_PAL3
        STA bullet_flags,Y
        LDA #BULLET_FAN_DART
        STA bullet_type,Y
        LDA #$00
        STA bullet_frame,Y
        STA bullet_vx,Y
        LDA MissileStrafer_DartVy,X
        STA bullet_vy,Y
        LDA muzzle_x
        CLC
        ADC MissileStrafer_DartOffsetX,X
        STA bullet_x,Y
        LDA muzzle_y
        STA bullet_y,Y
        DEX
        BPL @loop
        PLA
        TAX
@no_slot:
        RTS

MissileStrafer_DartOffsetX:             ; $AB6F
        .byte $F0, $F4, $F8, $08, $0C, $10

MissileStrafer_DartVy:                  ; $AB75
        .byte $04, $05, $06, $06, $05, $04

MissileStrafer_FireRockets:             ; $AB7B
        LDA #$06                        ; six or none
        JSR FindFreeEnemies
        BMI @no_slot
        LDA enemy_flags,X
        AND #<~(ENEMY_SCROLLS|OBJ_STILL)
        STA gun_flags
        TXA
        PHA
        LDX #$05                        ; 6 times
@loop:
        LDY slot_list+1,X
        LDA gun_flags
        STA a:enemy_flags,Y
        LDA #ENEMY_DELAYED_ROCKET
        STA enemy_type,Y
        LDA #$01
        STA enemy_hp,Y
        LSR A
        STA enemy_frame,Y
        LDA muzzle_x
        STA enemy_x,Y
        LDA muzzle_y
        STA enemy_y,Y
        LDA MissileStrafer_RocketVx,X
        STA enemy_vx,Y
        LDA MissileStrafer_RocketVy,X
        STA enemy_vy,Y
        LDA #$10                        ; frames until they drop
        STA enemy_var,Y
        LDA #$31                        ; 30 points
        STA enemy_score,Y
        DEX
        BPL @loop
        PLA
        TAX
@no_slot:
        RTS

MissileStrafer_RocketVx:                ; $ABC7
        .byte $FD, $FE, $FF, $01, $02, $03

MissileStrafer_RocketVy:                ; $ABCD
        .byte $FF, $FE, $FD, $FD, $FE, $FF

; Type $36: stops, fires three-way shots from two guns.
TripleGunship_Update:                   ; $ABD3
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        LDY enemy_state,X
        LDA TripleGunship_States,Y
        STA ptr
        LDA TripleGunship_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
TripleGunship_States:                   ; $ABE8
        .lobytes TripleGunship_FlyIn, TripleGunship_Open, TripleGunship_Fire, TripleGunship_Close
        .lobytes TripleGunship_Return

TripleGunship_StatesHi:                 ; $ABED
        .hibytes TripleGunship_FlyIn, TripleGunship_Open, TripleGunship_Fire, TripleGunship_Close
        .hibytes TripleGunship_Return

TripleGunship_FlyIn:                    ; $ABF2
        DEC enemy_var,X
        BNE TripleGunship_Return
        LDA #$00
        STA enemy_vy,X

TripleGunship_NextState:                ; $ABFC
        INC enemy_state,X

TripleGunship_Return:                   ; $ABFF
        RTS

TripleGunship_Open:                     ; $AC00
        LDA #$37                        ; frames 0-3, 8 ticks each
        JSR Enemy_AnimLoop
        BEQ TripleGunship_NextState
        RTS

TripleGunship_Fire:                     ; $AC08
        INC enemy_var,X
        BEQ TripleGunship_NextState
        LDA game_frame
        AND #$0F                        ; every 16 frames
        BNE @not_this_frame
        LDA game_frame
        AND #$10                        ; left and right gun in turn: Y = 0 or 1
        LSR A
        LSR A
        LSR A
        LSR A
        TAY
        LDA enemy_x,X                   ; borrow enemy_x as the muzzle position
        PHA
        LDA enemy_x,X
        CLC
        ADC TripleGunship_GunOffsetX,Y
        STA enemy_x,X
        LDA enemy_angle,X
        LDY #$04                        ; speed 4
        JSR Enemy_ShootAngle
        LDA enemy_angle,X
        CLC
        ADC #$04                        ; 4 steps of 1/128 turn to one side
        JSR Enemy_ShootAngle
        LDA enemy_angle,X
        CLC
        ADC #$FC                        ; and to the other
        JSR Enemy_ShootAngle
        PLA                             ; and put it back
        STA enemy_x,X
@not_this_frame:
        RTS

TripleGunship_GunOffsetX:               ; $AC49
        .byte $F0, $10

TripleGunship_Close:                    ; $AC4B
        LDA #$07                        ; back to frame 0, 8 ticks each
        JSR Enemy_AnimBack
        BNE @animating
        DEC enemy_vy,X                  ; back off upward
        INC enemy_state,X
@animating:
        RTS

; Type $37: large ship with eight wingmen.
; Frames 0-3 are the leader, 4 and up the wingmen.
SquadLeader_Update:                     ; $AC59
        LDA game_frame                  ; four frames of 4 ticks for all of them
        LSR A
        LSR A
        AND #$03                        ; four pictures
        STA anim_frame
        LDA enemy_frame,X
        AND #$FC                        ; keep the set, change the picture
        ORA anim_frame
        STA enemy_frame,X
        LDA enemy_var,X                 ; enemy_var: frames until it is in place
        BEQ @in_place
        DEC enemy_var,X
        BNE @exit1
        LDA #$00
        STA enemy_vy,X
@exit1:
        RTS
@in_place:
        LDA enemy_frame,X
        CMP #$04                        ; frames 0-3: the leader
        BCS @wingman
        LDY enemy_angle,X               ; enemy_angle: 0 start, 1 sweep, 2 leave
        BEQ @start_sweep
        DEY
        BEQ @sweep
        DEC enemy_vy,X
        RTS
@sweep:
        JSR SquadLeader_CountTime
        BEQ @stop                       ; time to go
        JSR Enemy_ReverseVx
        INC enemy_state,X
        LDA enemy_state,X
        AND #$1F
        CMP #$10                        ; four pairs of beams, 4 frames apart, every 32 frames
        BCS @exit2
        AND #$03
        BNE @exit2
        LDA #$0C                        ; 12 pixels either side
        JMP Enemy_FireBeamPair
@stop:
        LDA #$00
        STA enemy_vx,X
        STA enemy_vy,X
        INC enemy_angle,X
@exit2:
        RTS
@start_sweep:
        LDA #$02                        ; right at speed 2
        STA enemy_vx,X
        INC enemy_angle,X
        RTS
@wingman:
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        LDA game_frame
        AND #$7F                        ; every 128 frames
        CMP enemy_state,X               ; each fires at its own moment
        BNE @move
        JSR Enemy_ShootForward
@move:
        LDA enemy_vy,X                  ; moving vertically already
        BNE @vertical
        LDA enemy_x,X
        SEC
        SBC #$10                        ; reached the side: go down
        CMP #$E1                        ; x 16-240: go on
        BCC @exit3
        LDA #$00
        STA enemy_vx,X
        LDA #$04                        ; down at speed 4
        STA enemy_vy,X
@exit3:
        RTS
@vertical:
        JSR SquadLeader_CountTime
        BEQ @exit3
        JMP Enemy_ReverseVy

; enemy_anim counts up to $E3 every second frame. Z set = time is up.
SquadLeader_CountTime:                  ; $ACF3
        LDA enemy_anim,X
        CMP #$E3                        ; stop counting here
        BEQ @exit
        LDA game_frame
        AND #$01                        ; every 2 frames
        BNE @exit
        INC enemy_anim,X
@exit:
        RTS

; Type $38: bounces between two heights.
BounceDiver_Update:                     ; $AD04
        LDA #$33                        ; frames 0-3, 4 ticks each
        JSR Enemy_AnimLoop
        LDY enemy_state,X
        BEQ @start                      ; enemy_state: 0 start, 1 fly to a height, 2 bounce over
        DEY                             ; state 1: fly to a height
        BEQ @flying
        LDA enemy_y,X
        SEC                             ; back at the height of the jump?
        SBC enemy_angle,X
        BNE @fall
        STA enemy_vx,X
        DEC enemy_state,X
        RTS
@fall:
        LDA #$40                        ; 1/4 pixel per frame faster each frame
        JMP Enemy_AccelDown
@start:
        INC enemy_state,X
        LDA enemy_x,X
        BMI @from_right                 ; sideways speed toward the middle
        DEC enemy_var,X
        RTS
@from_right:
        INC enemy_var,X
        RTS
@flying:
        LDA enemy_y,X
        CMP #$40                        ; jumps at rows 64 and 160
        BEQ @jump
        CMP #$A0                        ; row 160
        BNE @exit
@jump:
        STA enemy_angle,X
        INC enemy_state,X
        LDA #$FC                        ; 4 pixels up
        STA enemy_vy,X
        LDA #$00                        ; to the other side each time
        SEC
        SBC enemy_var,X
        STA enemy_var,X
        STA enemy_vx,X
@exit:
        RTS
