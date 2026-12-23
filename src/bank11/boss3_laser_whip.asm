; Boss3LaserWhip
; bank 11, $B362-$B49F

; Type $63: boss: blue wall with two laser whips.
; Slot 0 is the wall. Slots 1-14 and 15-28 are the whips, each a root and 13 links.
; enemy_score of a root is borrowed as a flag: 0 = lined up with the player.
Boss3LaserWhip_Update:                  ; $B362
        LDY enemy_frame,X
        CPY #FRAME_BOSS3_BODY
        BEQ @body
        LDA #HP_INVULNERABLE
        STA enemy_hp,X
        CPY #FRAME_BOSS3_ROOT
        BEQ @root
        JSR Boss3LaserWhip_BendLink
        LDA enemy_angle,X
        LDY enemy_var                   ; the wall's enemy_var is the length of a link
        JSR Enemy_OrbitPrevious
        LDA enemy_var
        BEQ @folded
        JMP Enemy_FrameFromHalfAngle
@folded:
        LDA #FRAME_BOSS3_FOLDED
        STA enemy_frame,X
        RTS
@root:
        LDA enemy_anim
        CMP #BOSS3_STAB
        BEQ @aim
        LDA enemy_var                   ; swing only when fully extended
        CMP #$0D                        ; 13: fully out
        BNE @exit
        LDA game_frame
        AND #$03                        ; and only every 4th frame
        BNE @exit
        TXA
        TAY
        LDA #$0D                        ; 13 links
        STA count
@check_straight:
        LDA enemy_angle+1,Y             ; wait until every link has caught up with the root
        SEC
        SBC enemy_angle,X
        ASL A
        BNE @exit
        INY
        DEC count
        BNE @check_straight
        INC enemy_var,X
        LDA enemy_var,X
        AND #$1F                        ; 32 steps for both ways
        CMP #$10                        ; 16 steps one way, 16 back
        BCS @swing_back
        INC enemy_angle,X
        RTS
@swing_back:
        DEC enemy_angle,X
@exit:
        RTS
@aim:
        LDA enemy_var
        BNE @lined_up                   ; already stabbing: keep the angle
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer          ; carry set once it points at the player
        BCC @exit
@lined_up:
        LDA #$00
        STA enemy_score,X
        RTS
@body:
        LDY enemy_anim
        LDA Boss3LaserWhip_States,Y
        STA ptr
        LDA Boss3LaserWhip_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
Boss3LaserWhip_States:                  ; $B3EB
        .lobytes Boss3LaserWhip_SwingWhips, Boss3LaserWhip_Retract, Boss3LaserWhip_Stab
        .lobytes Boss3LaserWhip_RetractToStab

Boss3LaserWhip_StatesHi:                ; $B3EF
        .hibytes Boss3LaserWhip_SwingWhips, Boss3LaserWhip_Retract, Boss3LaserWhip_Stab
        .hibytes Boss3LaserWhip_RetractToStab

Boss3LaserWhip_SwingWhips:              ; $B3F3
        LDA enemy_var
        CMP #$0D                        ; extend first
        BNE @extend
        INC enemy_state
        BEQ @next_attack                ; after 256 frames choose what comes next
        LDA enemy_state
        AND #$1F                        ; three aimed shots every 32 frames
        BNE @exit
        JMP Enemy_ShootAimed3
@extend:
        INC enemy_var
        RTS
@next_attack:
        LDA random+1
        AND #$02                        ; 0 or 2
        ORA #$01                        ; BOSS3_RETRACT or BOSS3_RETRACT_TO_STAB
        STA enemy_anim
@exit:
        RTS

Boss3LaserWhip_Retract:                 ; $B418
        DEC enemy_var
        BNE @exit
        LDY #$0E                        ; coil both whips up for the next swing
@loop:
        LDA Boss3LaserWhip_CoilAngles0-1,Y
        STA enemy_angle,Y
        LDA Boss3LaserWhip_CoilAngles1-1,Y
        STA enemy_angle+14,Y
        DEY
        BNE @loop
        STY enemy_anim
@exit:
        RTS

Boss3LaserWhip_Stab:                    ; $B432
        LDA enemy_score+1               ; wait for both roots to aim
        ORA enemy_score+15
        BNE @exit
        INC enemy_var                   ; then shoot out in a straight line
        LDA enemy_var
        CMP #$10                        ; 16 steps
        BNE @exit                       ; fully out
        STA enemy_score+1               ; set both flags again
        STA enemy_score+15
        DEC enemy_anim                  ; on to BOSS3_RETRACT
@exit:
        RTS

Boss3LaserWhip_RetractToStab:           ; $B44E
        DEC enemy_var
        BNE @exit
        LDA #$02                        ; BOSS3_STAB
        STA enemy_anim
@exit:
        RTS

Boss3LaserWhip_BendLink:                ; $B459
        LDA enemy_anim
        AND #$02                        ; stabbing: stiff, all links share one angle
        BEQ @soft
        LDA enemy_angle-1,X
        STA enemy_angle,X
        RTS
@soft:
        JSR Boss3LaserWhip_StepToPrevious ; swinging: up to four steps toward the previous link
        JSR Boss3LaserWhip_StepToPrevious
        JSR Boss3LaserWhip_StepToPrevious

Boss3LaserWhip_StepToPrevious:          ; $B470
        LDA enemy_angle-1,X
        SEC
        SBC enemy_angle,X
        ASL A
        BEQ @exit
        BMI @turn_back
        INC enemy_angle,X
        RTS
@turn_back:
        DEC enemy_angle,X
@exit:
        RTS

Boss3LaserWhip_CoilAngles0:             ; $B484
        .byte $0C, $1C, $2C, $3C, $4C, $5C, $6C, $7C, $0C, $1C, $2C, $3C, $4C, $5C

Boss3LaserWhip_CoilAngles1:             ; $B492
        .byte $74, $64, $54, $44, $34, $24, $14, $04, $74, $64, $54, $44, $34, $24
