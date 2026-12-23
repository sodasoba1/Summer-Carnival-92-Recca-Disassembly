; Boss2Gunship
; bank 11, $AFF8-$B0A8

; Type $60: boss: green gunship; blast columns and homing missiles.
Boss2Gunship_Update:                    ; $AFF8
        JSR Boss_ScrollBgX
        LDY enemy_anim
        LDA Boss2Gunship_States,Y
        STA ptr
        LDA Boss2Gunship_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
Boss2Gunship_States:                    ; $B00B
        .lobytes Boss2Gunship_PickColumn, Boss2Gunship_MoveAndFire, Boss2Gunship_Rest

Boss2Gunship_StatesHi:                  ; $B00E
        .hibytes Boss2Gunship_PickColumn, Boss2Gunship_MoveAndFire, Boss2Gunship_Rest

Boss2Gunship_PickColumn:                ; $B011
        LDA random                      ; random column, 16 pixels apart
        AND #$F0                        ; 16-pixel column, middle
        ORA #$08                        ; 16-pixel column, middle
        STA enemy_var
        CMP enemy_x                     ; carry clear: the boss is right of it
        BEQ @exit
        INC enemy_anim
        BCC @go_left
        INC enemy_vx
        RTS
@go_left:
        DEC enemy_vx
@exit:
        RTS

Boss2Gunship_MoveAndFire:               ; $B02D
        LDA enemy_var
        CMP enemy_x
        BEQ @arrived                    ; there yet?
        JSR Boss2Gunship_FireBlasts
        LDA game_frame                  ; a homing missile every 8 frames on the way
        AND #$07
        BNE @not_this_frame
        LDY #$06                        ; speed
        JMP Enemy_FireHomingMissile
@arrived:
        LDA #$80                        ; rest for 128 frames
        STA enemy_var
        ASL A                           ; A = 0
        STA enemy_vx
        INC enemy_anim
@not_this_frame:
        RTS

Boss2Gunship_Rest:                      ; $B050
        DEC enemy_var
        BNE @exit
        LDA #$00
        STA enemy_anim
@exit:
        RTS

; One orb below each of the four guns, every second frame.
Boss2Gunship_FireBlasts:                ; $B05B
        LDA game_frame
        LSR A
        BCS @exit
        LDA #$04                        ; four shots or none
        JSR FindFreeBullets
        BMI @exit
        LDX #$04                        ; 4 times
@loop:
        LDY slot_list,X
        LDA enemy_x
        CLC
        ADC Boss2Gunship_BlastOffsetX-1,X ; guns are 48 pixels apart
        STA bullet_x,Y
        LDA #$00
        ADC Boss2Gunship_BlastOffsetXHi-1,X
        BNE @next                       ; skip a gun that is off the side
        LDA enemy_y
        CLC                             ; below the hull
        ADC #$40                        ; 64 lines down
        STA bullet_y,Y
        LDA #OBJ_ACTIVE|OBJ_COARSE|OBJ_CHR3|OBJ_PAL3
        STA bullet_flags,Y
        LDA #BULLET_GUNSHIP_BLAST
        STA bullet_type,Y
        STA bullet_vy,Y                 ; the type number doubles as the speed: 11 pixels down
        LDA #$00
        STA bullet_vx,Y
        STA bullet_frame,Y
        STA bullet_var,Y
@next:
        DEX
        BNE @loop
@exit:
        RTS

Boss2Gunship_BlastOffsetX:              ; $B0A1
        .byte $B8, $E8, $18, $48

Boss2Gunship_BlastOffsetXHi:            ; $B0A5
        .byte $FF, $FF, $00, $00
