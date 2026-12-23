; Enemies: LaserWhips and SideArcer
; bank 11, $AE05-$AFF7

; Type $3A: core with eight-part arms that open and swing.
; Frames $10-$14 are the core, $15 an arm joint next to it, $16 a folded link, 0-$F a link.
LaserWhips_Update:                      ; $AE05
        LDA enemy_frame,X
        AND #$10                        ; bit 4: core or joint
        BNE LaserWhips_UpdateCore

LaserWhips_UpdateLink:                  ; $AE0C
        LDA #HP_INVULNERABLE
        STA enemy_hp,X
        LDA enemy_anim-1,X              ; phase, length and angle come down the arm link by link
        STA enemy_anim,X
        JSR LaserWhips_BendLink
        LDA enemy_var-1,X
        STA enemy_var,X
        TAY
        LDA enemy_angle,X
        JSR Enemy_OrbitPrevious
        LDA enemy_var,X
        BEQ @folded
        JMP Enemy_FrameFromHalfAngle
@folded:
        LDA #$16                        ; folded link
        STA enemy_frame,X
        RTS

LaserWhips_UpdateCore:                  ; $AE35
        LDY enemy_frame,X
        LDA LaserWhips_States-$10,Y
        STA ptr
        LDA LaserWhips_StatesHi-$10,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
LaserWhips_States:                      ; $AE45
        .lobytes LaserWhips_Core, LaserWhips_Core, LaserWhips_Core, LaserWhips_Core
        .lobytes LaserWhips_Core, LaserWhips_Joint, LaserWhips_UpdateLink

LaserWhips_StatesHi:                    ; $AE4C
        .hibytes LaserWhips_Core, LaserWhips_Core, LaserWhips_Core, LaserWhips_Core
        .hibytes LaserWhips_Core, LaserWhips_Joint, LaserWhips_UpdateLink

; enemy_state: 0 fly in, 1 open, 2 wait for the arms, 3 close.
LaserWhips_Core:                        ; $AE53
        LDY enemy_state,X
        BEQ @fly_in
        DEY
        BEQ @open
        DEY
        BEQ @wait
        DEY
        BEQ @close
        RTS
@fly_in:
        DEC enemy_angle,X
        BNE @exit
        LDA #$00
        STA enemy_vy,X
@next_state:
        INC enemy_state,X
@exit:
        RTS
@open:
        LDA game_frame
        AND #$03                        ; every 4 frames
        BNE @not_this_frame1
        INC enemy_frame,X
        LDA enemy_frame,X
        CMP #$14                        ; fully open
        BEQ @next_state
@not_this_frame1:
        RTS
@wait:
        LDA enemy_anim+1,X              ; phase 8 of its joint: both swings done
        CMP #$08                        ; phase 8
        BEQ @next_state
        RTS
@close:
        LDA game_frame
        AND #$03                        ; every 4 frames
        BNE @not_this_frame2
        DEC enemy_frame,X
        LDA enemy_frame,X
        CMP #$10                        ; closed
        BNE @not_this_frame2
        STA enemy_angle,X               ; leave
        LDA #$04                        ; down at speed 4
        STA enemy_vy,X
        LDA #$00
        STA enemy_state,X
@not_this_frame2:
        RTS

LaserWhips_Joint:                       ; $AEA7
        LDY enemy_anim,X                ; left side for the first four phases, right side for the others
        LDA LaserWhips_PivotAngles,Y
        LDY #$12                        ; distance to the core
        JSR Enemy_OrbitPrevious
        LDA #HP_INVULNERABLE
        STA enemy_hp,X
        LDY enemy_anim,X
        LDA LaserWhips_JointStates,Y
        STA ptr
        LDA LaserWhips_JointStatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
LaserWhips_JointStates:                 ; $AEC7
        .lobytes LaserWhips_AimArm, LaserWhips_Extend, LaserWhips_Swing
        .lobytes LaserWhips_PullIn
        .lobytes LaserWhips_AimArm, LaserWhips_Extend, LaserWhips_Swing
        .lobytes LaserWhips_PullIn
        .lobytes LaserWhips_Rest

LaserWhips_JointStatesHi:               ; $AED0
        .hibytes LaserWhips_AimArm, LaserWhips_Extend, LaserWhips_Swing
        .hibytes LaserWhips_PullIn
        .hibytes LaserWhips_AimArm, LaserWhips_Extend, LaserWhips_Swing
        .hibytes LaserWhips_PullIn
        .hibytes LaserWhips_Rest

LaserWhips_AimArm:                      ; $AED9
        LDA enemy_frame-1,X             ; wait until the core is open
        CMP #$14                        ; fully open
        BNE @exit
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        BCC @exit
        TXA
        PHA
        LDA #$07                        ; seven links
        STA count
        LDY enemy_anim,X
        LDA enemy_angle,X               ; lay out the seven links in a curl
        CLC
        ADC LaserWhips_CurlAngles,Y
