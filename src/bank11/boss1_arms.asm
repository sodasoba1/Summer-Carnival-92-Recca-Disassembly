; Boss1Arms
; bank 11, $B188-$B361

; Type $62: boss: yellow core with four segmented arms that fire orbs; the arms pull in and it fires five red lasers.
; Slot 0 is the core. Four arms follow it, each a shoulder, some links and a gun.
; The high digit of enemy_frame tells the parts apart: 0 link, 1 gun, 2 shoulder or core.
Boss1Arms_Update:                       ; $B188
        LDA enemy_frame,X
        LSR A
        LSR A
        LSR A
        LSR A
        TAY
        LDA Boss1Arms_PartStates,Y
        STA ptr
        LDA Boss1Arms_PartStatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
Boss1Arms_PartStates:                   ; $B19D
        .lobytes Boss1Arms_UpdateLink, Boss1Arms_UpdateGun, Boss1Arms_UpdateBody

Boss1Arms_PartStatesHi:                 ; $B1A0
        .hibytes Boss1Arms_UpdateLink, Boss1Arms_UpdateGun, Boss1Arms_UpdateBody

Boss1Arms_UpdateLink:                   ; $B1A3
        LDA #HP_INVULNERABLE
        STA enemy_hp,X
        LDA enemy_angle-1,X             ; copy the previous part's angle: the arm bends with a delay
        STA enemy_angle,X
        LDY enemy_var                   ; the core's enemy_var is the length of a link
        JSR Enemy_OrbitPrevious
        LDY enemy_var
        BEQ @folded
        JMP Enemy_FrameFromHalfAngle
@folded:
        LDA #$25                        ; folded link
        STA enemy_frame,X
        RTS

Boss1Arms_UpdateGun:                    ; $B1C2
        LDA enemy_angle-1,X
        LDY enemy_var
        JSR Enemy_OrbitPrevious
        JSR Enemy_FrameFromAngle10
        LDA #HP_INVULNERABLE
        STA enemy_hp,X
        LDA enemy_anim
        CMP #BOSS1_CRUISE               ; core pausing between moves?
        BEQ @aim_and_shoot
        CMP #BOSS1_BEAMS
        BEQ Boss1Arms_FireBeam
        LDA enemy_angle,X               ; otherwise turn back toward angle 0
        ASL A
        BEQ @straight
        BMI @turn_up
        LDA #$FE                        ; back by 2 steps of 1/128 turn
        BNE @turn
@turn_up:
        LDA #$02                        ; on by 2 steps
@turn:
        CLC
        ADC enemy_angle,X
        STA enemy_angle,X
@straight:
        RTS
@aim_and_shoot:
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        INC enemy_var,X
        LDA enemy_var,X
        AND #$3F                        ; one shot every 64 frames
        BNE @not_yet
        JMP Enemy_ShootForward
@not_yet:
        RTS

; Used by the core and by all four guns: five beams side by side.
Boss1Arms_FireBeam:                     ; $B207
        LDA enemy_angle
        AND #$03                        ; every 4th step of the core's timer
        BNE @not_yet
        JMP Enemy_FireBeam
@not_yet:
        RTS

Boss1Arms_UpdateBody:                   ; $B212
        LDA enemy_frame,X
        CMP #FRAME_BOSS1_CORE
        BEQ Boss1Arms_UpdateCore
        CMP #FRAME_BOSS1_FOLDED
        BEQ Boss1Arms_UpdateLink
        LDA #HP_INVULNERABLE
        STA enemy_hp,X
        LDY enemy_anim                  ; shoulders swing only while the arms are out and cruising
        DEY
        BNE @hold
        INC enemy_var,X
        LDA enemy_var,X
        AND #$3F                        ; 64-step swing around the resting angle
        TAY
        LDA Boss1Arms_SwingAngles,Y
        LDY enemy_frame,X
        CLC
        ADC Boss1Arms_BaseAngles-$21,Y
        STA enemy_angle,X
@hold:
        RTS

Boss1Arms_BaseAngles:                   ; $B23F
        .byte $18, $68, $28, $58

Boss1Arms_SwingAngles:                  ; $B243
        .byte $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0A, $0B, $0C, $0D, $0E, $0F
        .byte $10, $0F, $0E, $0D, $0C, $0B, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01
        .byte $00, $FF, $FE, $FD, $FC, $FB, $FA, $F9, $F8, $F7, $F6, $F5, $F4, $F3, $F2, $F1
        .byte $F0, $F1, $F2, $F3, $F4, $F5, $F6, $F7, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF

