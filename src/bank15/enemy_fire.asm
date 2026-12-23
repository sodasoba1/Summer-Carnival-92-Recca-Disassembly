; Shared enemy fire and aiming
; bank 15, $EC36-$EDB1

; Zanki Attack: fire one bullet when an enemy dies.
Zanki_RevengeShot:                      ; $EC36
        LDA game_mode
        CMP #MODE_ZANKI
        BNE @exit
        TXA
        ASL A                           ; angle from the slot number and the random byte
        ASL A
        ASL A
        EOR random
        LDY #$04                        ; speed 4
        BNE Enemy_ShootAngle
@exit:
        RTS

; Same, from a bullet slot.
Zanki_RevengeShotFromBullet:            ; $EC48
        LDA game_mode
        CMP #MODE_ZANKI
        BNE @exit
        TXA
        ASL A
        ASL A
        ASL A
        EOR random
        LDY #$04                        ; speed 4
        JSR PolarToVector
        TYA
        PHA
        JSR FindFreeBullet
        BMI @no_slot
        JSR Bullet_StoreVelocityY
        JSR Bullet_InitFromBullet
@no_slot:
        PLA
        TAY
@exit:
        RTS

; One bullet at the player.
;   In: X = enemy
;   Changes: A; Y is kept
Enemy_ShootAimed:                       ; $EC6A
        LDA #$00
        JSR AimAtPlayer
        BNE Enemy_ShootVector
        RTS

; One bullet along enemy_angle at speed 3.
;   In: X = enemy, enemy_angle
;   Changes: A
Enemy_ShootForward:                     ; $EC72
        LDY #$03                        ; speed 3
        LDA enemy_angle,X

; One bullet at angle A, speed Y.
;   In: X = enemy, A = angle, Y = speed
;   Changes: A; Y is kept
Enemy_ShootAngle:                       ; $EC77
        JSR PolarToVector

; One bullet with the velocity in vec_x, vec_y.
;   In: X = enemy, vec_x, vec_y
;   Changes: A; Y is kept
Enemy_ShootVector:                      ; $EC7A
        TYA
        PHA
        LDA enemy_y,X                   ; no shots from below the ship's area
        CMP #$CE                        ; row 206
        BCS @done
        JSR FindFreeBullet
        BMI @done
        JSR Bullet_StoreVelocityY
        JSR Bullet_InitFromEnemy
@done:
        PLA
        TAY
        RTS

; vec_x, vec_y = velocity toward the player, scaled by A. Z set = same spot.
;   In: X = enemy, A = speed step (each step doubles the speed)
;   Out: vec_x, vec_y; Z set if the enemy is on top of the player
;   Changes: A
AimAtPlayer:                            ; $EC91
        STA doublings                   ; player minus enemy, as 16-bit values
        LDA ship_y
        SEC
        SBC enemy_y,X
        STA vec_y
        LDA #$00
        SBC #$00
        STA vec_y+1
        LDA ship_x
        SEC
        SBC enemy_x,X
        STA vec_x
        LDA #$00
        SBC #$00
        STA vec_x+1
        ORA vec_x
        ORA vec_y
        ORA vec_y+1
        BEQ @exit
@normalise:
        ASL vec_x                       ; double both until one leaves the range -1..+1 pixel
        ROL vec_x+1
        ASL vec_y
        ROL vec_y+1
        LDA vec_x+1
        SEC
        SBC #$01
        CMP #$FE                        ; -1..+1 becomes $FE, $FF, 0
        BCC @double
        LDA vec_y+1
        SEC
        SBC #$01
        CMP #$FE                        ; (doublings + 1) more doublings give the speed
        BCS @normalise
@double:
        ASL vec_x                       ; A + 1 more doublings set the speed
        ROL vec_x+1
        ASL vec_y
        ROL vec_y+1
        DEC doublings
        BPL @double
        LDA #$01
@exit:
        RTS

