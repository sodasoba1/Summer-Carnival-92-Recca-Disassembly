; MiniBoss10Tentacles
; bank 11, $BBDB-$BD2D

; Type $68: boss: cyan ship; four jointed limbs fire fast bent lasers.
; Slot 0 is the ship. The high digit of enemy_frame tells the parts apart: 0 link, 1 gun, 2 base.
MiniBoss10Tentacles_Update:             ; $BBDB
        LDA enemy_frame,X
        LSR A
        LSR A
        LSR A
        LSR A
        TAY
        LDA MiniBoss10Tentacles_PartStates,Y
        STA ptr
        LDA MiniBoss10Tentacles_PartStatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
MiniBoss10Tentacles_PartStates:         ; $BBF0
        .lobytes MiniBoss10Tentacles_UpdateLink, MiniBoss10Tentacles_UpdateGun
        .lobytes MiniBoss10Tentacles_UpdateBase

MiniBoss10Tentacles_PartStatesHi:       ; $BBF3
        .hibytes MiniBoss10Tentacles_UpdateLink, MiniBoss10Tentacles_UpdateGun
        .hibytes MiniBoss10Tentacles_UpdateBase

MiniBoss10Tentacles_UpdateLink:         ; $BBF6
        LDA enemy_angle-1,X
        STA enemy_angle,X
        LDY #$0E                        ; length of a link
        JSR Enemy_OrbitPrevious
        JMP Enemy_FrameFromAngle

MiniBoss10Tentacles_UpdateGun:          ; $BC04
        LDA enemy_angle-1,X
        STA enemy_angle,X
        LDY #$0E                        ; 14 pixels from the part before
        JSR Enemy_OrbitPrevious
        LDA game_frame
        CMP enemy_anim,X                ; each gun has its own moment in the 256-frame cycle
        BNE @done
        LDA enemy_flags,X
        AND #OBJ_COARSE                 ; set while it is off the screen: do not fire
        BNE @done
        LDA enemy_hp
        BEQ @done
        LDA enemy_angle,X
        JSR Enemy_FireWhipArms
@done:
        JMP Enemy_FrameFromAngle10

; Low digit: 0 ship, 1 and 2 bases fixed to the ship, 3 elbow.
MiniBoss10Tentacles_UpdateBase:         ; $BC2A
        LDA enemy_frame,X
        AND #$0F                        ; 16 steps
        TAY
        LDA MiniBoss10Tentacles_BaseStates,Y
        STA ptr
        LDA MiniBoss10Tentacles_BaseStatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
MiniBoss10Tentacles_BaseStates:         ; $BC3D
        .lobytes MiniBoss10Tentacles_UpdateShip, MiniBoss10Tentacles_AimingBase
        .lobytes MiniBoss10Tentacles_SwingingBase, MiniBoss10Tentacles_Elbow

MiniBoss10Tentacles_BaseStatesHi:       ; $BC41
        .hibytes MiniBoss10Tentacles_UpdateShip, MiniBoss10Tentacles_AimingBase
        .hibytes MiniBoss10Tentacles_SwingingBase, MiniBoss10Tentacles_Elbow

MiniBoss10Tentacles_UpdateShip:         ; $BC45
        INC enemy_var,X                 ; sway: turn around every 32 frames
        LDA enemy_var,X
        CLC
        ADC #$10                        ; every 32 frames, half way through
        AND #$1F                        ; every 32 frames, half way through
        BNE @fire
        LDA #$00
        SEC
        SBC enemy_vx,X
        STA enemy_vx,X
