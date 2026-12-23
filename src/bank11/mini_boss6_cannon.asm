; MiniBoss6Cannon
; bank 11, $B4A0-$B658

; Type $64: boss: magenta walker; small shots all round from its red eye, then four wide growing beams, then homing ships and darts.
MiniBoss6Cannon_Update:                 ; $B4A0
        JSR MiniBoss6Cannon_TurnAtSides
        JSR MiniBoss6Cannon_TurnAtHeights
        LDY enemy_anim
        LDA MiniBoss6Cannon_States,Y
        STA ptr
        LDA MiniBoss6Cannon_StatesHi,Y
        STA ptr+1
        JSR JumpToPointer
        LDA #$30                        ; y of the boss in its picture
        JMP Boss_ScrollBgToEnemy

; Patrols a box: x 64-192, y 48-128. Only the whole part of the speed changes: 0 with the
; fraction left as it is means forward, -1 backward.
MiniBoss6Cannon_TurnAtSides:            ; $B4BB
        LDA enemy_x
        CMP #$40                        ; x 64
        BEQ @go_right
        CMP #$C0                        ; x 192
        BNE @exit
        LDA #$FF                        ; left at speed 1
        BMI @store
@go_right:
        LDA #$00
@store:
        STA enemy_vx
@exit:
        RTS

MiniBoss6Cannon_TurnAtHeights:          ; $B4D0
        LDA enemy_y
        CMP #$30                        ; row 48
        BEQ @go_down
        CMP #$80                        ; row 128
        BNE @exit
        LDA #$FF                        ; up at speed 1
        BNE @store
@go_down:
        LDA #$00
@store:
        STA enemy_vy
@exit:
        RTS

; State handlers, low bytes then high bytes.
MiniBoss6Cannon_States:                 ; $B4E5
        .lobytes MiniBoss6Cannon_FireDarts, MiniBoss6Cannon_FireBeams, MiniBoss6Cannon_LaunchShips

MiniBoss6Cannon_StatesHi:               ; $B4E8
        .hibytes MiniBoss6Cannon_FireDarts, MiniBoss6Cannon_FireBeams, MiniBoss6Cannon_LaunchShips

MiniBoss6Cannon_FireDarts:              ; $B4EB
        LDA enemy_y
        CMP #$10                        ; not before it is on screen
        BCC @exit
        INC enemy_var
        BPL @still_firing               ; for 128 frames
        ASL enemy_var
        LDA enemy_flags
        ORA #OBJ_STILL                  ; stand still for the beams
        STA enemy_flags
        INC enemy_anim,X
        RTS
@still_firing:
        LDA enemy_var
        AND #$0F                        ; eight darts, all directions, every 16 frames
        BNE @exit
        LDA #$08                        ; eight shots or none
        JSR FindFreeBullets
        BMI @exit
        LDX #$08                        ; 8 times
@loop:
        LDY slot_list,X
        LDA #OBJ_ACTIVE|OBJ_COARSE
        STA bullet_flags,Y
        LDA enemy_x
        STA bullet_x,Y
        LDA enemy_y
        STA bullet_y,Y
        LDA #BULLET_SPREAD_DART
        STA bullet_type,Y
        LDA MiniBoss6Cannon_DartVx-1,X
        STA bullet_vx,Y
        LDA MiniBoss6Cannon_DartVy-1,X
        STA bullet_vy,Y
        LDA MiniBoss6Cannon_DartFrame-1,X
        STA bullet_frame,Y
        DEX
        BNE @loop
@exit:
        RTS

MiniBoss6Cannon_DartVy:                 ; $B542
        .byte $02, $01, $FF, $FE, $FE, $FF

MiniBoss6Cannon_DartVx:                 ; $B548
        .byte $01, $02, $02, $01, $FF, $FE, $FE, $FF

MiniBoss6Cannon_DartFrame:              ; $B550
        .byte $00, $01, $02, $03, $00, $01, $02, $03

