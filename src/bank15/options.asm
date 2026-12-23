; The two options
; bank 15, $F81C-$FA30

; Type 2: orbit the player and fire.
; ship_timer is the place on the circle around the player, ship_aux the direction it fires in.
Ship_UpdateOption:                      ; $F81C
        LDY option_type
        LDA Option_AimTable,Y
        STA ptr
        LDA Option_AimTableHi,Y
        STA ptr+1
        JSR JumpToPointer               ; sets both angles
        JSR Option_Fire
        LDA ship_aux,X                  ; nearest of 16 frames
        CLC
        ADC #$04                        ; half a frame
        AND #$7F                        ; one turn = 128
        LSR A
        LSR A
        LSR A
        STA ship_frame,X
        LDY #$14                        ; radius 20
        LDA ship_timer,X
        JSR PolarToVector
        LDA ship_y
        CLC
        ADC vec_y+1
        STA ship_y,X
        LDA ship_x
        CLC
        ADC vec_x+1
        BIT vec_x+1                     ; keep it on the screen when the circle crosses the edge
        BMI @left_of_player
        BCC @store_x
        LDA #$F8                        ; right edge
        BNE @store_x
@left_of_player:
        BCS @store_x
        LDA #$07                        ; left edge
@store_x:
        STA ship_x,X
        RTS

; no reader found: $F865-$F868
; +20 and -20, 0 and -1: probably x offsets of the options from before they circled the player.
        .byte $14, $EC, $00, $FF

; aiming per option_type, low bytes then high bytes.
Option_AimTable:                        ; $F869
        .lobytes OptionF_Aim, OptionB_Aim, OptionC_Aim, OptionR_Aim
        .lobytes OptionS_Aim

Option_AimTableHi:                      ; $F86E
        .hibytes OptionF_Aim, OptionB_Aim, OptionC_Aim, OptionR_Aim
        .hibytes OptionS_Aim

Option_Fire:                            ; $F873
        BIT game_pad_held               ; A held
        BPL @exit
        LDA game_frame                  ; every fourth frame
        AND #$03                        ; every 4 frames
        BNE @exit
        LDY Option_ShotSlots-1,X        ; two shot slots per option
        LDA a:shot_flags,Y
        BPL @inactive
        INY
        LDA a:shot_flags,Y
        BMI @exit
@inactive:
        LDA #OBJ_ACTIVE|OBJ_CHR3|OBJ_PAL3
        STA a:shot_flags,Y
        LDA #SHOT_OPTION
        STA shot_type,Y
        LDA #$00
        STA shot_frame,Y
        LDA ship_x,X
        STA shot_x,Y
        LDA ship_y,X
        STA shot_y,Y
        LDA ship_aux,X                  ; along its own direction
        JMP Shot_SetVelocity
@exit:
        RTS

Option_ShotSlots:                       ; $F8AD
        .byte $0C, $0E

; no reader found: $F8AF-$F8B0
; $40 and $C0, straight up twice: probably firing angles of the options.
        .byte $40, $C0

; Fixed.
; Both beside the player, firing forward.
OptionF_Aim:                            ; $F8B1
        LDA OptionF_Aim_Timer-1,X
        STA ship_timer,X
        LDA OptionF_Aim_Timer+1,X
        STA ship_aux,X
        RTS

OptionF_Aim_Timer:                      ; $F8BE
        .byte $1C, $64, $38, $48

; Fixed.
; Both behind the player, firing backward.
OptionB_Aim:                            ; $F8C2
        LDA OptionB_Aim_Timer-1,X
        STA ship_timer,X
        LDA OptionB_Aim_Timer+1,X
        STA ship_aux,X
        RTS

OptionB_Aim_Timer:                      ; $F8CF
        .byte $10, $70, $08, $78

; Turn opposite to the pad direction.
OptionC_Aim:                            ; $F8D3
        LDA game_pad_held
        AND #PAD_UP|PAD_DOWN|PAD_LEFT|PAD_RIGHT
        TAY
        LDA OptionC_AngleByPad,Y
        BMI @keep                       ; no direction pressed: keep the angle
        STA ship_aux,X
@keep:
        LDA ship_aux,X
        CLC
        ADC OptionC_BaseAngle-1,X
        ASL A                           ; times 2, so bit 7 tells the shorter way round
        STA wanted_angle
        LDA ship_timer,X
        ASL A
        SEC
        SBC wanted_angle
        BEQ @exit
        BPL @turn_back
        LDA #$04                        ; 4 steps per frame
        BNE @turn
@turn_back:
        LDA #$FC                        ; or back by 4