; vec_x, vec_y to the velocity of enemy X.
;   In: X = enemy, vec_x, vec_y
;   Changes: A
Enemy_StoreVelocity:                    ; $ECE2
        LDA vec_x
        STA enemy_vx_frac,X
        LDA vec_x+1
        STA enemy_vx,X
        LDA vec_y
        STA enemy_vy_frac,X
        LDA vec_y+1
        STA enemy_vy,X
        RTS

; vec_x, vec_y to the velocity of enemy Y.
;   In: Y = enemy, vec_x, vec_y
;   Changes: A
Enemy_StoreVelocityY:                   ; $ECF7
        LDA vec_x
        STA enemy_vx_frac,Y
        LDA vec_x+1
        STA enemy_vx,Y
        LDA vec_y
        STA enemy_vy_frac,Y
        LDA vec_y+1
        STA enemy_vy,Y
        RTS

; vec_x, vec_y to the velocity of bullet X.
;   In: X = bullet, vec_x, vec_y
;   Changes: A
Bullet_StoreVelocity:                   ; $ED0C
        LDA vec_x
        STA bullet_vx_frac,X
        LDA vec_x+1
        STA bullet_vx,X
        LDA vec_y
        STA bullet_vy_frac,X
        LDA vec_y+1
        STA bullet_vy,X
        RTS

; vec_x, vec_y to the velocity of bullet Y.
;   In: Y = bullet, vec_x, vec_y
;   Changes: A
Bullet_StoreVelocityY:                  ; $ED21
        LDA vec_x
        STA bullet_vx_frac,Y
        LDA vec_x+1
        STA bullet_vx,Y
        LDA vec_y
        STA bullet_vy_frac,Y
        LDA vec_y+1
        STA bullet_vy,Y
        RTS

; New bullet Y at bullet X.
Bullet_InitFromBullet:                  ; $ED36
        LDA bullet_x,X
        STA bullet_x,Y
        LDA bullet_y,X
        STA bullet_y,Y
        JMP Bullet_InitPlain

; New bullet Y at enemy X.
;   In: X = enemy, Y = bullet
;   Changes: A
Bullet_InitFromEnemy:                   ; $ED45
        LDA enemy_x,X
        STA bullet_x,Y
        LDA enemy_y,X
        STA bullet_y,Y

; New bullet Y: type 0, no fraction.
;   In: Y = bullet; position and velocity are set by the caller
;   Changes: A
Bullet_InitPlain:                       ; $ED51
        LDA #OBJ_ACTIVE|OBJ_CHR3|OBJ_PAL2
        STA bullet_flags,Y
        LDA #$00
        STA bullet_type,Y
        STA bullet_frame,Y
        STA bullet_x_frac,Y
        STA bullet_y_frac,Y
        STA bullet_var,Y
        RTS

; Begin a multi-step death.
Kill_StartSequence:                     ; $ED68
        LDA enemy_anim,X
        BNE @exit
        INC enemy_anim,X
        LDA enemy_flags,X               ; stay in place
        ORA #OBJ_STILL
        STA enemy_flags,X
        LDA #$07                        ; frame of the explosion start
        STA enemy_frame,X
        LDA #$00
        STA enemy_hp,X                  ; cannot be hit any more
@exit:
        RTS

; Call Enemies_KillAll0 from the stage script.
Script_KillAll0:                        ; $ED81
        LDX #MMC3_PRG_8000
        LDA #BANK_BACKGROUND
        JSR Bank_Set
        JSR Enemies_KillAllEntry0
        JMP Script_RestoreBanks

Script_KillAll1:                        ; $ED8E
        LDX #MMC3_PRG_8000
        LDA #BANK_BACKGROUND
        JSR Bank_Set
        JSR Enemies_KillAllEntry1
        JMP Script_RestoreBanks

Script_KillAll2:                        ; $ED9B
        LDX #MMC3_PRG_8000
        LDA #BANK_BACKGROUND
        JSR Bank_Set
        JSR Enemies_KillAllEntry2

; Back to PRG bank 8.
Script_RestoreBanks:                    ; $EDA5
        LDX #MMC3_PRG_8000
        LDA #BANK_SCRIPT
        JSR Bank_Set
        INX
        LDA #$08                        ; and the same bank at $A000
        JMP Bank_Set