Boss1Arms_UpdateCore:                   ; $B283
        LDX #$04                        ; carry the four shoulders along
@loop:
        LDY Boss1Arms_ShoulderSlots-1,X
        LDA enemy_x
        CLC
        ADC Boss1Arms_ShoulderOffsetX-1,X
        STA enemy_x,Y
        LDA enemy_y
        CLC
        ADC Boss1Arms_ShoulderOffsetY-1,X
        STA enemy_y,Y
        DEX
        BNE @loop
        LDY enemy_anim
        LDA Boss1Arms_CoreStates,Y
        STA ptr
        LDA Boss1Arms_CoreStatesHi,Y
        STA ptr+1
        JSR JumpToPointer
        LDA #$60                        ; map row of the boss picture
        JMP Boss_ScrollBgToEnemy

Boss1Arms_ShoulderSlots:                ; $B2B4
        .byte $01, $05, $09, $0F

Boss1Arms_ShoulderOffsetX:              ; $B2B8
        .byte $10, $F0, $20, $E0

Boss1Arms_ShoulderOffsetY:              ; $B2BC
        .byte $10, $10, $F0, $F0

; State handlers, low bytes then high bytes.
; One handler per value of enemy_anim (BOSS1_ constants); three of them are the same pause.
Boss1Arms_CoreStates:                   ; $B2C0
        .lobytes Boss1Arms_ExtendArms, Boss1Arms_Cruise, Boss1Arms_RetractArms
        .lobytes Boss1Arms_Pause
        .lobytes Boss1Arms_FireBeams, Boss1Arms_Pause, Boss1Arms_Spray
        .lobytes Boss1Arms_Pause
        .lobytes Boss1Arms_Restart

Boss1Arms_CoreStatesHi:                 ; $B2C9
        .hibytes Boss1Arms_ExtendArms, Boss1Arms_Cruise, Boss1Arms_RetractArms
        .hibytes Boss1Arms_Pause
        .hibytes Boss1Arms_FireBeams, Boss1Arms_Pause, Boss1Arms_Spray
        .hibytes Boss1Arms_Pause
        .hibytes Boss1Arms_Restart

Boss1Arms_ExtendArms:                   ; $B2D2
        INC enemy_var
        LDA enemy_var                   ; links grow to 14 pixels
        CMP #$0E                        ; 14 pixels
        BNE @exit
        INC enemy_anim
        LDA enemy_flags                 ; then start to move
        AND #<~OBJ_STILL
        STA enemy_flags
@exit:
        RTS

; Fly a loop of 256 frames: the heading runs up to 128 and back.
Boss1Arms_Cruise:                       ; $B2E6
        INC enemy_state
        LDA enemy_state
        BPL @positive                   ; heading = |enemy_state|
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive:
        STA enemy_angle
        LDY #$01                        ; one pixel per frame
        JSR Enemy_SetVelocity
        LDA enemy_state
        BNE @exit                       ; back where it started: stop
        INC enemy_anim
        LDA enemy_flags
        ORA #OBJ_STILL
        STA enemy_flags
@exit:
        RTS

Boss1Arms_RetractArms:                  ; $B30A
        DEC enemy_var
        BNE @exit
        INC enemy_anim
@exit:
        RTS

Boss1Arms_Pause:                        ; $B313
        INC enemy_angle
        LDA enemy_angle
        SEC
        SBC #$18                        ; 24 frames
        BNE @exit
        STA enemy_angle
        INC enemy_anim
@exit:
        RTS

Boss1Arms_FireBeams:                    ; $B325
        JSR Boss1Arms_FireBeam
        INC enemy_angle
        LDA enemy_angle
        SEC
        SBC #$3F                        ; 63 frames
        BNE @exit
        STA enemy_angle
        INC enemy_anim
@exit:
        RTS

; Two streams that start downward and open to both sides.
Boss1Arms_Spray:                        ; $B33A
        LDA enemy_angle                 ; twice the timer, so the fan opens fast
        ASL A
        STA spray_angle
        CLC
        ADC #$80                        ; first stream clockwise from straight down
        LDY #$08                        ; speed 8
        JSR Enemy_ShootAngle
        LDA #$00                        ; second stream mirrored
        SEC
        SBC spray_angle
        JSR Enemy_ShootAngle
        INC enemy_angle                 ; 128 frames
        INC enemy_angle
        BNE @exit
        INC enemy_anim
@exit:
        RTS

Boss1Arms_Restart:                      ; $B35C
        LDA #$00
        STA enemy_anim
        RTS
