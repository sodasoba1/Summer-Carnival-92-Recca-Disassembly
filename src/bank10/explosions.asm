; Explosions, debris and items
; bank 10, $93B1-$957F

; Type $73: throws further explosions.
ExplosionChain_Update:                  ; $93B1
        DEC enemy_anim,X                ; frames left
        BEQ Explosion_Free
        JSR FindFreeEnemy
        BMI Explosion_Return
        LDA #$01
        JSR RandomOffset
        LDA #ENEMY_EXPLOSION_BIG
        JMP Debris_PlaceEnemy

; Type $76: flash before Boss4Form1ClusterBomber appears.
TeleportFlash_Update:                   ; $93C5
        DEC enemy_anim,X
        BEQ Explosion_Free
        JSR FindFreeEnemy
        BMI Explosion_Return
        LDA #$01
        JSR RandomOffset
        LDA #ENEMY_EXPLOSION_LATE
        JMP Debris_PlaceEnemy

; Type $77: fires a bullet in Zanki Attack.
ExplosionLate_Update:                   ; $93D9
        TXA                             ; angle from the slot number and the random byte
        ASL A
        ASL A
        ASL A
        EOR random+1
        LDY #$06                        ; speed 6
        JSR Enemy_ShootAngle

; Type $70: small explosion.
ExplosionSmall_Update:                  ; $93E5
        LDA #$41                        ; frames 0-4, 2 ticks each
        JSR Enemy_AnimLoop
        BNE Explosion_Return

Explosion_Free:                         ; $93EC
        LSR enemy_flags,X               ; clears the active bit

Explosion_Shoot:                        ; $93EE
        JMP Zanki_RevengeShot

Explosion_Return:                       ; $93F1
        RTS

; Type $71: large explosion.
ExplosionBig_Update:                    ; $93F2
        LDA #$41                        ; frames 0-4, 2 ticks each
        JSR Enemy_AnimLoop
        BEQ Explosion_Free
        LDA enemy_anim,X                ; a revenge shot with every new frame, not only at the end
        BEQ Explosion_Shoot
        RTS

; Type $72: boss explosion; restarts the stage script.
ExplosionBoss_Update:                   ; $93FF
        INC enemy_anim,X
        BMI Explosion_Free              ; 128 frames
        LDA #$05                        ; six explosions per frame, as far as slots allow
        STA blast_count
@loop:
        JSR FindFreeEnemy
        BMI @no_slot
        LDA #$00
        JSR RandomOffset
        LDA #ENEMY_EXPLOSION_BIG
        JSR Debris_PlaceEnemy
        DEC blast_count
        BPL @loop
@no_slot:
        LDA enemy_anim,X
        CMP #64                         ; frame 64
        BNE @flash
        INC script_running              ; half way: the stage goes on
@flash:
        CMP #96                         ; frame 96
        BCS @exit
        AND #$03                        ; every 4th frame, white backdrop
        BNE @exit
        LDA #COLOR_WHITE
        STA palette
@exit:
        RTS

; Type $74: throws debris bullets.
ExplosionDebris_Update:                 ; $9432
        DEC enemy_anim,X
        BEQ Explosion_Free
        JSR Debris_SpawnBullet

; Bullet type $08 at a random offset.
Debris_SpawnBullet:                     ; $943A
        JSR FindFreeBullet
        BMI Explosion_Free
        LDA #$01
        JSR RandomOffset
        LDA vec_x
        CLC
        ADC enemy_x,X
        STA bullet_x,Y
        LDA #$00                        ; off the screen: leave it out
        ADC vec_x+1
        BNE @exit
        LDA vec_y
        CLC
        ADC enemy_y,X
        STA bullet_y,Y
        LDA #$00
        ADC vec_y+1
        BNE @exit
        STA bullet_frame,Y
        STA bullet_var,Y
        LDA enemy_flags,X
        ORA #OBJ_ACTIVE|ENEMY_SCROLLS|OBJ_STILL|OBJ_COARSE|OBJ_CHR3
        STA bullet_flags,Y
        LDA #BULLET_DEBRIS
        STA bullet_type,Y
@exit:
        RTS

; Type $75: tumbles away trailing explosions.
; Leaves an explosion behind in every frame: enemy_state is its type.
FallingWreck_Update:                    ; $9475
        DEC enemy_anim,X
        BEQ @done
        LDA enemy_angle,X
        CLC
        ADC enemy_var,X                 ; enemy_var = turn per frame
        STA enemy_angle,X
        LDY #$0C                        ; speed 12
        JSR Enemy_SetVelocity
        JSR FindFreeEnemy
        BMI @done
        LDA enemy_flags,X
        ORA #OBJ_STILL
        STA a:enemy_flags,Y
        LDA enemy_state,X
        STA enemy_type,Y
        LDA #$00
        STA enemy_frame,Y
        STA enemy_anim,Y
        STA enemy_hp,Y
        LDA enemy_x,X
        STA enemy_x,Y
        LDA enemy_y,X
        STA enemy_y,Y
        RTS
