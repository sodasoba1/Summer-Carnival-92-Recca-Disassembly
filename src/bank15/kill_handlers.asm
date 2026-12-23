; Shared kill handlers
; bank 15, $EA3C-$EB49

; Flag the next slot, then explode.
Kill_LinkedExplode:                     ; $EA3C
        LDA enemy_flags+1,X
        ORA #OBJ_COARSE
        STA enemy_flags+1,X
        JMP Kill_ExplodeCounted

; Expose or free the seven attached parts, then explode.
Kill_ReleaseGroup7:                     ; $EA45
        LDA enemy_frame,X
        CMP #FRAME_CHAIN_LINK
        BNE @arm
        TXA
        PHA
        LDY #7                          ; 7 times
@loop:
        JSR Kill_ReleasePart
        INX
        DEY
        BNE @loop
        PLA
        TAX
@arm:
        JMP Kill_Explode

; An arm that is off the screen just disappears; the others fly on and can be destroyed.
Kill_ReleasePart:                       ; $EA5C
        LDA enemy_flags+1,X
        AND #OBJ_COARSE
        BNE @hidden
        LDA enemy_flags+1,X
        AND #<~OBJ_STILL
        STA enemy_flags+1,X
        LDA #$01
        STA enemy_hp+1,X
        LDA #$21                        ; 20 points
        STA enemy_score+1,X
        RTS
@hidden:
        STA enemy_flags+1,X             ; A = OBJ_COARSE: active bit clear
        RTS

; Let the seven attached parts move with the background, then explode.
Kill_DetachGroup7:                      ; $EA76
        TXA
        PHA
        LDY #7                          ; 7 times
@next_slot:
        LDA enemy_flags+1,X
        ORA #ENEMY_SCROLLS
        STA enemy_flags+1,X
        INX
        DEY
        BNE @next_slot
        PLA
        TAX
        JMP Kill_ExplodeCounted

; Count for item drops, then small explosion.
Kill_ExplodeCounted:                    ; $EA89
        JSR Item_CountKill

; Small explosion (type $70).
;   In: X = enemy
;   Changes: A
Kill_Explode:                           ; $EA8C
        LDA #OBJ_ACTIVE|OBJ_STILL|OBJ_CHR3|OBJ_PAL3
        STA enemy_flags,X
        LDA #ENEMY_EXPLOSION_SMALL
        STA enemy_type,X
        LDA #$00
        STA enemy_frame,X
        STA enemy_anim,X
        STA enemy_hp,X
        LDA #SFX_EXPLOSION_SMALL
        STA a:snd_request_sfx
        RTS

; Count for item drops, then large explosion.
Kill_ExplodeBigCounted:                 ; $EAA6
        JSR Item_CountKill

; Large explosion (type $71).
;   In: X = enemy
;   Changes: A
Kill_ExplodeBig:                        ; $EAA9
        LDA #OBJ_ACTIVE|OBJ_STILL|OBJ_CHR3|OBJ_PAL2
        STA enemy_flags,X
        LDA #ENEMY_EXPLOSION_BIG
        STA enemy_type,X
        LDA #$00
        STA enemy_frame,X
        STA enemy_anim,X
        STA enemy_hp,X
        LDA #SFX_EXPLOSION_BIG
        STA a:snd_request_sfx
        RTS

; Boss explosion (type $72) in slot 0; clear music.
Kill_BossExplode:                       ; $EAC3
        LDA #OBJ_ACTIVE|OBJ_STILL|OBJ_CHR3|OBJ_PAL2
        STA enemy_flags
        LDA #ENEMY_EXPLOSION_BOSS
        STA enemy_type
        LDX #$00
        STX enemy_frame
        STX enemy_anim
        STX enemy_hp
        STX solid_bg_on
        LDA current_music
        CMP #MUSIC_TIME_WARNING
        BEQ @exit
        CMP #MUSIC_OVER
        BEQ @exit
        LDA #MUSIC_BOSS_CLEAR
        STA snd_request_music
@exit:
        RTS

; Explosion that spawns others (type $73).
Kill_ExplodeChain:                      ; $EAE9
        LDA #SFX_EXPLOSION_BIG
        STA a:snd_request_sfx
        JSR Item_CountKill
        LDA #OBJ_ACTIVE|OBJ_STILL|OBJ_CHR3|OBJ_PAL2
        STA enemy_flags,X
        LDA #ENEMY_EXPLOSION_CHAIN
        STA enemy_type,X
        LDA #$00
        STA enemy_frame,X
        STA enemy_hp,X
        LDA #$10                        ; frames it lasts
        STA enemy_anim,X
        RTS

; Fall away trailing explosions (type $75).
Kill_TumbleBig:                         ; $EB08
        LDA #SFX_EXPLOSION_BIG
        STA a:snd_request_sfx
        LDA #ENEMY_EXPLOSION_BIG
        STA enemy_state,X
        BNE Kill_StartTumble

; Same, smaller.
Kill_TumbleSmall:                       ; $EB14
        LDA #SFX_WRECK_SMALL
        STA a:snd_request_sfx
        LDA #ENEMY_EXPLOSION_SMALL

Kill_StartTumble:                       ; $EB1B
        STA enemy_state,X
        LDA game_frame
        LSR A
        LSR A
        AND #$01
        ORA #OBJ_ACTIVE|OBJ_CHR3|OBJ_PAL2
        STA enemy_flags,X
        LDA #ENEMY_FALLING_WRECK
        STA enemy_type,X
        LDA #$00
        STA enemy_frame,X
        STA enemy_hp,X
        LDA #$06                        ; frames it lasts
        STA enemy_anim,X
        TXA
        EOR game_frame
        ASL A
        ASL A
        ASL A
        STA enemy_var,X                 ; turn per frame
        TXA
        EOR random
        STA enemy_angle,X               ; first direction
