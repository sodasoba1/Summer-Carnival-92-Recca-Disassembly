; Shot behaviour
; bank 15, $F5A8-$F81B

; Fly straight; turn sideways when level with an enemy.
; shot_var counts the wait at the muzzle; frames 0-1 are still looking for a turn.
ShotLaser_Update:                       ; $F5A8
        JSR Shot_QueueProbe
        LDA shot_var,X                  ; still waiting at the muzzle?
        BPL @wait
        LDY shot_frame,X
        CPY #$02                        ; turned already, or a straight beam
        BCS @exit
        LDA #$00
        STA tmp_34
        LDY #$1F                        ; 32 times
@next_slot:
        LDA a:enemy_flags,Y
        BPL @next
        LDA enemy_hp,Y                  ; only enemies that can be hit
        BMI @next
        BEQ @next
        LDA shot_y,X
        SEC
        SBC enemy_y,Y
        BMI @next                       ; enemy is below
        STA dy
        LDA shot_frame,X                ; frame 0 looks left, frame 1 right
        BNE @look_right
        LDA shot_x,X
        SEC
        SBC enemy_x,Y
        BNE @compare
@look_right:
        LDA enemy_x,Y
        SEC
        SBC shot_x,X
@compare:
        BCC @next
        SBC dy                          ; the same distance sideways as up...
        CMP #$F8                        ; ...within 8 pixels: turn now, 45 degrees
        BCS @turn
@next:
        DEY
        BPL @next_slot
@exit:
        RTS
@turn:
        LDY shot_frame,X
        LDA Laser_TurnVx,Y
        STA shot_vx,X
        INC shot_frame,X
        INC shot_frame,X
        LDA #$FA                        ; 6 pixels up and 6 sideways
        STA shot_vy,X
        RTS
@wait:
        DEC shot_var,X                  ; straight again
        BPL @exit
        LDA #$F8                        ; 8 pixels up
        STA shot_vy,X
        RTS

Laser_TurnVx:                           ; $F615
        .byte $FA, $06

; Uses only shots 0-7, one per volley.
Homing_Fire:                            ; $F617
        LDY #$07                        ; 8 times
@next_slot:
        LDA a:shot_flags,Y
        BPL @inactive
        DEY
        BPL @next_slot
        RTS
@inactive:
        LDA #OBJ_ACTIVE|OBJ_CHR3|OBJ_PAL2
        STA a:shot_flags,Y
        LDA ship_x
        STA shot_x,Y
        LDA ship_y
        STA shot_y,Y
        LDA main_weapon_level
        CMP #$02                        ; level 2 has its own picture
        BNE @in_range
        LDA #$03                        ; picture of level 2
@in_range:
        STA shot_frame,Y
        LDA #$00
        STA shot_vx,Y
        STA shot_vx_frac,Y
        STA shot_vy_frac,Y
        LDA #$F8                        ; start upward, 8 pixels a frame
        STA shot_vy,Y
        LDA #SHOT_HOMING
        STA shot_type,Y
        LDA #$C0                        ; no target yet; as an angle, $C0 is straight up
        STA shot_var,Y
        STA shot_angle,Y
        LDA #SFX_HOMING
        STA a:snd_request_sfx
        RTS

; Homing shot.
; Steers toward shot_var, an enemy slot; takes the next enemy in turn when that one is gone.
ShotHoming_Update:                      ; $F661
        JSR Shot_QueueProbe
        LDY shot_var,X                  ; bit 7: no target
        BMI @find_target
        LDA a:enemy_flags,Y
        BMI @steer
@find_target:
        LDY homing_scan
@next_slot:
        LDA a:enemy_flags,Y
        BPL @inactive
        LDA enemy_hp,Y
        BMI @inactive
        BNE @target_found
@inactive:
        JSR NextEnemySlot
        CPY homing_scan
        BNE @next_slot
        RTS
@target_found:
        TYA                             ; new target
        STA shot_var,X
        JSR NextEnemySlot
        STY homing_scan
        TAY
@steer:
        LDA shot_x,X
        STA aim_x
        LDA shot_y,X
        STA aim_y
        LDA shot_angle,X
        STA aim_angle
        JSR Homing_FindTurn
        STA turn
        LDY main_weapon_level
        LDA Homing_ExtraTurn,Y          ; stronger levels turn faster
        BEQ @add_turn
        TAY
        LDA turn
@multiply:
        CLC
        ADC turn
        DEY
        BNE @multiply
        STA turn
@add_turn:
        LDA shot_angle,X
        CLC
        ADC turn
        STA shot_angle,X
        TXA
        TAY
        LDA shot_angle,X
        JMP Shot_SetVelocity            ; speed is in Shot_SetVelocity

; no reader found: $F6C5-$F6C5
; A second RTS after the jump.
        RTS

Homing_ExtraTurn:                       ; $F6C6
        .byte $00, $01, $04

; Two, three or four beams by level, 12 pixels up a frame.
Beam_Fire:                              ; $F6C9
        LDY main_weapon_level
        LDA Beam_Count,Y
        JSR FindFreeShots
        BMI @no_slot
        LDY main_weapon_level
        LDX Beam_Count,Y
@loop:
        LDY slot_list,X
        LDA #OBJ_ACTIVE|OBJ_COARSE|OBJ_CHR3|OBJ_PAL3
        STA a:shot_flags,Y
        LDA #SHOT_BEAM
        STA shot_type,Y
        LDA #$00
        STA shot_frame,Y
        STA shot_vx,Y
        LDA #$F4                        ; up at speed 12
        STA shot_vy,Y
        JSR Beam_Offsets
        LDA ship_x
        CLC
        ADC offset_x
        STA shot_x,Y
        LDA ship_y
        CLC
        ADC offset_y
        STA shot_y,Y
        DEX
        BNE @loop
        LDA #SFX_BEAM
        STA a:snd_request_sfx