@turn:
        CLC
        ADC ship_timer,X
        STA ship_timer,X
@exit:
        RTS

OptionC_BaseAngle:                      ; $F903
        .byte $E0, $20

OptionC_AngleByPad:                     ; $F905
        .byte $FF, $60, $20, $FF, $40, $50, $30, $FF, $00, $70, $10, $FF

; Rotate.
OptionR_Aim:                            ; $F911
        CPX #$01                        ; option 1 moves both
        BNE @exit
        LDA ship_timer,X
        CLC
        ADC #$04                        ; 4 steps of 1/128 turn a frame
        STA ship_timer,X
        STA ship_aux,X
        EOR #$40                        ; the other one is opposite
        STA ship_timer+1,X
        STA ship_aux+1,X
@exit:
        RTS

; Aim at an enemy.
OptionS_Aim:                            ; $F92A
        LDA ship_aux,X
        CLC
        ADC OptionS_BaseAngle-1,X
        STA ship_timer,X
        LDY ship_target,X
        BMI @find_target
        LDA a:enemy_flags,Y
        BPL @find_target
        LDA enemy_hp,Y
        BMI @find_target
        BNE @steer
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
        LDA #$FF                        ; nobody there: turn back to straight ahead
        STA ship_target,X
        LDA ship_aux,X
        AND #$7F                        ; one turn = 128
        CMP #$40                        ; $40 = up
        BEQ @exit
        BCS @turn_back
        LDA #$04                        ; 4 steps per frame
        BNE @turn
@turn_back:
        LDA #$FC                        ; or back by 4
@turn:
        CLC
        ADC ship_aux,X
        STA ship_aux,X
        RTS
@target_found:
        TYA
        STA ship_target,X
        JSR NextEnemySlot
        STY homing_scan
        TAY
@steer:
        LDA ship_x,X
        STA aim_x
        LDA ship_y,X
        STA aim_y
        LDA ship_aux,X
        STA aim_angle
        JSR Homing_FindTurn
        ASL A                           ; 4 steps per frame
        ASL A
        CLC
        ADC ship_aux,X
        STA ship_aux,X
@exit:
        RTS

OptionS_BaseAngle:                      ; $F99E
        .byte $E0, $20

; Y = next enemy slot, wrapping.
NextEnemySlot:                          ; $F9A0
        INY
        CPY #$20                        ; past the last slot: start again
        BNE @exit
        LDY #$00
@exit:
        RTS

; Which way heading aim_angle should turn to approach enemy Y: A = -1, 0, 1.
;   In: aim_x, aim_y, aim_angle, Y = enemy
;   Out: A = -1, 0 or 1
;   Changes: Y
; Tries the headings A-2 and A+2 and takes the one that ends up closer.
Homing_FindTurn:                        ; $F9A8
        STX saved_slot
        LDA aim_angle
        JSR Homing_Distance
        LDA dist
        STA best_dist
        LDA dist+1
        STA best_dist+1
        LDA aim_angle                   ; try one side
        SEC
        SBC #$02                        ; 2 steps one way
        JSR Homing_Distance
        LDA dist+1
        CMP best_dist+1
        BNE @not_equal1
        LDA dist
        CMP best_dist
        BEQ @straight
@not_equal1:
        BCC @turn_down
        LDA aim_angle                   ; try the other side
        CLC
        ADC #$02                        ; 2 steps the other way
        JSR Homing_Distance
        LDA dist+1
        CMP best_dist+1
        BNE @not_equal2
        LDA dist
        CMP best_dist
        BEQ @straight
@not_equal2:
        BCC @turn_up
@straight:
        LDX saved_slot
        LDA #$00
        RTS
@turn_up:
        LDX saved_slot
        LDA #$01
        RTS
@turn_down:
        LDX saved_slot
        LDA #$FF                        ; -1: turn back
        RTS

; Squared distance to enemy Y from one step along heading A.
;   In: A = angle, aim_x, aim_y, Y = enemy
;   Out: dist
;   Changes: A, X
Homing_Distance:                        ; $F9F2
        JSR Heading_Offset
        LDA aim_x
        CLC
        ADC vec_x+1
        SEC
        SBC enemy_x,Y
        BCS @positive1
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive1:
        JSR Square
        LDA vec_x
        STA dist
        LDA vec_x+1
        STA dist+1
        LDA aim_y
        CLC
        ADC vec_y+1
        SEC
        SBC enemy_y,Y
        BCS @positive2
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@positive2:
        JSR Square
        CLC
        LDA dist
        ADC vec_x
        STA dist
        LDA dist+1
        ADC vec_x+1
        STA dist+1
        RTS
