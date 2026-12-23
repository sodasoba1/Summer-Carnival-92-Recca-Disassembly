; Enemy shots
; bank 10, $9191-$93B0

; enemy_angle += A; shoot along it when it is a multiple of 4.
Enemy_TurnAndShoot:                     ; $9191
        CLC
        ADC enemy_angle,X
        STA enemy_angle,X
        AND #$03                        ; every 4 frames
        BNE @exit
        JMP Enemy_ShootForward
@exit:
        RTS

; Three-way shot aimed at the player.
; v = aimed velocity. The outer shots get v/4 plus and minus v turned by 90 degrees.
Enemy_ShootAimed3:                      ; $91A0
        LDA #$03                        ; three shots or none
        JSR FindFreeBullets
        BMI @no_slot
        LDA #$00
        JSR AimAtPlayer
        BEQ @no_slot                    ; right on top of the player
        LDA vec_x                       ; keep the full vector
        STA side_x
        LDA vec_x+1
        STA side_x+1
        LDA vec_y
        STA side_y
        LDA vec_y+1
        STA slot_list
        JSR Halve_Vector                ; quarter of it
        JSR Halve_Vector
        LDY slot_list+1                 ; middle shot
        JSR Bullet_StoreVelocityY
        JSR Bullet_InitFromEnemy
        LDY slot_list+2                 ; one side: (x/4 + y, y/4 - x)
        LDA vec_x
        CLC
        ADC side_y
        STA bullet_vx_frac,Y
        LDA vec_x+1
        ADC slot_list
        STA bullet_vx,Y
        LDA vec_y
        SEC
        SBC side_x
        STA bullet_vy_frac,Y
        LDA vec_y+1
        SBC side_x+1
        STA bullet_vy,Y
        JSR Bullet_InitFromEnemy
        LDY slot_list+3                 ; other side: (x/4 - y, y/4 + x)
        LDA vec_x
        SEC
        SBC side_y
        STA bullet_vx_frac,Y
        LDA vec_x+1
        SBC slot_list
        STA bullet_vx,Y
        LDA vec_y
        CLC
        ADC side_x
        STA bullet_vy_frac,Y
        LDA vec_y+1
        ADC side_x+1
        STA bullet_vy,Y
        JSR Bullet_InitFromEnemy
@no_slot:
        RTS

; Halve the two signed 16-bit values side_x and side_y (its high byte is slot_list).
Halve_Vector:                           ; $9213
        LDA side_x+1
        CMP #$80                        ; carry = sign, so the shift keeps it
        ROR side_x+1
        ROR side_x
        LDA slot_list
        CMP #$80                        ; carry = sign, so the shift keeps it
        ROR slot_list
        ROR side_y
        RTS

; Bullet type $04 straight down.
Enemy_FireBeam:                         ; $9224
        JSR FindFreeBullet
        BMI @no_slot
        LDA #OBJ_ACTIVE|BULLET_PIERCES|OBJ_COARSE|OBJ_CHR3|OBJ_PAL3
        STA bullet_flags,Y
        LDA #BULLET_BEAM
        STA bullet_type,Y
        LDA #$00
        STA bullet_frame,Y
        STA bullet_vx,Y
        LDA #$08                        ; 8 pixels per frame
        STA bullet_vy,Y
        LDA enemy_y,X
        CLC
        ADC #$10                        ; below the ship
        STA bullet_y,Y
        LDA enemy_x,X
        STA bullet_x,Y
@no_slot:
        RTS

; Bullet type $0C straight down.
Enemy_FireLaserBeamWide:                ; $9250
        JSR FindFreeBullet
        BMI @no_slot
        LDA #OBJ_ACTIVE|BULLET_PIERCES|OBJ_COARSE|OBJ_CHR3|OBJ_PAL2
        STA bullet_flags,Y
        LDA #BULLET_LASER_BEAM_WIDE
        STA bullet_type,Y
        LDA #$00
        STA bullet_frame,Y
        STA bullet_vx,Y
        LDA #$08                        ; down at speed 8
        STA bullet_vy,Y
        CLC
        ADC enemy_y,X
        CLC
        ADC #$10                        ; below the ship
        STA bullet_y,Y
        LDA enemy_x,X
        STA bullet_x,Y
@no_slot:
        RTS

; Bullet type $0D straight down.
Enemy_FirePulseBeamBlue:                ; $927D
        JSR FindFreeBullet
        BMI @no_slot
        LDA #OBJ_ACTIVE|BULLET_PIERCES|OBJ_COARSE|OBJ_CHR3|OBJ_PAL2
        STA bullet_flags,Y
        LDA #BULLET_PULSE_BEAM_BLUE
        STA bullet_type,Y
        LDA #$00
        STA bullet_frame,Y
        STA bullet_vx,Y
        LDA #$08                        ; down at speed 8
        STA bullet_vy,Y
        CLC
        ADC enemy_y,X
        STA bullet_y,Y
        LDA enemy_x,X
        STA bullet_x,Y