@fire:
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        LDA enemy_flags+2               ; only when all four guns are destroyed
        ORA enemy_flags+4
        ORA enemy_flags+12
        ORA enemy_flags+20
        BMI @scroll
        LDA game_frame
        AND #$1F                        ; four lasers, spread 2 and 6 steps to each side
        BNE @scroll
        LDA enemy_angle,X
        SEC
        SBC #$02                        ; 2 steps of 1/128 turn to either side
        JSR Enemy_FireWhipArms
        LDA enemy_angle,X
        CLC
        ADC #$02                        ; 2 steps of 1/128 turn to either side
        JSR Enemy_FireWhipArms
        LDA enemy_angle,X
        SEC
        SBC #$06                        ; 6 steps to either side
        JSR Enemy_FireWhipArms
        LDA enemy_angle,X
        CLC
        ADC #$06                        ; 6 steps to either side
        JSR Enemy_FireWhipArms
@scroll:
        JMP Boss_ScrollBgX

MiniBoss10Tentacles_AimingBase:         ; $BC97
        JSR MiniBoss10Tentacles_AttachToShip
        JMP Enemy_TurnToPlayerSlow

MiniBoss10Tentacles_SwingingBase:       ; $BC9D
        JSR MiniBoss10Tentacles_AttachToShip
        JMP MiniBoss10Tentacles_Swing

MiniBoss10Tentacles_AttachToShip:       ; $BCA3
        LDY MiniBoss10Tentacles_BaseIndex,X
        LDA enemy_x
        CLC
        ADC MiniBoss10Tentacles_BaseOffsetX,Y
        STA enemy_x,X
        LDA enemy_y
        CLC
        ADC MiniBoss10Tentacles_BaseOffsetY,Y
        STA enemy_y,X
        RTS

; By slot: only slots 1, 3, 5 and 13 are bases.
MiniBoss10Tentacles_BaseIndex:          ; $BCBB
; no reader found: $BCBB-$BCBB
; Slot 0 is the core.
        .byte $FF
        .byte $00

; no reader found: $BCBD-$BCBD
; Slot 2 is a hand.
        .byte $FF
        .byte $01

; no reader found: $BCBF-$BCBF
; Slot 4 is a hand.
        .byte $FF
        .byte $02

; no reader found: $BCC1-$BCC7
; Slots 6-12: links and a hand.
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $03

; no reader found: $BCC9-$BCCF
; Slots 14-20: links and a hand.
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF

MiniBoss10Tentacles_BaseOffsetX:        ; $BCD0
        .byte $F0, $10, $CA, $36

MiniBoss10Tentacles_BaseOffsetY:        ; $BCD4
        .byte $11, $11, $F1, $F1

MiniBoss10Tentacles_Elbow:              ; $BCD8
        LDA enemy_angle-1,X
        LDY #$0E                        ; 14 pixels from the part before
        JSR Enemy_OrbitPrevious
        JMP @turn
@turn:
        JMP Enemy_TurnToPlayerSlow

; Turn to a random angle, rest 16 frames, repeat. Slot 5 stays on one side, slot 13 on the other.
MiniBoss10Tentacles_Swing:              ; $BCE6
        LDA enemy_hp
        BNE @alive                      ; ship dead: spin away
        CPX #$05                        ; slot 5 one way, slot 13 the other
        BEQ @turn_up
        BNE @turn_down
@alive:
        LDA enemy_state,X
        BNE @rest                       ; resting
        LDA enemy_var,X                 ; shorter way round
        SEC
        SBC enemy_angle,X
        ASL A
        BEQ @arrived
        BMI @turn_down
@turn_up:
        INC enemy_angle,X
        INC enemy_angle,X
        RTS
@turn_down:
        DEC enemy_angle,X
        DEC enemy_angle,X
        RTS
@arrived:
        LDA random
        EOR random+1
        STA random
        AND #$3E                        ; a new angle on its own side
        CPX #$05                        ; slot 5 on one side, slot 13 on the other
        BNE @store
        ORA #$40                        ; half a turn on
@store:
        STA enemy_var,X
        LDA #$10                        ; 16 frames
        STA enemy_state,X
        RTS
@rest:
        DEC enemy_state,X
        RTS
