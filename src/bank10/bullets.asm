; Enemy bullet behaviour
; bank 10, $9580-$9638

; Bullet type $00, $0B.
; Animation only: four frames of 4 ticks.
BulletBall_Update:                      ; $9580
        INC bullet_var,X
        LDA bullet_var,X
        LSR A
        LSR A
        AND #$03                        ; four frames
        STA bullet_frame,X
        RTS

; Bullet type $03.
; One link of the chain: waits bullet_var frames, so the links leave one after the other.
BulletWhipArms_Update:                  ; $958E
        DEC bullet_var,X
        BPL @exit
        LDA bullet_flags,X
        AND #<~OBJ_STILL
        STA bullet_flags,X
@exit:
        RTS

; Bullet type $05.
; The muzzle pictures (frames 0-3) disappear after a moment, the beam itself flies on.
BulletLaserBeamWide4_Update:            ; $959C
        LDA bullet_frame,X
        CMP #$04                        ; frames 4 and up: beam is open
        BCS @exit
        DEC bullet_var,X
        BNE @exit
        STA bullet_flags,X
@exit:
        RTS

; Bullet type $07.
; Link 0 leads and homes. The others (OBJ_STILL) repeat the path of the bullet before them;
; the unused speed fields hold its last positions, so each link is some frames behind.
BulletBeamBurst_Update:                 ; $95AC
        LDA bullet_flags,X
        AND #OBJ_STILL
        BEQ @lead
        LDA bullet_flags-1,X            ; leader gone?
        BPL @cut_loose
        LDA bullet_x_frac,X             ; position <- queue <- previous link
        STA bullet_x,X
        LDA bullet_vx,X
        STA bullet_x_frac,X
        LDA bullet_x-1,X
        STA bullet_vx,X
        LDA bullet_y_frac,X
        STA bullet_y,X
        LDA bullet_vy,X
        STA bullet_y_frac,X
        LDA bullet_y-1,X
        STA bullet_vy,X
        LDA bullet_vy_frac,X            ; the same for the angle
        STA bullet_var,X
        LDA bullet_vx_frac,X
        STA bullet_vy_frac,X
        LDA bullet_var-1,X
        STA bullet_vx_frac,X
        JMP @pick_frame
@cut_loose:
        LDA bullet_flags,X              ; fly on alone
        AND #<~OBJ_STILL
        STA bullet_flags,X
@lead:
        LDA a:enemy_flags               ; boss dead: no more homing
        BPL @straight
        LDA enemy_anim
        CMP #$03                        ; nor while it reappears
        BEQ @straight
        LDA #$02                        ; by 2 steps of 1/128 turn
        JSR Bullet_TurnToPlayer
@straight:
        LDA bullet_var,X
        LDY #$08                        ; speed 8
        JSR PolarToVector
        JSR Bullet_StoreVelocity
@pick_frame:
        LDA bullet_var,X
        CLC
        ADC #$02                        ; nearest of 16 pictures
        AND #$3F                        ; a beam looks the same after half a turn
        LSR A
        LSR A
        STA bullet_frame,X
        RTS

; Bullet type $08.
BulletDebris_Update:                    ; $9623
        LDA bullet_var,X
        CMP #$07                        ; 7 ticks
        BEQ @done
        LSR A
        STA bullet_frame,X
        INC bullet_var,X
        RTS
@done:
        LSR bullet_flags,X              ; clears the active bit
        JMP Zanki_RevengeShotFromBullet

; no reader found: $9638-$9638
; A second RTS after the jump.
        RTS
