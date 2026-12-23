; Enemies: SweepSpinner to TakeoffGunner
; bank 10, $9C5A-$9FFF

; Type $00: ground turret; turns steadily and fires along its barrel.
Turret_Update:                          ; $9C5A
        LDA #$01
        JSR Enemy_TurnAndShoot
        JMP Enemy_FrameFromAngle

; Type $01: flies to the far side, faster and faster; aimed three-way shot.
SweepSpinner_Update:                    ; $9C62
        LDA enemy_vx,X                  ; first frame: pick a direction
        BEQ @start
        LDA #$D1                        ; animation while it moves
        JSR Enemy_AnimLoop
        INC enemy_var,X
        LDA enemy_var,X
        AND #$1F
        BNE @accelerate                 ; shoot every 32 frames
        JSR Enemy_ShootAimed3
@accelerate:
        LDA #$20                        ; 1/8 pixel per frame, always in the direction of travel
        LDY enemy_vx,X
        BMI @leftward
        JMP Enemy_AccelRight
@leftward:
        JMP Enemy_AccelLeft
@start:
        LDA enemy_x,X
        BMI @start_left                 ; start toward the middle
        INC enemy_vx,X
        RTS
@start_left:
        DEC enemy_vx,X

; Enemy type $30.
; Enemy type $30: not used by any spawn record.
Enemy30_Update:                         ; $9C92
        RTS

; Type $02: drops in, turns back near the bottom. Also type $3B, MechBugDropper.
Rebounder_Update:                       ; $9C93
        LDA #$34                        ; frames 0-3, 5 ticks each
        JSR Enemy_AnimLoop
        LDA enemy_vx,X
        BNE @exit                       ; already on the way back
        LDA enemy_y,X
        CMP #$A0                        ; turning point
        BCC @exit
        LDA #$00                        ; back up at the same speed
        SEC
        SBC enemy_vy,X
        STA enemy_vy,X
        LDY enemy_x,X                   ; sideways speed = distance to the nearer side, as a fraction
        BPL @positive
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive:
        STA enemy_vx,X
@exit:
        RTS

; Type $04: flies straight through, fires in a spiral.
SpiralShooter_Update:                   ; $9CBB
        LDA #$B3                        ; frames 0-11, 4 ticks each
        JSR Enemy_AnimLoop
        LDA enemy_state,X
        BEQ @start
        LDA enemy_var,X
        JMP Enemy_TurnAndShoot          ; enemy_var is +4 or -4: right half turns clockwise
@start:
        INC enemy_state,X
        LDA enemy_x,X
        ASL A                           ; bit 7 of x: which half of the screen
        LDA #$00
        ROL A
        TAY
        LDA SpiralShooter_TurnSteps,Y
        STA enemy_var,X
        LDA SpiralShooter_StartAngles,Y
        STA enemy_angle,X
        LDA enemy_y,X
        BPL @exit                       ; came in at the bottom: fly up instead
        LDA #$FC                        ; up at speed 4
        STA enemy_vy,X
@exit:
        RTS

SpiralShooter_TurnSteps:                ; $9CED
        .byte $04, $FC

SpiralShooter_StartAngles:              ; $9CEF
        .byte $60, $20

; Type $03: leaves a point item.
ItemCarrier_Update:                     ; $9CF1
        LDA #$F3                        ; frames 0-15, 4 ticks each
        JMP Enemy_AnimLoop

; Type $05: swings around the column it appeared in. Also type $3C, SlalomType2.
SlalomDropper_Update:                   ; $9CF6
        LDA enemy_state,X               ; remember the column on the first frame
        BNE @swing
        LDA enemy_x,X
        STA enemy_var,X
        INC enemy_state,X
@swing:
        LDA enemy_x,X
        CMP enemy_var,X                 ; always accelerate toward it
        BCS @right_of_it
        LDA #$60                        ; 3/8 pixel per frame faster each frame
        JSR Enemy_AccelRight
        JMP @pick_frame
@right_of_it:
        LDA #$60                        ; 3/8 pixel per frame faster each frame
        JSR Enemy_AccelLeft
@pick_frame:
        LDA enemy_vx_frac,X             ; bank angle: speed rounded, plus 4
        CLC
        ADC #$80                        ; rounds
        LDA enemy_vx,X
        ADC #$04                        ; -4..4 becomes 0-8
        TAY
        LDA SlalomDropper_BankFrames,Y
        STA enemy_frame,X
        RTS

SlalomDropper_BankFrames:               ; $9D2C
        .byte $02, $02, $01, $01, $00, $03, $03, $04, $04

; Type $06: stops half way, fires, leaves upward.
DropGunner_Update:                      ; $9D35
        LDY enemy_state,X
        LDA DropGunner_States,Y
        STA ptr
        LDA DropGunner_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