@next_link:
        CLC
        ADC LaserWhips_CurlAngles,Y
        STA enemy_angle+1,X
        INX
        DEC count
        BPL @next_link
        PLA
        TAX
        INC enemy_anim,X
@exit:
        RTS

LaserWhips_Extend:                      ; $AF09
        LDA enemy_var,X
        CMP #$10                        ; full length 16
        BEQ @check_curl
        INC enemy_var,X
        RTS
@check_curl:
        TXA
        PHA
        LDY #$07                        ; 8 times
        LDA enemy_angle,X
        STA count
@next_slot:
        LDA enemy_flags+1,X
        AND #OBJ_COARSE
        BNE @next
        LDA enemy_angle+1,X
        SEC
        SBC count                       ; every link in line yet?
        ASL A
        BNE @not_yet
@next:
        INX
        DEY
        BPL @next_slot
        PLA
        TAX
        INC enemy_anim,X
        RTS
@not_yet:
        PLA
        TAX
        RTS

; 256 frames, 32 one way and 32 back.
LaserWhips_Swing:                       ; $AF39
        INC enemy_state,X
        BEQ @done
        LDA enemy_state,X
        CLC
        ADC #$10                        ; one swing = 64 frames
        AND #$3F                        ; one swing = 64 frames
        CMP #$20                        ; first half
        BCC @swing_back
        DEC enemy_angle,X
        DEC enemy_angle,X
        RTS
@swing_back:
        INC enemy_angle,X
        INC enemy_angle,X
        RTS
@done:
        INC enemy_anim,X
        RTS

LaserWhips_PullIn:                      ; $AF5C
        LDA game_frame                  ; every 4th frame
        AND #$03
        BNE @not_this_frame
        DEC enemy_var,X
        BNE @not_this_frame
        INC enemy_anim,X
@not_this_frame:
        RTS

; Until the core has closed.
LaserWhips_Rest:                        ; $AF6B
        LDA enemy_state-1,X
        BNE @exit
        STA enemy_anim,X
@exit:
        RTS

LaserWhips_BendLink:                    ; $AF74
        LDY enemy_anim,X
        LDA LaserWhips_JointPause,Y     ; in the swing phase each link reacts late
        BEQ @bend
        INC enemy_state,X
        LDA enemy_state,X
        SEC
        SBC enemy_score,X
        BNE LaserWhips_Return
@bend:
        STA enemy_state,X
        JSR LaserWhips_StepToPrevious ; two steps of 2

LaserWhips_StepToPrevious:              ; $AF8E
        LDY enemy_anim,X
        LDA enemy_angle-1,X
        CLC
        ADC LaserWhips_JointOffsets,Y
        SEC
        SBC enemy_angle,X
        ASL A
        BEQ LaserWhips_Return
        BMI @turn_back
        INC enemy_angle,X
        INC enemy_angle,X
        RTS
@turn_back:
        DEC enemy_angle,X
        DEC enemy_angle,X

LaserWhips_Return:                      ; $AFAE
        RTS

LaserWhips_PivotAngles:                 ; $AFAF
        .byte $28, $28, $28, $28, $58, $58, $58, $58, $00

LaserWhips_CurlAngles:                  ; $AFB8
        .byte $10

; no reader found: $AFB9-$AFBB
; Only phases 0 and 4 lay out a curl.
        .byte $10, $10, $10
        .byte $F0

; no reader found: $AFBD-$AFC0
; Only phases 0 and 4 lay out a curl.
        .byte $F0, $F0, $F0, $00

LaserWhips_JointOffsets:                ; $AFC1
        .byte $00, $00, $00, $F0, $00, $00, $00, $10, $00

LaserWhips_JointPause:                  ; $AFCA
        .byte $00, $00, $FF, $00, $00, $00, $FF, $00, $00

; Type $3D: arcs in from the side.
SideArcer_Update:                       ; $AFD3
        LDA enemy_vx,X                  ; already on the way
        BNE @fly
        LDA enemy_x,X                   ; left or right half
        ASL A
        LDA #$00
        ROL A
        TAY
        LDA SideArcer_StartVx,Y
        STA enemy_vx,X
        LDA #$80                        ; half a pixel
        STA enemy_vx_frac,X
@fly:
        LDA #$33                        ; frames 0-3, 4 ticks each
        JSR Enemy_AnimLoop
        LDA #$30                        ; 3/16 pixel per frame faster each frame
        JMP Enemy_AccelUp

SideArcer_StartVx:                      ; $AFF5
        .byte $01, $FE

; Type $3E: ground object that cannot be destroyed.
ArmouredNode_Update:                    ; $AFF7
        RTS