@no_slot:
        RTS

; Bullet type $0E straight down.
Enemy_FirePulseBeamRed:                 ; $92A7
        JSR FindFreeBullet
        BMI @no_slot
        LDA #OBJ_ACTIVE|BULLET_PIERCES|OBJ_COARSE|OBJ_CHR3|OBJ_PAL3
        STA bullet_flags,Y
        LDA #BULLET_PULSE_BEAM_RED
        STA bullet_type,Y
        LDA #$00
        STA bullet_frame,Y
        STA bullet_vx,Y
        LDA #$08                        ; down at speed 8
        STA bullet_vy,Y
        CLC
        ADC enemy_y,X
        STA bullet_y,Y
        LDA enemy_x,X
        STA bullet_x,Y
@no_slot:
        RTS

; Bullet type $0F straight down.
Enemy_FireTwistBeam:                    ; $92D1
        JSR FindFreeBullet
        BMI @no_slot
        LDA #OBJ_ACTIVE|BULLET_PIERCES|OBJ_COARSE|OBJ_CHR3|OBJ_PAL2
        STA bullet_flags,Y
        LDA #BULLET_TWIST_BEAM
        STA bullet_type,Y
        LDA #$00
        STA bullet_frame,Y
        STA bullet_vx,Y
        LDA #$08                        ; down at speed 8
        STA bullet_vy,Y
        CLC
        ADC enemy_y,X
        STA bullet_y,Y
        LDA enemy_x,X
        STA bullet_x,Y
@no_slot:
        RTS

; Eight linked bullets (type $03) along angle A at speed Y.
;   In: X = enemy, A = angle, Y = speed
;   Changes: A, Y
Enemy_FireWhipArms:                     ; $92FB
        STA link_angle
        LDA #$08                        ; eight links
        JSR FindFreeBullets
        BMI @no_slot
        LDY #$0E                        ; speed 14
        LDA link_angle
        JSR PolarToVector
        LDA enemy_x,X
        STA link_x
        LDA enemy_y,X
        STA link_y
        LDA link_angle
        CLC
        ADC #$02                        ; nearest of 16 pictures for a half turn
        AND #$3F                        ; half a turn: a link is symmetrical
        LSR A
        LSR A
        STA link_frame
        TAY
        LDA enemy_flags,X
        AND #<~(ENEMY_SCROLLS|OBJ_STILL|OBJ_COARSE)
        ORA LinkAngle_BeamFrames,Y
        STA link_flags
        TXA
        PHA
        LDX #$07                        ; 8 times
@loop:
        LDY slot_list+1,X
        LDA link_flags
        STA bullet_flags,Y
        LDA #BULLET_WHIP_ARMS
        STA bullet_type,Y
        LDA link_frame
        STA bullet_frame,Y
        LDA link_x
        STA bullet_x,Y
        LDA link_y
        STA bullet_y,Y
        JSR Bullet_StoreVelocityY
        TXA                             ; link number = frames to wait
        STA bullet_var,Y
        DEX
        BPL @loop
        PLA
        TAX
@no_slot:
        RTS

LinkAngle_BeamFrames:                   ; $9356
        .byte $EC, $E0, $E0, $E0, $EC, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $EC, $E0, $E0, $E0

; Two type $06 bullets, A pixels either side.
;   In: X = enemy, A = half the gap
;   Changes: A, Y
Enemy_FireBeamPair:                     ; $9366
        STA half_gap
        LDA #$02                        ; two shots or none
        JSR FindFreeBullets
        BMI @no_slot
        LDA enemy_x,X
        CLC
        ADC half_gap
        STA pair_x
        LDA enemy_x,X
        SEC
        SBC half_gap
        STA pair_x+1
        LDA enemy_y,X
        STA pair_y
        TXA
        PHA
        LDX #$01
@loop:
        LDY slot_list+1,X
        LDA #OBJ_ACTIVE|BULLET_PIERCES|OBJ_COARSE|OBJ_CHR3|OBJ_PAL2
        STA bullet_flags,Y
        LDA #BULLET_PAIR_BEAM
        STA bullet_type,Y
        LDA #$00
        STA bullet_frame,Y
        STA bullet_vx,Y
        LDA #$08                        ; down at speed 8
        STA bullet_vy,Y
        LDA pair_x,X
        STA bullet_x,Y
        LDA pair_y
        STA bullet_y,Y
        DEX
        BPL @loop
        PLA
        TAX
@no_slot:
        RTS