DropGunner_States:                      ; $9D45
        .lobytes DropGunner_FlyIn, DropGunner_Fire, DropGunner_FoldUp, DropGunner_Leave

DropGunner_StatesHi:                    ; $9D49
        .hibytes DropGunner_FlyIn, DropGunner_Fire, DropGunner_FoldUp, DropGunner_Leave

DropGunner_FlyIn:                       ; $9D4D
        LDA enemy_y,X
        CMP #128                        ; middle of the screen
        BCC DropGunner_Return
        LDA #$00
        STA enemy_vy,X

DropGunner_NextState:                   ; $9D59
        INC enemy_state,X
        RTS

DropGunner_Fire:                        ; $9D5D
        INC enemy_var,X
        BMI DropGunner_NextState        ; for 128 frames
        LDA enemy_var,X
        AND #$0F
        BNE DropGunner_Return           ; a shot every 16 frames
        JMP Enemy_ShootForward

DropGunner_FoldUp:                      ; $9D6C
        LDA #$64                        ; frames 0-6, 5 ticks each
        JSR Enemy_AnimLoop
        BEQ DropGunner_NextState

DropGunner_Return:                      ; $9D73
        RTS

DropGunner_Leave:                       ; $9D74
        LDA #$FD                        ; up at speed 3
        STA enemy_vy,X
        RTS

; Type $07: drops in, opens, sprays bombs from side to side, flies on downward.
BombSprayer_Update:                     ; $9D7A
        LDY enemy_state,X
        LDA BombSprayer_States,Y
        STA ptr
        LDA BombSprayer_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
BombSprayer_States:                     ; $9D8A
        .lobytes BombSprayer_FlyIn, BombSprayer_Open, BombSprayer_Spray, BombSprayer_Return

BombSprayer_StatesHi:                   ; $9D8E
        .hibytes BombSprayer_FlyIn, BombSprayer_Open, BombSprayer_Spray, BombSprayer_Return

BombSprayer_FlyIn:                      ; $9D92
        LDA enemy_y,X
        CMP #$20                        ; 32 lines down
        BCC BombSprayer_Return
        INC enemy_state,X
        LDA #$00
        STA enemy_vy,X

BombSprayer_Return:                     ; $9DA1
        RTS

BombSprayer_Open:                       ; $9DA2
        LDA #$C5                        ; frames 0-12, 6 ticks each
        JSR Enemy_AnimLoop
        BNE @animating
        INC enemy_state,X
        LDA #$0A                        ; can be hit once it is open
        STA enemy_hp,X
@animating:
        RTS

; A bomb every 4 frames for 256 frames, sweeping from side to side.
BombSprayer_Spray:                      ; $9DB2
        INC enemy_var,X
        LDA enemy_var,X
        BNE @spraying
        INC enemy_state,X
        LDA #$02                        ; down at speed 2
        STA enemy_vy,X
        RTS
@spraying:
        AND #$03                        ; a bomb every 4 frames
        BNE @exit
        TXA
        PHA
        JSR FindFreeEnemy
        BMI @no_slot
        LDA enemy_flags,X
        AND #<~(ENEMY_SCROLLS|OBJ_STILL)
        STA a:enemy_flags,Y
        LDA #ENEMY_SPRAY_BOMB
        STA enemy_type,Y
        LDA #$01
        STA enemy_hp,Y                  ; one hit destroys a bomb
        LSR A
        STA enemy_frame,Y
        LDA enemy_x,X
        STA enemy_x,Y
        LDA enemy_y,X
        CLC
        ADC #$10                        ; below the ship
        STA enemy_y,Y
        LDA enemy_var,X
        LSR A                           ; column of the sweep
        LSR A
        AND #$07                        ; eight steps
        TAX
        LDA BombSprayer_SweepVx,X
        STA enemy_vx,Y
        LDA #$08                        ; down at speed 8
        STA enemy_vy,Y
        LDA #$31                        ; 30 points
        STA enemy_score,Y
@no_slot:
        PLA
        TAX
@exit:
        RTS

BombSprayer_SweepVx:                    ; $9E0D
        .byte $00, $02, $04, $02, $00, $FE, $FC, $FE

; Type $08: opens up, fires rockets, closes, backs off.
HeavyRocketer_Update:                   ; $9E15
        LDY enemy_state,X
        LDA HeavyRocketer_States,Y
        STA ptr
        LDA HeavyRocketer_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
HeavyRocketer_States:                   ; $9E25
        .lobytes HeavyRocketer_FlyIn, HeavyRocketer_Open, HeavyRocketer_Fire, HeavyRocketer_Close
        .lobytes HeavyRocketer_BackOff

