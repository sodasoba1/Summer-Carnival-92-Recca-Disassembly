; Boss4Form2Turrets
; bank 11, $B892-$BA47

; Type $66: boss: red ship; six turrets, homing ships, then two beams from the green part.
; Slot 0 is the ship, slots 1-6 its turrets. The ship can only be hit once it has risen into view.
Boss4Form2Turrets_Update:               ; $B892
        LDY enemy_anim,X
        LDA Boss4Form2Turrets_States,Y
        STA ptr
        LDA Boss4Form2Turrets_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
Boss4Form2Turrets_States:               ; $B8A2
        .lobytes Boss4Form2Turrets_UpdateShip, Boss4Form2Turrets_FanTurret
        .lobytes Boss4Form2Turrets_AimedTurret
        .lobytes Boss4Form2Turrets_MissileTurret

Boss4Form2Turrets_StatesHi:             ; $B8A6
        .hibytes Boss4Form2Turrets_UpdateShip, Boss4Form2Turrets_FanTurret
        .hibytes Boss4Form2Turrets_AimedTurret
        .hibytes Boss4Form2Turrets_MissileTurret

Boss4Form2Turrets_UpdateShip:           ; $B8AA
        LDA enemy_hp
        BEQ @arriving                   ; no hit points yet: still arriving
        INC enemy_state
        LDA enemy_state
        SEC
        SBC #$06                        ; a new heading every 6 frames
        BNE @fly
        STA enemy_state
        INC enemy_angle
        LDA enemy_angle
        ASL A                           ; weave: x = cos(2a), y = cos(8a) / 2
        LDY #$01
        JSR MulCosine
        LDA vec_x
        STA enemy_vx_frac
        LDA vec_x+1
        STA enemy_vx
        LDA enemy_angle
        ASL A
        ASL A
        ASL A
        LDY #$01
        JSR MulCosine
        LDA vec_x+1
        CMP #$80                        ; signed halving
        ROR A
        STA enemy_vy
        LDA vec_x
        ROR A
        STA enemy_vy_frac
@fly:
        JSR Boss4Form2Turrets_PlaceTurrets
        JSR Boss4Form2Turrets_CountDeadTurrets ; Y = turrets destroyed
        INC enemy_var
        LDA enemy_var
        AND Boss4Form2Turrets_FireMasks,Y ; the fewer turrets, the more often it fires
        CMP #$10                        ; then four pairs of beams, 4 frames apart
        BCS @no_beams
        AND #$03
        BNE @no_beams
        LDA #$08                        ; 8 pixels either side
        JSR Enemy_FireBeamPair
@no_beams:
        LDA enemy_flags+1               ; green gun: only when both front turrets are gone
        ORA enemy_flags+2
        BMI @scroll
        LDA enemy_var
        AND #$0F                        ; every 16 frames
        BNE @scroll
        LDA enemy_angle
        AND #$0F                        ; sweep the fan over 16 steps
        SEC
        SBC #$08                        ; -8..7 around straight down
        JSR Boss4Form2Turrets_FireFan
@scroll:
        LDA #$20                        ; y of the boss in its picture
        JMP Boss_ScrollBgToEnemy
@arriving:
        JSR Boss4Form2Turrets_PlaceTurrets
        LDA enemy_score                 ; enemy_score counts the approach down
        SEC
        SBC #$02                        ; 2 pixels a frame
        STA enemy_score
        BNE @exit
        STA scroll_effect               ; in place: switch effects and wall collision off
        LDY #$06                        ; ship and turrets get their hit points
@loop:
        LDA Boss4Form2Turrets_HitPoints,Y
        STA enemy_hp,Y
        LDA Boss4Form2Turrets_Scores,Y
        STA enemy_score,Y
        DEY
        BPL @loop
        STY solid_bg_on
        INY
        STY ship_hit_wall
        STY ship_probe+1
@exit:
        RTS

; Per number of destroyed turrets.
Boss4Form2Turrets_FireMasks:            ; $B950
        .byte $FF, $FF, $7F, $7F, $3F, $1F, $0F

Boss4Form2Turrets_Scores:               ; $B957
        .byte $25, $00, $00, $00, $00, $00, $00

Boss4Form2Turrets_HitPoints:            ; $B95E
        .byte $40, $40, $40, $40, $40, $40, $40

