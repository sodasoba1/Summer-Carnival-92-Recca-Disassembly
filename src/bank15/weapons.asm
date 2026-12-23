; Main weapons and the bomb
; bank 15, $F459-$F5A7

; Fire the main weapon, or charge and release the bomb.
; B fires while held. Without B the bomb charges, and the next press of B releases it.
Ship_UpdateFire:                        ; $F459
        BIT game_pad_pressed            ; B pressed: always fire
        BVS @fire
        BIT game_pad_held               ; B held: autofire
        BVC Ship_Charge
        INC ship_aux
        LDY main_weapon
        LDA ship_aux                    ; autofire: frames since the last shot
        CMP MainWeapon_Delay,Y
        BNE Ship_Charge_Return
@fire:
        ASL charge                      ; bit 7 = fully charged
        STX ship_aux
        STX charge
        BCS Bomb_Fire                   ; it was full: bomb instead of a shot
        LDY main_weapon
        LDA MainWeapon_FireTable,Y
        STA ptr
        LDA MainWeapon_FireTableHi,Y
        STA ptr+1
        JMP (ptr)

; Release the charged bomb ahead of the player.
Bomb_Fire:                              ; $F486
        LDY ship_x                      ; 88 pixels ahead of the ship
        STY bomb_x
        LDA ship_y
        SEC
        SBC #$58                        ; centre of the blast 88 pixels ahead
        BCS @in_range1
        LDA #$08                        ; near the top edge: row 8 at least
@in_range1:
        LSR A                           ; in tile rows
        LSR A
        LSR A
        CMP #$0C                        ; row 12 at most
        BCC @in_range2
        LDA #$0C                        ; row 12
@in_range2:
        STA bomb_row
        LDY #$78                        ; blast lasts 120 frames
        STY bomb_timer
        LDY #SFX_BOMB
        STY snd_request_sfx
        RTS

; Not firing. Charging also scores: 1 point a frame, 5 when full.
Ship_Charge:                            ; $F4A9
        LDA charge
        BPL @charging
        LDA #$00                        ; full: 5 points per frame
        STA score_digit
        LDA #$05                        ; 5 points
        JMP Score_Add
@charging:
        INC charge                      ; 1 point per frame while charging
        LDA #$00
        STA score_digit
        LDA #$01
        JMP Score_Add

Ship_Charge_Return:                     ; $F4C1
        RTS

; routine per main_weapon, low bytes then high bytes.
MainWeapon_FireTable:                   ; $F4C2
        .lobytes Vulcan_Fire, Laser_Fire, Beam_Fire, FiveWay_Fire
        .lobytes Homing_Fire

MainWeapon_FireTableHi:                 ; $F4C7
        .hibytes Vulcan_Fire, Laser_Fire, Beam_Fire, FiveWay_Fire
        .hibytes Homing_Fire

; frames between shots.
MainWeapon_Delay:                       ; $F4CC
        .byte $04, $06, $03, $05, $05

Vulcan_Fire:                            ; $F4D1
        LDY main_weapon_level
        LDA Vulcan_Count,Y              ; shots per level: 1, 3, 5
        JSR FindFreeShots
        BMI @no_slot
        LDY main_weapon_level
        LDX Vulcan_Count,Y
@loop:
        LDY slot_list,X
        LDA #OBJ_ACTIVE|OBJ_COARSE|OBJ_CHR3|OBJ_PAL3
        STA a:shot_flags,Y
        LDA #SHOT_VULCAN
        STA shot_type,Y
        LDA Vulcan_ShotFrames-1,X
        STA shot_frame,Y
        LDA ship_x
        STA shot_x,Y
        LDA ship_y
        STA shot_y,Y
        JSR Vulcan_Velocity
        LDA new_vx
        STA shot_vx,Y
        LDA new_vy
        STA shot_vy,Y
        DEX
        BNE @loop
        LDA #SFX_VULCAN
        STA a:snd_request_sfx
@no_slot:
        RTS

Vulcan_Count:                           ; $F514
        .byte $01, $03, $05

Vulcan_ShotFrames:                      ; $F517
        .byte $00, $01, $02, $03, $04

; Velocity of shot X in new_vx, new_vy. Level 0 has a single shot, straight ahead.
Vulcan_Velocity:                        ; $F51C
        LDA main_weapon_level
        BNE @spread
        LDA #$00
        STA new_vx
        LDA #$F6                        ; 10 pixels up
        STA new_vy
        RTS
@spread:
        LDA Vulcan_Vx-1,X
        STA new_vx
        LDA Vulcan_Vy,X
        STA new_vy
        RTS

Vulcan_Vx:                              ; $F534
        .byte $00, $02, $FE, $04

Vulcan_Vy:                              ; $F538
        .byte $FC, $F6, $F7, $F7, $F8, $F8

; Level 0: one beam that can turn. Level 1: three straight ones. Level 2: three that can turn.
Laser_Fire:                             ; $F53E
        LDA #$03                        ; always wants three free slots
        JSR FindFreeShots
        BMI @no_slot
        INC shot_alternate
        LDY main_weapon_level
        LDX Laser_Count,Y
@loop:
        LDY slot_list,X
        LDA #OBJ_ACTIVE|SHOT_PIERCES|OBJ_COARSE|OBJ_CHR3|OBJ_PAL2
        STA a:shot_flags,Y
        LDA #SHOT_LASER
        STA shot_type,Y
        JSR Laser_Frame
        STA shot_frame,Y
        JSR Laser_OffsetX
        CLC
        ADC ship_x
        STA shot_x,Y
        LDA ship_y
        SEC
        SBC #4                          ; 4 pixels ahead
        STA shot_y,Y
        LDA #$00
        STA shot_vx,Y
        STA shot_vy,Y
        TXA                             ; each segment waits 2 frames longer than the one before
        ASL A
        STA shot_var,Y
        DEX
        BNE @loop
        LDA #SFX_LASER
        STA a:snd_request_sfx
@no_slot:
        RTS

Laser_Count:                            ; $F587
        .byte $01, $03, $03

; Frames 0 and 1 may turn left or right, frame 4 only flies straight.
Laser_Frame:                            ; $F58A
        LDA main_weapon_level
        CMP #$02                        ; level 2: three lasers
        BNE @straight
        LDA shot_alternate
        AND #$01
        RTS
@straight:
        LDA #$04                        ; straight only
        RTS

; Two muzzles, used in turn, once there is more than one beam.
Laser_OffsetX:                          ; $F598
        LDA main_weapon_level
        BEQ @exit
        LDA shot_alternate
        AND #$01
        BNE @right_muzzle
        LDA #$F9                        ; 7 pixels to the left
        RTS
@right_muzzle:
        LDA #$07                        ; 7 pixels to the right
@exit:
        RTS