HeavyRocketer_StatesHi:                 ; $9E2A
        .hibytes HeavyRocketer_FlyIn, HeavyRocketer_Open, HeavyRocketer_Fire, HeavyRocketer_Close
        .hibytes HeavyRocketer_BackOff

HeavyRocketer_FlyIn:                    ; $9E2F
        DEC enemy_angle,X               ; enemy_angle holds the frames until it stops
        BNE HeavyRocketer_Return
        LDA #$00
        STA enemy_vy,X

HeavyRocketer_NextState:                ; $9E39
        INC enemy_state,X

HeavyRocketer_Return:                   ; $9E3C
        RTS

HeavyRocketer_Open:                     ; $9E3D
        LDA #$47                        ; frames 0-4, 8 ticks each
        JSR Enemy_AnimLoop
        BEQ HeavyRocketer_NextState
        RTS

HeavyRocketer_Fire:                     ; $9E45
        INC enemy_var,X
        BEQ HeavyRocketer_NextState ; 256 frames, or fewer with a head start in enemy_var
        LDA enemy_var,X
        AND #$03                        ; a rocket every 4 frames
        BNE @exit
        JSR FindFreeEnemy
        BMI @exit
        LDA enemy_flags,X
        AND #<~(ENEMY_SCROLLS|OBJ_STILL|OBJ_COARSE)
        ORA #OBJ_COARSE
        STA a:enemy_flags,Y
        LDA #ENEMY_ROCKET
        STA enemy_type,Y
        LDA enemy_x,X
        STA enemy_x,Y
        LDA enemy_y,X
        CLC
        ADC #$10                        ; below the ship
        STA enemy_y,Y
        LDA #$01
        STA enemy_hp,Y
        LSR A
        STA enemy_frame,Y
        STA enemy_vx,Y
        LDA #$08                        ; 8 pixels down
        STA enemy_vy,Y
        LDA #$31                        ; 30 points
        STA enemy_score,Y
@exit:
        RTS

HeavyRocketer_Close:                    ; $9E8A
        LDA #$04                        ; back to frame 0, 5 ticks each
        JSR Enemy_AnimBack
        BEQ HeavyRocketer_NextState
        RTS

HeavyRocketer_BackOff:                  ; $9E92
        LDA #$FF                        ; up at speed 1
        STA enemy_vy,X
        RTS

; Type $09: dives, then curves toward the middle. Also type $0A, DiveSideSweeperMirror.
; enemy_anim is the turn per frame, 0 while still diving; enemy_var gives its size.
DiveSideSweeper_Update:                 ; $9E98
        LDA enemy_anim,X
        BNE DiveSideSweeper_Curve
        LDA enemy_y,X
        CMP #$60                        ; where the curve starts
        BNE DiveSideSweeper_Curve
        LDA enemy_var,X
        LDY enemy_x,X                   ; turn toward the middle
        BPL @positive
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive:
        STA enemy_anim,X

DiveSideSweeper_Curve:                  ; $9EB4
        LDA enemy_anim,X
        BEQ @turn
        LDA enemy_state,X               ; 64 steps: half a circle
        ASL A
        BMI @straight
        INC enemy_state,X
@turn:
        LDA enemy_angle,X
        CLC
        ADC enemy_anim,X
        STA enemy_angle,X
        LDY #$04                        ; speed 4
        JSR Enemy_SetVelocity
@straight:
        JMP Enemy_FrameFromAngle

; Type $0B: enters from the left, curves at mid-screen. Also type $0C, SideTurnerR.
; Same curve; the side is taken from the height it flies at.
SideTurnerL_Update:                     ; $9ED4
        LDA enemy_anim,X
        BNE @curve
        LDA enemy_x,X
        CMP #128                        ; middle of the screen
        BNE @curve
        LDA enemy_var,X
        LDY enemy_y,X
        CPY #$60                        ; row 96
        BCC @positive                   ; above row 96 it turns down, below it turns up
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive:
        STA enemy_anim,X
@curve:
        BNE DiveSideSweeper_Curve

; Type $0D: breaks into four small copies.
; Frames 0-7 are the whole enemy, 8 and up the pieces, which only fly.
Splitter_Update:                        ; $9EF4
        LDA enemy_frame,X
        CMP #$08                        ; frames 8 and up are the pieces
        BCS @piece
        LDA #$71                        ; frames 0-7, 2 ticks each
        JMP Enemy_AnimLoop
@piece:
        RTS