; enemy_var runs through all 256 values; every 4th frame adds a segment to each beam.
MiniBoss6Cannon_FireBeams:              ; $B558
        INC enemy_var
        BEQ @done
        LDA enemy_var
        AND #$03                        ; every 4 frames
        BNE @exit
        STA beam_speed
        LDA #$04                        ; four beams or none
        JSR FindFreeBullets
        BMI @exit
        LDA enemy_var
        LSR A
        LSR A
        LSR A
        TAY
        LDA MiniBoss6Cannon_BeamFrames,Y ; frame: thin at first, wide, thin again at the end
        STA beam_frame
        CMP #$04                        ; frames 0-3 stay at the muzzle as a glow
        BCC @four_beams
        LDA #$0F                        ; the real beam moves 15 pixels a frame
        STA beam_speed
        LDA #SFX_BOSS_BEAM
        STA snd_request_sfx
        LDA enemy_y_frac                ; recoil: 1/16 pixel up
        SEC
        SBC #$10                        ; 1/16 pixel
        STA enemy_y_frac
        BCS @four_beams
        DEC enemy_y
@four_beams:
        LDX #$04                        ; 4 times
@loop:
        LDY slot_list,X
        LDA #OBJ_ACTIVE|BULLET_PIERCES|OBJ_COARSE
        STA bullet_flags,Y
        LDA #BULLET_LASER_BEAM_WIDE4
        STA bullet_type,Y
        LDA beam_frame
        STA bullet_frame,Y
        LDA enemy_x
        CLC
        ADC MiniBoss6Cannon_BeamOffsetX-1,X
        STA bullet_x,Y
        LDA enemy_y
        CLC
        ADC #$20                        ; below the hull
        STA bullet_y,Y
        LDA #$00
        STA bullet_vx,Y
        LDA beam_speed
        STA bullet_vy,Y
        LDA #$02                        ; ticks per frame of the beam
        STA bullet_var,Y
        DEX
        BNE @loop
@exit:
        RTS
@done:
        INC enemy_anim
        RTS

MiniBoss6Cannon_BeamOffsetX:            ; $B5D0
        .byte $DC, $F4, $0C, $24

MiniBoss6Cannon_BeamFrames:             ; $B5D4
        .byte $00, $00, $01, $01, $02, $02, $03, $03, $04, $04, $04, $04, $04, $04, $04, $04
        .byte $04, $04, $04, $04, $04, $04, $04, $04, $04, $05, $06, $07, $08, $09, $0A, $0B

MiniBoss6Cannon_LaunchShips:            ; $B5F4
        INC enemy_var
        LDA enemy_var
        SEC
        SBC #$50                        ; for 80 frames
        BNE @launch
        STA enemy_var
        STA enemy_anim
        LDA enemy_flags
        AND #<~OBJ_STILL                ; then patrol again
        STA enemy_flags
        RTS
@launch:
        AND #$0F                        ; eight ships every 16 frames
        BNE @exit
        LDA #$08                        ; eight ships or none
        JSR FindFreeEnemies
        BMI @exit
        LDX #$08                        ; 8 times
@loop:
        LDY slot_list,X
        LDA #OBJ_ACTIVE|OBJ_CHR1|OBJ_PAL1
        STA a:enemy_flags,Y
        LDA #ENEMY_SPREAD_HOMING_SHIPS
        STA enemy_type,Y
        LDA enemy_x
        STA enemy_x,Y
        LDA enemy_y
        STA enemy_y,Y
        LDA #$01
        STA enemy_hp,Y
        LSR A                           ; A = 0
        STA enemy_frame,Y
        STA enemy_anim,Y
        LDA #$04                        ; frames of straight flight
        STA enemy_var,Y
        LDA MiniBoss6Cannon_ShipAngles-1,X
        STA enemy_angle,Y
        LDA #$11                        ; 10 points
        STA enemy_score,Y
        DEX
        BNE @loop
@exit:
        RTS

; Thrown upward in a fan; they turn to the player afterwards.
MiniBoss6Cannon_ShipAngles:             ; $B651
        .byte $24, $2C, $34, $3C, $44, $4C, $54, $5C