; no reader found: $B965-$B965
; An eighth entry; the boss has seven parts.
        .byte $40

Boss4Form2Turrets_FanTurret:            ; $B966
        LDA enemy_hp
        BEQ Boss4Form2Turrets_Return
        JSR Boss4Form2Turrets_AimTurret
        BNE @not_yet
        LDA enemy_angle,X
        JSR Boss4Form2Turrets_FireFan
@not_yet:
        JMP Enemy_FrameFromAngle

Boss4Form2Turrets_AimedTurret:          ; $B979
        LDA enemy_hp
        BEQ Boss4Form2Turrets_Return
        JSR Boss4Form2Turrets_AimTurret
        BNE @not_yet
        JSR Enemy_ShootForward
@not_yet:
        JMP Enemy_FrameFromAngle

Boss4Form2Turrets_Return:               ; $B989
        RTS

Boss4Form2Turrets_MissileTurret:        ; $B98A
        LDA enemy_hp
        BEQ Boss4Form2Turrets_Return
        JSR Boss4Form2Turrets_AimTurret
        BNE @not_yet
        LDA enemy_flags,X
        PHA
        ORA #$05                        ; the missile takes its palette and tiles from here
        STA enemy_flags,X
        LDA enemy_angle,X
        LDY #$04                        ; speed
        JSR Enemy_FireHomingMissile
        PLA
        STA enemy_flags,X
@not_yet:
        JMP Enemy_FrameFromAngle

; Turn to the player. Z set once every 64 frames: time to fire.
Boss4Form2Turrets_AimTurret:            ; $B9A9
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Enemy_TurnToPlayer
        INC enemy_var,X
        LDA enemy_var,X
        AND #$3F                        ; every 64 frames
        RTS

; Seven shots around angle A.
Boss4Form2Turrets_FireFan:              ; $B9B7
        STA fan_angle
        LDA #$07                        ; seven shots or none
        JSR FindFreeBullets
        BMI @no_slot
        LDA enemy_x,X
        STA gun_x
        LDA enemy_y,X
        STA gun_y
        TXA
        PHA
        LDX #$06                        ; 7 times
@loop:
        LDY slot_list+1,X
        LDA #OBJ_ACTIVE|OBJ_CHR3|OBJ_PAL3
        STA bullet_flags,Y
        LDA #$00
        STA bullet_type,Y
        STA bullet_frame,Y
        LDA gun_x
        STA bullet_x,Y
        LDA gun_y
        STA bullet_y,Y
        TYA
        PHA
        LDA fan_angle
        CLC
        ADC Boss4Form2Turrets_FanAngles,X
        LDY #$03                        ; speed 3
        JSR PolarToVector
        PLA
        TAY
        JSR Bullet_StoreVelocityY
        DEX
        BPL @loop
        PLA
        TAX
@no_slot:
        RTS

Boss4Form2Turrets_FanAngles:            ; $B9FF
        .byte $EE, $F4, $FA, $00, $06, $0C, $12

Boss4Form2Turrets_PlaceTurrets:         ; $BA06
        LDY #$05                        ; 6 times
@loop:
        LDA enemy_x
        CLC
        ADC Boss4Form2Turrets_MissileTurret_OffsetX,Y
        STA enemy_x+1,Y
        LDA enemy_hp
        BNE @attached
        LDA #$D7                        ; still arriving: park them below the screen
        BNE @store_y
@attached:
        LDA enemy_y
        CLC
        ADC Boss4Form2Turrets_MissileTurret_OffsetY,Y
@store_y:
        STA enemy_y+1,Y
        DEY
        BPL @loop
        RTS

Boss4Form2Turrets_MissileTurret_OffsetX: ; $BA29
        .byte $E0, $20, $30, $D0, $30, $D0

Boss4Form2Turrets_MissileTurret_OffsetY: ; $BA2F
        .byte $10, $10, $30, $30, $50, $50

Boss4Form2Turrets_CountDeadTurrets:     ; $BA35
        LDA #$00
        STA turrets_dead
        LDY #$05                        ; 6 times
@next_slot:
        LDA a:enemy_flags+1,Y
        BMI @next
        INC turrets_dead
@next:
        DEY
        BPL @next_slot
        LDY turrets_dead
        RTS