@done:
        LSR enemy_flags,X
        RTS

; Set enemy Y to explosion type A at a random offset from enemy X.
Debris_PlaceEnemy:                      ; $94B6
        STA enemy_type,Y
        LDA vec_x
        CLC
        ADC enemy_x,X
        STA enemy_x,Y
        LDA #$00
        ADC vec_x+1
        BNE @exit                       ; off the screen: leave the slot free
        LDA vec_y
        CLC
        ADC enemy_y,X
        STA enemy_y,Y
        LDA #$00
        ADC vec_y+1
        BNE @exit
        STA enemy_frame,Y
        STA enemy_anim,Y
        STA enemy_hp,Y
        LDA game_frame
        AND #$01                        ; palette 2 or 3 in turn
        ORA #$AE                        ; active, stays with the background, slot 3
        STA a:enemy_flags,Y
@exit:
        RTS

; A = $LD: step enemy_frame every D+1 frames up to L, then restart. Z set = last frame just
; reached.
;   In: X = enemy, A = $LD
;   Out: Z set when frame L was just reached
;   Changes: A
Enemy_AnimLoop:                         ; $94EA
        PHA
        LSR A
        LSR A
        LSR A
        LSR A
        STA last_frame                  ; upper digit: last frame
        PLA
        AND #$0F                        ; lower digit: ticks per frame
        SEC
        SBC enemy_anim,X
        BNE @wait
        STA enemy_anim,X
        LDA last_frame
        SEC
        SBC enemy_frame,X
        BNE @next_frame
        STA enemy_frame,X
        LDA #$01
        RTS
@next_frame:
        INC enemy_frame,X
        LDA enemy_frame,X
        CMP last_frame                  ; Z = last frame reached
        RTS
@wait:
        INC enemy_anim,X
        RTS

; A = $LD: step enemy_frame down to L every D+1 frames.
;   In: X = enemy, A = $LD
;   Out: Z set when frame L was just reached
;   Changes: A
Enemy_AnimBack:                         ; $9518
        PHA
        LSR A
        LSR A
        LSR A
        LSR A
        STA last_frame
        PLA
        AND #$0F                        ; lower digit: ticks per frame
        SEC
        SBC enemy_anim,X
        BNE @wait
        STA enemy_anim,X
        LDA enemy_frame,X
        BNE @previous_frame
        LDA #$01
        RTS
@previous_frame:
        DEC enemy_frame,X
        LDA enemy_frame,X
        CMP last_frame
        RTS
@wait:
        INC enemy_anim,X
        RTS

; Type $78: point item.
ItemPoints_Update:                      ; $9540
        LDA enemy_y,X                   ; lost off the bottom: the bonus chain starts again
        CMP #$D0                        ; row 208
        BCC ItemOneUp_Update
        LDA #$00
        STA ship_target
        STA enemy_flags,X
        RTS

; Type $79: option item. Also type $7A, ItemWeapon.
ItemOption_Update:                      ; $954F
        LDA game_frame                  ; next letter every 64 frames
        AND #$3F
        BNE @not_this_frame
        LDY game_mode
        LDA Item_AnimSettings,Y
        JSR Enemy_AnimLoop
@not_this_frame:
        JMP ItemOneUp_Update

; Last frame and delay per game_mode: all five letters, or only the first four.
Item_AnimSettings:                      ; $9560
        .byte $40

; no reader found: $9561-$9561
; game_mode is always even, so every second entry is never read.
        .byte $40
        .byte $30

; no reader found: $9563-$9563
; Odd game_mode, as above.
        .byte $30
        .byte $30

; no reader found: $9565-$9565
; Odd game_mode, as above.
        .byte $30
        .byte $40

; no reader found: $9567-$9567
; Odd game_mode, as above.
        .byte $40

; Type $7D: extra ship.
ItemOneUp_Update:                       ; $9568
        LDA enemy_x,X
        CMP enemy_var,X
        LDA #$10                        ; 1/16 pixel per frame toward the centre column
        BCS @go_left
        JMP Enemy_AccelRight
@go_left:
        JMP Enemy_AccelLeft

; Type $7B: "STAGE n" / "AREA n". Also type $7C, CompleteBanner. Also type $7E, StartBanner.
StageBanner_Update:                     ; $9578
        DEC enemy_var,X
        BNE @exit                       ; time is up
        LSR enemy_flags,X
@exit:
        RTS