; Type $0E: waits, turns to the player, then flies straight. Also type $0F, DelayedHomingShipMirror.
; enemy_anim: 0 flying in, 1 turning on the spot, 2 on its way.
DelayedHomingShip_Update:               ; $9F01
        LDY enemy_anim,X
        BEQ @fly_in
        DEY
        BNE @exit
        LDA game_frame
        AND #$03                        ; turn every 4th frame
        BNE @exit
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        BCC @still_turning              ; not lined up yet
        INC enemy_anim,X
        LDA a:enemy_flags,X
        AND #<~(OBJ_STILL|OBJ_COARSE)   ; let it fly
        STA a:enemy_flags,X
        LDY #$04                        ; speed 4
        JSR Enemy_SetVelocity
@still_turning:
        JMP Enemy_FrameFromAngle
@fly_in:
        DEC enemy_var,X                 ; stop when the time is up
        BNE @exit
        LDA enemy_flags,X
        ORA #OBJ_STILL
        STA enemy_flags,X
        INC enemy_anim,X
@exit:
        RTS

; Type $10: stands on the ground, follows the player, fires.
ParkedFighter_Update:                   ; $9F38
        INC enemy_var,X
        LDA enemy_var,X
        AND #$1F
        BEQ @fire                       ; a shot every 32 frames
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        JMP Enemy_FrameFromAngle
@fire:
        JMP Enemy_ShootForward

; Type $11: fades in, then dashes at the player.
Phantom_Update:                         ; $9F4D
        LDA enemy_state,X
        BNE @exit
        LDA enemy_frame,X
        CMP #$03                        ; fully visible
        BEQ @dash
        LDA #$3F                        ; frames 0-3, 16 ticks each
        JSR Enemy_AnimLoop
        BNE @exit
        LDA #$01                        ; only now it can be hit
        STA enemy_hp,X
@dash:
        LDA #$01
        JSR AimAtPlayer                 ; one step above the slowest
        BEQ @exit
        INC enemy_state,X
        JMP Enemy_StoreVelocity
@exit:
        RTS

; Type $12: curves to the right.
ScreenSweeper_Update:                   ; $9F73
        LDA #$36                        ; frames 0-3, 7 ticks each
        JSR Enemy_AnimLoop
        LDA #$18                        ; 3/32 pixel per frame
        JMP Enemy_AccelRight

; Type $13: curves to the left.
ScreenSweeperMirror_Update:             ; $9F7D
        LDA #$36                        ; frames 0-3, 7 ticks each
        JSR Enemy_AnimLoop
        LDA #$18                        ; 3/32 pixel per frame faster each frame
        JMP Enemy_AccelLeft

; Type $14: grows into view; can only be hit when full size.
TakeoffGunner_Update:                   ; $9F87
        LDY enemy_state,X
        LDA TakeoffGunner_States,Y
        STA ptr
        LDA TakeoffGunner_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
TakeoffGunner_States:                   ; $9F97
        .lobytes TakeoffGunner_FlyIn, TakeoffGunner_Grow, TakeoffGunner_StopAndShoot

TakeoffGunner_StatesHi:                 ; $9F9A
        .hibytes TakeoffGunner_FlyIn, TakeoffGunner_Grow, TakeoffGunner_StopAndShoot

TakeoffGunner_FlyIn:                    ; $9F9D
        LDA enemy_y,X
        CMP #64                         ; row 64
        BNE @exit
        INC enemy_state,X
@exit:
        RTS

TakeoffGunner_Grow:                     ; $9FA8
        LDA #$20                        ; speeds up while it grows
        JSR Enemy_AccelDown
        LDA #$83                        ; frames 0-8, 4 ticks each
        JSR Enemy_AnimLoop
        BNE @animating
        LDA #$00
        STA enemy_var,X
        LDA #$03                        ; three hits
        STA enemy_hp,X
        INC enemy_state,X
@animating:
        RTS

; Fly for 32 frames, stop for 24, shoot in the middle of the stop.
TakeoffGunner_StopAndShoot:             ; $9FC2
        LDA enemy_flags,X
        AND #OBJ_STILL
        BNE @stopped
        INC enemy_angle,X
        LDA enemy_angle,X
        SEC
        SBC #$20                        ; a quarter turn later
        BNE @exit
        STA enemy_angle,X
        LDA enemy_flags,X
        ORA #OBJ_STILL
        STA enemy_flags,X
        RTS
@stopped:
        INC enemy_var,X
        LDA enemy_var,X
        CMP #$0C                        ; shot after 12 frames...
        BEQ @shoot
        SEC
        SBC #$18                        ; ...and again from the start after 24
        BNE @exit
        STA enemy_var,X
        LDA enemy_flags,X
        AND #<~OBJ_STILL
        STA enemy_flags,X
@exit:
        RTS
@shoot:
        LDA #$00                        ; down...
        LDY #$02                        ; speed 2
        JSR Enemy_ShootAngle
        LDA #$10                        ; ...and the first of two more, at 16 and 112 (this code crosses into bank 11)
        .byte $20