@no_slot:
        RTS

Beam_Count:                             ; $F70F
        .byte $02, $03, $04

; Muzzle of beam X. Level 1 has its own table.
Beam_Offsets:                           ; $F712
        LDA main_weapon_level
        CMP #$01
        BEQ @level1
        LDA Beam_OffsetX-1,X
        STA offset_x
        LDA Beam_OffsetY,X
        STA offset_y
        RTS
@level1:
        LDA Beam_OffsetX1,X
        STA offset_x
        LDA Beam_OffsetY+1,X
        STA offset_y
        RTS

Beam_OffsetX:                           ; $F72E
        .byte $F8, $08, $F0

Beam_OffsetY:                           ; $F731
        .byte $10, $00, $00, $0C

Beam_OffsetX1:                          ; $F735
        .byte $0C, $00, $F4, $0C

; Three, four or five shots; the last ones go backward.
FiveWay_Fire:                           ; $F739
        LDY main_weapon_level
        LDA FiveWay_Count,Y
        JSR FindFreeShots
        BMI @no_slot
        LDY main_weapon_level
        LDX FiveWay_Count,Y
@loop:
        LDY slot_list,X
        LDA #OBJ_ACTIVE|OBJ_COARSE|OBJ_CHR3|OBJ_PAL3
        STA a:shot_flags,Y
        LDA #SHOT_FIVE_WAY
        STA shot_type,Y
        JSR FiveWay_Setup
        STA shot_frame,Y
        LDA ship_x
        STA shot_x,Y
        LDA ship_y
        STA shot_y,Y
        DEX
        BNE @loop
        LDA #SFX_FIVE_WAY
        STA a:snd_request_sfx
@no_slot:
        RTS

FiveWay_Count:                          ; $F76F
        .byte $03, $04, $05

; Velocity and frame of shot X. Level 1 has its own tables.
FiveWay_Setup:                          ; $F772
        LDA main_weapon_level
        CMP #$01
        BEQ @level1
        LDA FiveWay_Vx,X
        STA shot_vx,Y
        LDA FiveWay_Vy,X
        STA shot_vy,Y
        LDA FiveWay_ShotFrames-1,X
        RTS
@level1:
        LDA FiveWay_Vx1,X
        STA shot_vx,Y
        LDA FiveWay_Vy1,X
        STA shot_vy,Y
        LDA FiveWay_ShotFrames1,X
        RTS

FiveWay_ShotFrames:                     ; $F798
        .byte $00, $02, $03, $04

FiveWay_Vx:                             ; $F79C
        .byte $05, $00, $FB, $05, $FB

FiveWay_Vy:                             ; $F7A1
        .byte $05, $F7, $F9, $F9, $07

FiveWay_ShotFrames1:                    ; $F7A6
        .byte $07, $00, $02, $03

FiveWay_Vx1:                            ; $F7AA
        .byte $01, $00, $FB, $05

FiveWay_Vy1:                            ; $F7AE
        .byte $00, $F7, $F9, $F9, $09

; Hit spark: four frames, then free.
ShotSpark_Update:                       ; $F7B3
        LDA shot_flags,X                ; stay in place, use the spark tiles
        ORA #OBJ_STILL|OBJ_CHR3
        STA shot_flags,X
        INC shot_frame,X
        LDA shot_frame,X
        CMP #$04                        ; four frames
        BNE @exit
        STA shot_flags,X
@exit:
        RTS

; Queue the background probe under shot X. Update handler for plain shots.
Shot_QueueProbe:                        ; $F7C6
        LDA shot_x,X
        STA probe_x
        LDA shot_y,X
        STA probe_y
        JSR Probe_Address
        LDA probe_x
        STA shot_probe_lo,X
        LDA probe_y
        STA shot_probe_hi,X
        RTS

; PPU address of the tile at probe_x, probe_y; 0 when solid_bg_on is clear.
;   In: probe_x, probe_y
;   Out: probe_x/probe_y = PPU address low/high; high 0 = off
;   Changes: A, Y
Probe_Address:                          ; $F7DC
        LDA solid_bg_on                 ; only when the map has solid parts
        BEQ @off
        LDA probe_x
        CLC
        ADC scroll_x                    ; the screen scroll and nametable bit give the tile column
        TAY
        LDA #$00
        ADC ppuctrl_shadow
        LSR A
        BCS @no_tile                    ; other name table: nothing solid there
        TYA
        LSR A
        LSR A
        LSR A
        STA probe_x
        LDA probe_y                     ; high byte of $20xx / 4
        LDY #$08                        ; becomes $20 after two shifts
        STY probe_y
        CLC
        ADC scroll_y
        BCS @wrap                       ; wrap at 240 lines
        CMP #$F0                        ; 240 lines
        BCC @row
@wrap:
        SBC #$F0                        ; 240 lines
        CMP #$F0                        ; 240 lines
        BCC @row
        SBC #$F0                        ; 240 lines
@row:
        AND #$F8                        ; row * 32
        ASL A
        ROL probe_y
        ASL A
        ROL probe_y
        ORA probe_x
        STA probe_x
@off:
        RTS
@no_tile:
        LDA #$00
        STA probe_y
        RTS
