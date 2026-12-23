; Script commands that create enemies and bosses, with their records
; bank 8, $87DB-$94C6

; Script command $00: one enemy per mask bit.
Cmd_Spawn_Turret:                       ; $87DB
        LDA #<Turret_Record
        STA record
        LDA #>Turret_Record
        STA record+1
        JMP SpawnColumns

Turret_Record:                          ; $87E6
        spawn_record $0E, {$30,$00,$05}, PLACE_MAP_EDGE, OBJ_ACTIVE|ENEMY_SCROLLS|OBJ_STILL, ENEMY_TURRET, 0, 0, $00, $60, 1, $12

; Script command $01: one enemy per mask bit.
Cmd_Spawn_SweepSpinner:                 ; $87F3
        LDA #<SweepSpinner_Record
        STA record
        LDA #>SweepSpinner_Record
        STA record+1
        JMP SpawnColumns

SweepSpinner_Record:                    ; $87FE
        spawn_record $0D, {$32,$13,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_SWEEP_SPINNER, 0, 2, $00, $00, 1, $13

; Script command $02: one enemy per mask bit.
Cmd_Spawn_Rebounder:                    ; $880B
        LDA #<Rebounder_Record
        STA record
        LDA #>Rebounder_Record
        STA record+1
        JMP SpawnColumns

Rebounder_Record:                       ; $8816
        spawn_record $15, {$30,$00,$05}, PLACE_TOP, OBJ_ACTIVE, ENEMY_REBOUNDER, 0, 3, $00, $00, 1, $42

; Script command $03: one enemy per mask bit.
Cmd_Spawn_ItemCarrier:                  ; $8823
        LDA #<ItemCarrier_Record
        STA record
        LDA #>ItemCarrier_Record
        STA record+1
        JMP SpawnColumns

ItemCarrier_Record:                     ; $882E
        spawn_record $0B, {$30,$00,$02}, PLACE_MAP_EDGE, OBJ_ACTIVE|ENEMY_SCROLLS|OBJ_STILL, ENEMY_ITEM_CARRIER, 0, 0, $00, $00, 3, $32

; Script command $04: one enemy per mask bit.
Cmd_Spawn_SpiralShooter:                ; $883B
        LDA #<SpiralShooter_Record
        STA record
        LDA #>SpiralShooter_Record
        STA record+1
        JMP SpawnColumns

SpiralShooter_Record:                   ; $8846
        spawn_record $10, {$30,$26,$05}, PLACE_MAP_EDGE, OBJ_ACTIVE, ENEMY_SPIRAL_SHOOTER, 0, 4, $00, $00, 1, $12

; Script command $05: one enemy per mask bit.
Cmd_Spawn_SlalomDropper:                ; $8853
        LDA #<SlalomDropper_Record
        STA record
        LDA #>SlalomDropper_Record
        STA record+1
        JMP SpawnColumns

SlalomDropper_Record:                   ; $885E
        spawn_record $0B, {$30,$05,$09}, PLACE_TOP, OBJ_ACTIVE, ENEMY_SLALOM_DROPPER, 4, 2, $00, $00, 1, $12

; Script command $06: one enemy per mask bit.
Cmd_Spawn_DropGunner:                   ; $886B
        LDA #<DropGunner_Record
        STA record
        LDA #>DropGunner_Record
        STA record+1
        JMP SpawnColumns

DropGunner_Record:                      ; $8876
        spawn_record $06, {$30,$00,$05}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_DROP_GUNNER, 0, 3, $00, $00, 1, $33

; Script command $07: one enemy per mask bit.
Cmd_Spawn_BombSprayer:                  ; $8883
        LDA #<BombSprayer_Record
        STA record
        LDA #>BombSprayer_Record
        STA record+1
        JMP SpawnColumns

BombSprayer_Record:                     ; $888E
        spawn_record $12, {$30,$25,$05}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_BOMB_SPRAYER, 0, 2, $00, $00, 0, $14

; Script command $08: one enemy per mask bit.
Cmd_Spawn_HeavyRocketer:                ; $889B
        LDA #<HeavyRocketer_Record
        STA record
        LDA #>HeavyRocketer_Record
        STA record+1
        JMP SpawnColumns

HeavyRocketer_Record:                   ; $88A6
        spawn_record $1B, {$30,$05,$09}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_HEAVY_ROCKETER, 0, 1, $00, $20, 10, $14

; Script command $09: one enemy per mask bit.
Cmd_Spawn_DiveSideSweeper:              ; $88B3
        LDA #<DiveSideSweeper_Record
        STA record
        LDA #>DiveSideSweeper_Record
        STA record+1
        JMP SpawnColumns

DiveSideSweeper_Record:                 ; $88BE
        spawn_record $1C, {$30,$10,$00}, PLACE_TOP, OBJ_ACTIVE, ENEMY_DIVE_SIDE_SWEEPER, 0, 4, $01, $00, 1, $12

; Script command $0A: one enemy per mask bit.
Cmd_Spawn_DiveSideSweeperMirror:        ; $88CB
        LDA #<DiveSideSweeperMirror_Record
        STA record
        LDA #>DiveSideSweeperMirror_Record
        STA record+1
        JMP SpawnColumns

DiveSideSweeperMirror_Record:           ; $88D6
        spawn_record $1C, {$30,$10,$00}, PLACE_BOTTOM, OBJ_ACTIVE, ENEMY_DIVE_SIDE_SWEEPER_MIRROR, 0, -4, $FF, $40, 1, $12

; Script command $0B: one enemy per mask bit.
Cmd_Spawn_SideTurnerL:                  ; $88E3
        LDA #<SideTurnerL_Record
        STA record
        LDA #>SideTurnerL_Record
        STA record+1
        JMP SpawnColumns

SideTurnerL_Record:                     ; $88EE
        spawn_record $1D, {$30,$05,$09}, PLACE_LEFT, OBJ_ACTIVE, ENEMY_SIDE_TURNER_L, 4, 0, $FF, $20, 1, $12

; Script command $0C: one enemy per mask bit.
Cmd_Spawn_SideTurnerR:                  ; $88FB
        LDA #<SideTurnerR_Record
        STA record
        LDA #>SideTurnerR_Record
        STA record+1
        JMP SpawnColumns

SideTurnerR_Record:                     ; $8906
        spawn_record $1D, {$30,$05,$09}, PLACE_RIGHT, OBJ_ACTIVE, ENEMY_SIDE_TURNER_R, -4, 0, $01, $60, 1, $12

; Script command $0D: one enemy per mask bit.
Cmd_Spawn_Splitter:                     ; $8913
        LDA #<Splitter_Record
        STA record
        LDA #>Splitter_Record
        STA record+1
        JMP SpawnColumns

Splitter_Record:                        ; $891E
        spawn_record $09, {$30,$26,$05}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_SPLITTER, 0, 4, $00, $00, 1, $13

; Script command $0E: one enemy per mask bit.
Cmd_Spawn_DelayedHomingShip:            ; $892B
        LDA #<DelayedHomingShip_Record
        STA record
        LDA #>DelayedHomingShip_Record
        STA record+1
        JMP SpawnColumns

DelayedHomingShip_Record:               ; $8936
        spawn_record $1C, {$30,$05,$09}, PLACE_LEFT, OBJ_ACTIVE, ENEMY_DELAYED_HOMING_SHIP, 2, 0, $10, $00, 1, $12

; Script command $0F: one enemy per mask bit.
Cmd_Spawn_DelayedHomingShipMirror:      ; $8943
        LDA #<DelayedHomingShipMirror_Record
        STA record
        LDA #>DelayedHomingShipMirror_Record
        STA record+1
        JMP SpawnColumns

DelayedHomingShipMirror_Record:         ; $894E
        spawn_record $1C, {$30,$05,$09}, PLACE_RIGHT, OBJ_ACTIVE, ENEMY_DELAYED_HOMING_SHIP_MIRROR, -2, 0, $10, $00, 1, $12

; Script command $10: one enemy per mask bit.
Cmd_Spawn_ParkedFighter:                ; $895B
        LDA #<ParkedFighter_Record
        STA record
        LDA #>ParkedFighter_Record
        STA record+1
        JMP SpawnColumns

ParkedFighter_Record:                   ; $8966
        spawn_record $1D, {$30,$10,$00}, PLACE_MAP_EDGE, OBJ_ACTIVE|ENEMY_SCROLLS|OBJ_STILL, ENEMY_PARKED_FIGHTER, 0, 0, $00, $00, 1, $12

; Script command $11: one enemy per mask bit.
Cmd_Spawn_Phantom:                      ; $8973
        LDA #<Phantom_Record
        STA record
        LDA #>Phantom_Record
        STA record+1
        JMP SpawnColumnsAt

Phantom_Record:                         ; $897E
        spawn_record $1E, {$30,$00,$02}, PLACE_SCRIPT_Y, OBJ_ACTIVE, ENEMY_PHANTOM, 0, 0, $00, $00, 0, $23

; Script command $12: one enemy per mask bit.
Cmd_Spawn_ScreenSweeper:                ; $898B
        LDA #<ScreenSweeper_Record
        STA record
        LDA #>ScreenSweeper_Record
        STA record+1
        JMP SpawnColumns

ScreenSweeper_Record:                   ; $8996
        spawn_record $14, {$30,$00,$17}, PLACE_LEFT, OBJ_ACTIVE, ENEMY_SCREEN_SWEEPER, 1, 3, $00, $00, 1, $12

; Script command $13: one enemy per mask bit.
Cmd_Spawn_ScreenSweeperMirror:          ; $89A3
        LDA #<ScreenSweeperMirror_Record
        STA record
        LDA #>ScreenSweeperMirror_Record
        STA record+1
        JMP SpawnColumns

ScreenSweeperMirror_Record:             ; $89AE
        spawn_record $14, {$30,$00,$17}, PLACE_RIGHT, OBJ_ACTIVE, ENEMY_SCREEN_SWEEPER_MIRROR, -1, 3, $00, $00, 1, $12

; Script command $14: one enemy per mask bit.
Cmd_Spawn_TakeoffGunner:                ; $89BB
        LDA #<TakeoffGunner_Record
        STA record
        LDA #>TakeoffGunner_Record
        STA record+1
        JMP SpawnColumns

TakeoffGunner_Record:                   ; $89C6
        spawn_record $1F, {$30,$05,$09}, PLACE_BOTTOM, OBJ_ACTIVE|OBJ_COARSE, ENEMY_TAKEOFF_GUNNER, 0, -2, $00, $00, 0, $32

; Script command $15: one group of 8 per mask bit.
Cmd_Spawn_MechSnakeHead:                ; $89D3
        LDA #<MechSnakeHead_Record
        STA record
        LDA #>MechSnakeHead_Record
        STA record+1
        JSR Spawn_AllocGraphics
        BCS @done
        LDY #$01
        LDA (script_ptr),Y
        STA column_mask
        INY
        LDA (script_ptr),Y
        STA column_mask+1
        LDA #$0F                        ; bit 0 is the right edge
        STA column
@column_loop:
        LSR column_mask+1
        ROR column_mask
        BCC @next_column
        LDA #8                          ; 8 neighbouring slots
        JSR FindFreeEnemyRun            ; a group needs neighbouring slots
        BMI @done
        LDY #$00
@part_loop:
        TYA
        PHA
        JSR Spawn_InitEnemy             ; same record for every part...
        PLA
        TAY
        LDA enemy_flags,X               ; ...then what makes it different
        ORA Cmd_Spawn_MechSnakeHead_Flags,Y
        STA enemy_flags,X
        LDA Cmd_Spawn_MechSnakeHead_Frame,Y
        STA enemy_frame,X
        INX
        INY
        CPY #8                          ; all eight parts done?
        BNE @part_loop
@next_column:
        DEC column
        BPL @column_loop
@done:
        LDA #$03                        ; command and operands: 3 bytes
        JMP Script_Advance

Cmd_Spawn_MechSnakeHead_Flags:          ; $8A21
        .byte $00, $20, $20, $20, $20, $20, $20, $20

Cmd_Spawn_MechSnakeHead_Frame:          ; $8A29
        .byte $00, $10, $10, $10, $10, $10, $10, $10

MechSnakeHead_Record:                   ; $8A31
        spawn_record $0B, {$30,$00,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_MECH_SNAKE_HEAD, 0, 0, $02, $00, 5, $32

; Script command $16: one group of 8 per mask bit.
Cmd_Spawn_OrbitRing:                    ; $8A3E
        LDA #<OrbitRing_Record
        STA record
        LDA #>OrbitRing_Record
        STA record+1
        JSR Spawn_AllocGraphics
        BCS @done
        LDY #$01
        LDA (script_ptr),Y
        STA column_mask
        INY
        LDA (script_ptr),Y
        STA column_mask+1
        LDA #$0F                        ; bit 0 is the right edge
        STA column
@column_loop:
        LSR column_mask+1
        ROR column_mask
        BCC @next_column
        LDA #8                          ; 8 neighbouring slots
        JSR FindFreeEnemyRun            ; a group needs neighbouring slots
        BMI @done
        LDY #$00
@part_loop:
        TYA
        PHA
        JSR Spawn_InitEnemy             ; same record for every part...
        PLA
        TAY
        LDA enemy_flags,X               ; ...then what makes it different
        ORA Cmd_Spawn_OrbitRing_Flags,Y
        STA enemy_flags,X
        LDA Cmd_Spawn_OrbitRing_Frame,Y
        STA enemy_frame,X
        LDA Cmd_Spawn_OrbitRing_Anim,Y
        STA enemy_anim,X
        INX
        INY
        CPY #8                          ; all eight parts done?
        BNE @part_loop
@next_column:
        DEC column
        BPL @column_loop
@done:
        LDA #$03                        ; command and operands: 3 bytes
        JMP Script_Advance

Cmd_Spawn_OrbitRing_Flags:              ; $8A92
        .byte $00, $20, $20, $20, $20, $20, $20, $20

Cmd_Spawn_OrbitRing_Frame:              ; $8A9A
        .byte $10, $00, $00, $00, $00, $00, $00, $00

Cmd_Spawn_OrbitRing_Anim:               ; $8AA2
        .byte $08, $07, $06, $05, $04, $03, $02, $01

OrbitRing_Record:                       ; $8AAA
        spawn_record $1D, {$30,$05,$09}, PLACE_TOP, OBJ_ACTIVE, ENEMY_ORBIT_RING, 0, 0, $00, $00, 4, $13

; Script command $17: one snake of 32 parts
Cmd_Spawn_Serpent:                      ; $8AB7
        LDA #<Serpent_Record
        STA record
        LDA #>Serpent_Record
        STA record+1
        JSR Boss_LoadGraphics
        LDX #ENEMY_SLOTS-1
@loop:
        JSR Boss_InitSlot
        CPX #$00                        ; slot 0 is the head
        BEQ @store_link
        LDA #OBJ_ACTIVE|OBJ_STILL
        STA enemy_flags,X
        LDA #FRAME_SERPENT_BODY
        STA enemy_frame,X
@store_link:
        LDA #$82                        ; bit 7 set: linked to the part in front; the rest is the count
        STA enemy_var,X                 ; counts down when the part in front is gone
        DEX
        BPL @loop
        LDA #$01
        JMP Script_Advance

; no reader found: $8AE1-$8B00
; enemy_frame per slot for the serpent: head, then links. The code above uses constants instead.
        .byte $00
        .res 31, FRAME_SERPENT_BODY

Serpent_Record:                         ; $8B01
        boss_record $29, $29, {$30,$00,$05}, {$30,$00,$05}, OBJ_ACTIVE, ENEMY_SERPENT, 128, 8, 0, 0, 32, $14

; Script command $18: x.b, row.b: one ship at x that stops at row
Cmd_Spawn_BeamStraferShip:              ; $8B11
        LDA #<BeamStraferShip_Record
        STA record
        LDA #>BeamStraferShip_Record
        STA record+1
        JSR Spawn_AllocGraphics
        BCS @done
        LDY #$01
        LDA (script_ptr),Y
        STA column_mask
        INY
        LDA (script_ptr),Y
        STA column_mask+1
        JSR FindFreeEnemyX
        BMI @done
        JSR Spawn_InitEnemy
        LDA column_mask
        STA enemy_x,X
        LDA column_mask+1
        STA enemy_var,X
@done:
        LDA #$03                        ; command and operands: 3 bytes
        JMP Script_Advance

BeamStraferShip_Record:                 ; $8B40
        spawn_record $26, {$30,$00,$02}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_BEAM_STRAFER_SHIP, 0, 1, $00, $04, 10, $14

; Script command $19: one enemy per mask bit.
Cmd_Spawn_LaserCannonShip:              ; $8B4D
        LDA #<LaserCannonShip_Record
        STA record
        LDA #>LaserCannonShip_Record
        STA record+1
        JMP SpawnColumns

LaserCannonShip_Record:                 ; $8B58
        spawn_record $27, {$30,$19,$01}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_LASER_CANNON_SHIP, 0, 6, $00, $10, 5, $24

; Script command $1A: one enemy per mask bit.
Cmd_Spawn_BeamDropGunnerShip:           ; $8B65
        LDA #<BeamDropGunnerShip_Record
        STA record
        LDA #>BeamDropGunnerShip_Record
        STA record+1
        JMP SpawnColumns

BeamDropGunnerShip_Record:              ; $8B70
        spawn_record $28, {$30,$00,$05}, PLACE_TOP, OBJ_ACTIVE, ENEMY_BEAM_DROP_GUNNER_SHIP, 0, 5, $00, $00, 3, $14

; Script command $1B: one group of 8 per mask bit.
Cmd_Spawn_LaserOrbJuggler:              ; $8B7D
        LDA #<LaserOrbJuggler_Record
        STA record
        LDA #>LaserOrbJuggler_Record
        STA record+1
        JSR Spawn_AllocGraphics
        BCS @done
        LDY #$01
        LDA (script_ptr),Y
        STA column_mask
        INY
        LDA (script_ptr),Y
        STA column_mask+1
        LDA #$0F                        ; bit 0 is the right edge
        STA column
@column_loop:
        LSR column_mask+1
        ROR column_mask
        BCC @next_column
        LDA #8                          ; 8 neighbouring slots
        JSR FindFreeEnemyRun            ; a group needs neighbouring slots
        BMI @done
        LDY #$00
@part_loop:
        TYA
        PHA
        JSR Spawn_InitEnemy             ; same record for every part...
        PLA
        TAY
        LDA enemy_flags,X               ; ...then what makes it different
        ORA Cmd_Spawn_LaserOrbJuggler_Flags,Y
        STA enemy_flags,X
        LDA Cmd_Spawn_LaserOrbJuggler_Frame,Y
        STA enemy_frame,X
        INX
        INY
        CPY #8                          ; all eight parts done?
        BNE @part_loop
@next_column:
        DEC column
        BPL @column_loop
@done:
        LDA #$03                        ; command and operands: 3 bytes
        JMP Script_Advance

Cmd_Spawn_LaserOrbJuggler_Frame:        ; $8BCB
        .byte $10, $00, $00, $00, $00, $00, $00, $00

Cmd_Spawn_LaserOrbJuggler_Flags:        ; $8BD3
        .byte $00, $20, $20, $20, $20, $20, $20, $20

LaserOrbJuggler_Record:                 ; $8BDB
        spawn_record $08, {$30,$00,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_LASER_ORB_JUGGLER, 0, 1, $00, $00, 2, $14

; Script command $1C: one group of 8 per mask bit.
Cmd_Spawn_ClawArm:                      ; $8BE8
        LDA #<ClawArm_Record
        STA record
        LDA #>ClawArm_Record
        STA record+1
        JSR Spawn_AllocGraphics
        BCS @done
        LDY #$01
        LDA (script_ptr),Y
        STA column_mask
        INY
        LDA (script_ptr),Y
        STA column_mask+1
        LDA #$0F                        ; bit 0 is the right edge
        STA column
@column_loop:
        LSR column_mask+1
        ROR column_mask
        BCC @next_column
        LDA #8                          ; 8 neighbouring slots
        JSR FindFreeEnemyRun            ; a group needs neighbouring slots
        BMI @done
        LDY #$00
@part_loop:
        TYA
        PHA
        JSR Spawn_InitEnemy             ; same record for every part...
        PLA
        TAY
        LDA enemy_flags,X               ; ...then what makes it different
        ORA Cmd_Spawn_ClawArm_Flags,Y
        STA enemy_flags,X
        LDA Cmd_Spawn_ClawArm_Frame,Y
        STA enemy_frame,X
        INX
        INY
        CPY #8                          ; all eight parts done?
        BNE @part_loop
@next_column:
        DEC column
        BPL @column_loop
@done:
        LDA #$03                        ; command and operands: 3 bytes
        JMP Script_Advance

Cmd_Spawn_ClawArm_Flags:                ; $8C36
        .byte $40, $20, $20, $20, $20, $20, $20, $20

Cmd_Spawn_ClawArm_Frame:                ; $8C3E
        .byte $10, $00, $00, $00, $00, $00, $00, $00

ClawArm_Record:                         ; $8C46
        spawn_record $2A, {$30,$15,$00}, PLACE_TOP, OBJ_ACTIVE, ENEMY_CLAW_ARM, 0, 1, $00, $40, 1, $13

; Script command $1D: one group of 11 per mask bit.
Cmd_Spawn_MechArm:                      ; $8C53
        LDA #<MechArm_Record
        STA record
        LDA #>MechArm_Record
        STA record+1
        JSR Spawn_AllocGraphics
        BCS @done
        LDY #$01
        LDA (script_ptr),Y
        STA column_mask
        INY
        LDA (script_ptr),Y
        STA column_mask+1
        LDA #$0F                        ; bit 0 is the right edge
        STA column
@column_loop:
        LSR column_mask+1
        ROR column_mask
        BCC @next_column
        LDA #11                         ; 11 neighbouring slots
        JSR FindFreeEnemyRun            ; a group needs neighbouring slots
        BMI @done
        LDY #$00
@part_loop:
        TYA
        PHA
        JSR Spawn_InitEnemy             ; same record for every part...
        PLA
        TAY
        LDA enemy_flags,X               ; ...then what makes it different
        ORA Cmd_Spawn_MechArm_Flags,Y
        STA enemy_flags,X
        LDA Cmd_Spawn_MechArm_Frame,Y
        STA enemy_frame,X
        LDA Cmd_Spawn_MechArm_Anim,Y
        STA enemy_anim,X
        LDA Cmd_Spawn_MechArm_Angle,Y
        STA enemy_angle,X
        LDA #$80                        ; half a pixel
        STA enemy_vy_frac,X
        INX
        INY
        CPY #11                         ; all eleven parts done?
        BNE @part_loop
@next_column:
        DEC column
        BPL @column_loop
@done:
        LDA #$03                        ; command and operands: 3 bytes
        JMP Script_Advance

Cmd_Spawn_MechArm_Flags:                ; $8CB2
        .byte $00, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20

Cmd_Spawn_MechArm_Frame:                ; $8CBD
        .byte $20, $00, $00, $21, $00, $00, $21, $00, $00, $21, $10

Cmd_Spawn_MechArm_Anim:                 ; $8CC8
        .byte $09, $FF, $FF, $05, $FF, $FF, $03, $FF, $FF, $01, $FF

Cmd_Spawn_MechArm_Angle:                ; $8CD3
        .byte $20, $20, $20, $60, $60, $60, $20, $20, $20, $60, $60

MechArm_Record:                         ; $8CDE
        spawn_record $07, {$30,$23,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_MECH_ARM, 0, 0, $00, $00, 3, $13

; Script command $1E: one enemy per mask bit.
Cmd_Spawn_Lancer:                       ; $8CEB
        LDA #<Lancer_Record
        STA record
        LDA #>Lancer_Record
        STA record+1
        JMP SpawnColumnsAt

Lancer_Record:                          ; $8CF6
        spawn_record $06, {$30,$23,$02}, PLACE_SCRIPT_Y, OBJ_ACTIVE|OBJ_COARSE, ENEMY_LANCER, 0, 0, $00, $00, 0, $14

; Script command $1F: one enemy per mask bit.
Cmd_Spawn_Slalom:                       ; $8D03
        LDA #<Slalom_Record
        STA record
        LDA #>Slalom_Record
        STA record+1
        JMP SpawnColumns

Slalom_Record:                          ; $8D0E
        spawn_record $14, {$30,$00,$17}, PLACE_TOP, OBJ_ACTIVE, ENEMY_SLALOM, 0, 2, $00, $00, 1, $12

; Script command $20: one enemy per mask bit.
Cmd_Spawn_Harrier:                      ; $8D1B
        LDA #<Harrier_Record
        STA record
        LDA #>Harrier_Record
        STA record+1
        JMP SpawnColumns

Harrier_Record:                         ; $8D26
        spawn_record $1C, {$30,$00,$01}, PLACE_TOP, OBJ_ACTIVE, ENEMY_HARRIER, 0, 6, $00, $00, 1, $53

; Script command $21: one enemy per mask bit.
Cmd_Spawn_RevengeSpinner:               ; $8D33
        LDA #<RevengeSpinner_Record
        STA record
        LDA #>RevengeSpinner_Record
        STA record+1
        JMP SpawnColumns

RevengeSpinner_Record:                  ; $8D3E
        spawn_record $29, {$30,$17,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_REVENGE_SPINNER, 0, 5, $00, $00, 1, $22

; Script command $22: one enemy per mask bit.
Cmd_Spawn_AimedShooter:                 ; $8D4B
        LDA #<AimedShooter_Record
        STA record
        LDA #>AimedShooter_Record
        STA record+1
        JMP SpawnColumns

AimedShooter_Record:                    ; $8D56
        spawn_record $13, {$30,$00,$17}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_AIMED_SHOOTER, 0, 6, $08, $00, 1, $22

; Script command $23: one enemy per mask bit.
Cmd_Spawn_PulseBeamSweeper:             ; $8D63
        LDA #<PulseBeamSweeper_Record
        STA record
        LDA #>PulseBeamSweeper_Record
        STA record+1
        JMP SpawnColumns

PulseBeamSweeper_Record:                ; $8D6E
        spawn_record $0F, {$30,$1B,$02}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_PULSE_BEAM_SWEEPER, 0, 3, $00, $00, 1, $14

; Script command $24: one enemy per mask bit.
Cmd_Spawn_Turret2:                      ; $8D7B
        LDA #<Turret2_Record
        STA record
        LDA #>Turret2_Record
        STA record+1
        JMP SpawnColumns

Turret2_Record:                         ; $8D86
        spawn_record $2A, {$30,$19,$02}, PLACE_MAP_EDGE, OBJ_ACTIVE|ENEMY_SCROLLS|OBJ_STILL, ENEMY_TURRET2, 0, 0, $00, $60, 1, $32

; Script command $25: one enemy per mask bit.
Cmd_Spawn_DropRocket:                   ; $8D93
        LDA #<DropRocket_Record
        STA record
        LDA #>DropRocket_Record
        STA record+1
        JMP SpawnColumns

DropRocket_Record:                      ; $8D9E
        spawn_record $1B, {$30,$2B,$02}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_DROP_ROCKET, 0, 12, $00, $00, 1, $12

; Script command $26: one enemy per mask bit.
Cmd_Spawn_Battleship:                   ; $8DAB
        LDA #<Battleship_Record
        STA record
        LDA #>Battleship_Record
        STA record+1
        JMP SpawnColumns

Battleship_Record:                      ; $8DB6
        spawn_record $2C, {$36,$17,$0F}, PLACE_BOTTOM, OBJ_ACTIVE|OBJ_COARSE, ENEMY_BATTLESHIP, 0, -1, $00, $00, 20, $14

; Script command $27: create it.
Cmd_Spawn_FinalBoss:                    ; $8DC3
        LDA #<FinalBoss_Record
        STA record
        LDA #>FinalBoss_Record
        STA record+1
        JSR SpawnBoss
        LDA #$40                        ; angle: up
        STA enemy_angle
        RTS

FinalBoss_Record:                       ; $8DD4
        boss_record $30, $3D, {$30,$16,$02}, {$30,$15,$02}, OBJ_ACTIVE, ENEMY_FINAL_BOSS, 128, 112, 0, 0, 0, $15

; Script command $28: one group of 3 per mask bit.
Cmd_Spawn_PodEscort:                    ; $8DE4
        LDA #<PodEscort_Record
        STA record
        LDA #>PodEscort_Record
        STA record+1
        JSR Spawn_AllocGraphics
        BCS @done
        LDY #$01
        LDA (script_ptr),Y
        STA column_mask
        INY
        LDA (script_ptr),Y
        STA column_mask+1
        LDA #$0F                        ; bit 0 is the right edge
        STA column
@column_loop:
        LSR column_mask+1
        ROR column_mask
        BCC @next_column
        LDA #3                          ; 3 neighbouring slots
        JSR FindFreeEnemyRun            ; a group needs neighbouring slots
        BMI @done
        LDY #$00
@part_loop:
        TYA
        PHA
        JSR Spawn_InitEnemy             ; same record for every part...
        PLA
        TAY
        LDA enemy_flags,X               ; ...then what makes it different
        ORA Cmd_Spawn_PodEscort_Flags,Y
        STA enemy_flags,X
        LDA Cmd_Spawn_PodEscort_Frame,Y
        STA enemy_frame,X
        LDA Cmd_Spawn_PodEscort_Angle,Y
        STA enemy_angle,X
        LDA Cmd_Spawn_PodEscort_State,Y
        STA enemy_state,X
        INX
        INY
        CPY #3                          ; all three parts done?
        BNE @part_loop
@next_column:
        DEC column
        BPL @column_loop
@done:
        LDA #3                          ; command and operands: 3 bytes
        JMP Script_Advance

Cmd_Spawn_PodEscort_Flags:              ; $8E3E
        .byte $00, $20, $20

Cmd_Spawn_PodEscort_Frame:              ; $8E41
        .byte $00, $04, $04

Cmd_Spawn_PodEscort_Angle:              ; $8E44
        .byte $00, $00, $40

Cmd_Spawn_PodEscort_State:              ; $8E47
        .byte $00, $01, $02

PodEscort_Record:                       ; $8E4A
        spawn_record $22, {$30,$1B,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_POD_ESCORT, 0, 2, $00, $00, 1, $14

; Script command $29: one enemy per mask bit.
Cmd_Spawn_Hatch:                        ; $8E57
        LDA #<Hatch_Record
        STA record
        LDA #>Hatch_Record
        STA record+1
        JMP SpawnColumns

Hatch_Record:                           ; $8E62
        spawn_record $1A, {$30,$13,$02}, PLACE_MAP_EDGE, OBJ_ACTIVE|ENEMY_SCROLLS|OBJ_STILL, ENEMY_HATCH, 0, 0, $00, $00, 0, $00

; Script command $2A: create it.
Cmd_Spawn_Boss4Form1ClusterBomber:      ; $8E6F
        LDA #<Boss4Form1ClusterBomber_Record
        STA record
        LDA #>Boss4Form1ClusterBomber_Record
        STA record+1
        JMP SpawnBoss

Boss4Form1ClusterBomber_Record:         ; $8E7A
        boss_record $0C, $0C, {$30,$00,$02}, {$30,$00,$02}, OBJ_ACTIVE|OBJ_STILL, ENEMY_BOSS4_FORM1_CLUSTER_BOMBER, 128, 64, 64, 0, 0, $52

; Script command $2B: one enemy per mask bit.
Cmd_Spawn_LaserTurret:                  ; $8E8A
        LDA #<LaserTurret_Record
        STA record
        LDA #>LaserTurret_Record
        STA record+1
        JMP SpawnColumns

LaserTurret_Record:                     ; $8E95
        spawn_record $2D, {$30,$21,$01}, PLACE_MAP_EDGE, OBJ_ACTIVE|ENEMY_SCROLLS|OBJ_STILL, ENEMY_LASER_TURRET, 0, 0, $00, $00, 1, $22

; Script command $2C: one enemy per mask bit.
Cmd_Spawn_SpinGunner:                   ; $8EA2
        LDA #<SpinGunner_Record
        STA record
        LDA #>SpinGunner_Record
        STA record+1
        JMP SpawnColumns

SpinGunner_Record:                      ; $8EAD
        spawn_record $08, {$30,$00,$02}, PLACE_MAP_EDGE, OBJ_ACTIVE, ENEMY_SPIN_GUNNER, 0, 5, $28, $00, 3, $52

; Script command $2D: one enemy per mask bit.
Cmd_Spawn_DiveBomber:                   ; $8EBA
        LDA #<DiveBomber_Record
        STA record
        LDA #>DiveBomber_Record
        STA record+1
        JMP SpawnColumns

DiveBomber_Record:                      ; $8EC5
        spawn_record $0C, {$30,$25,$05}, PLACE_LEFT, OBJ_ACTIVE|OBJ_COARSE, ENEMY_DIVE_BOMBER, 2, 0, $18, $00, 1, $32

; Script command $2E: one enemy per mask bit.
Cmd_Spawn_DiveBomberMirror:             ; $8ED2
        LDA #<DiveBomberMirror_Record
        STA record
        LDA #>DiveBomberMirror_Record
        STA record+1
        JMP SpawnColumns

DiveBomberMirror_Record:                ; $8EDD
        spawn_record $0C, {$30,$25,$05}, PLACE_RIGHT, OBJ_ACTIVE|OBJ_COARSE, ENEMY_DIVE_BOMBER_MIRROR, -2, 0, $18, $00, 1, $32

; Script command $2F: one enemy per mask bit.
Cmd_Spawn_CaltropCarrier:               ; $8EEA
        LDA #<CaltropCarrier_Record
        STA record
        LDA #>CaltropCarrier_Record
        STA record+1
        JMP SpawnColumns

CaltropCarrier_Record:                  ; $8EF5
        spawn_record $10, {$30,$19,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_CALTROP_CARRIER, 0, 6, $00, $00, 20, $14

; Script command $31: one enemy per mask bit.
Cmd_Spawn_MissileBombSeeker:            ; $8F02
        LDA #<MissileBombSeeker_Record
        STA record
        LDA #>MissileBombSeeker_Record
        STA record+1
        JMP SpawnColumns

MissileBombSeeker_Record:               ; $8F0D
        spawn_record $2F, {$30,$2B,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_MISSILE_BOMB_SEEKER, 0, 2, $00, $20, 10, $14

; Script command $32: one enemy per mask bit.
Cmd_Spawn_Dasher:                       ; $8F1A
        LDA #<Dasher_Record
        STA record
        LDA #>Dasher_Record
        STA record+1
        JMP SpawnColumns

Dasher_Record:                          ; $8F25
        spawn_record $16, {$30,$00,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_DASHER, 0, 4, $00, $00, 1, $12

; Script command $33: one enemy per mask bit.
Cmd_Spawn_HomingOrbs:                   ; $8F32
        LDA #<HomingOrbs_Record
        STA record
        LDA #>HomingOrbs_Record
        STA record+1
        JMP SpawnColumns

HomingOrbs_Record:                      ; $8F3D
        spawn_record $15, {$30,$00,$17}, PLACE_TOP, OBJ_ACTIVE, ENEMY_HOMING_ORBS, 0, 4, $00, $08, 1, $22

; Script command $34: one enemy per mask bit.
Cmd_Spawn_BoxBouncer:                   ; $8F4A
        LDA #<BoxBouncer_Record
        STA record
        LDA #>BoxBouncer_Record
        STA record+1
        JMP SpawnColumns

BoxBouncer_Record:                      ; $8F55
        spawn_record $14, {$30,$00,$17}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_BOX_BOUNCER, 0, 4, $00, $00, 1, $12

; Script command $35: x.b, delay.b: one ship at x
Cmd_Spawn_MissileStrafer:               ; $8F62
        LDA #<MissileStrafer_Record
        STA record
        LDA #>MissileStrafer_Record
        STA record+1
        JSR Spawn_AllocGraphics
        BCS @done
        JSR FindFreeEnemyX
        BMI @done
        JSR Spawn_InitEnemy
        LDY #$01
        LDA (script_ptr),Y
        STA enemy_x,X
        INY
        LDA (script_ptr),Y
        STA enemy_angle,X
@done:
        LDA #$03                        ; command and operands: 3 bytes
        JMP Script_Advance

MissileStrafer_Record:                  ; $8F89
        spawn_record $11, {$30,$00,$02}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_MISSILE_STRAFER, 0, 1, $04, $40, 20, $14

; Script command $36: x.b, time.b: one ship at x that flies for time frames
Cmd_Spawn_TripleGunship:                ; $8F96
        LDA #<TripleGunship_Record
        STA record
        LDA #>TripleGunship_Record
        STA record+1
        JSR Spawn_AllocGraphics
        BCS @done
        JSR FindFreeEnemyX
        BMI @done
        JSR Spawn_InitEnemy
        LDY #$01
        LDA (script_ptr),Y
        STA enemy_x,X
        INY
        LDA (script_ptr),Y
        STA enemy_var,X
@done:
        LDA #$03                        ; command and operands: 3 bytes
        JMP Script_Advance

TripleGunship_Record:                   ; $8FBD
        spawn_record $1A, {$30,$17,$00}, PLACE_BOTTOM, OBJ_ACTIVE|OBJ_COARSE, ENEMY_TRIPLE_GUNSHIP, 0, -1, $00, $00, 20, $52

; Script command $37: the leader and eight wingmen
Cmd_Spawn_SquadLeader:                  ; $8FCA
        LDA #<SquadLeader_Record
        STA record
        LDA #>SquadLeader_Record
        STA record+1
        JSR Spawn_AllocGraphics
        BCS @done
        LDA #$09                        ; 9 neighbouring slots
        JSR FindFreeEnemyRun
        BMI @done
        LDY #$00
@part_loop:
        TYA
        PHA
        JSR Spawn_InitEnemy
        PLA
        TAY
        LDA Cmd_Spawn_SquadLeader_Frame,Y
        STA enemy_frame,X
        LDA Cmd_Spawn_SquadLeader_Vx,Y
        STA enemy_vx,X
        LDA Cmd_Spawn_SquadLeader_Vy,Y
        STA enemy_vy,X
        LDA Cmd_Spawn_SquadLeader_State,Y
        STA enemy_state,X
        LDA #$80                        ; middle of the screen
        STA enemy_x,X                   ; all start in the middle, above the screen
        LDA #$00
        STA enemy_y,X
        INX
        INY
        CPY #$09                        ; all nine ships done?
        BNE @part_loop
@done:
        LDA #$01
        JMP Script_Advance

Cmd_Spawn_SquadLeader_Frame:            ; $9014
        .byte $00, $04, $04, $04, $04, $08, $08, $08, $08

Cmd_Spawn_SquadLeader_Vx:               ; $901D
        .byte $00, $FE, $FE, $FE, $FE, $02, $02, $02, $02

Cmd_Spawn_SquadLeader_Vy:               ; $9026
        .byte $01, $02, $03, $04, $05, $02, $03, $04, $05

Cmd_Spawn_SquadLeader_State:            ; $902F
        .byte $00, $00, $20, $40, $60, $10, $30, $50, $70

SquadLeader_Record:                     ; $9038
        spawn_record $23, {$20,$1B,$02}, PLACE_BOTTOM, OBJ_ACTIVE|OBJ_COARSE, ENEMY_SQUAD_LEADER, 0, 0, $21, $00, 20, $52

; Script command $38: one enemy per mask bit.
Cmd_Spawn_BounceDiver:                  ; $9045
        LDA #<BounceDiver_Record
        STA record
        LDA #>BounceDiver_Record
        STA record+1
        JMP SpawnColumns

BounceDiver_Record:                     ; $9050
        spawn_record $14, {$30,$00,$17}, PLACE_TOP, OBJ_ACTIVE, ENEMY_BOUNCE_DIVER, 0, 4, $00, $00, 1, $12

; Script command $39: one snake of 32 parts
Cmd_Spawn_SerpentB:                     ; $905D
        LDA #<SerpentB_Record
        STA record
        LDA #>SerpentB_Record
        STA record+1
        JSR Boss_LoadGraphics
        LDX #ENEMY_SLOTS-1
@loop:
        JSR Boss_InitSlot
        CPX #$00                        ; slot 0 is the head
        BEQ @store_link
        LDA #OBJ_ACTIVE|OBJ_STILL
        STA enemy_flags,X
        LDA #FRAME_SERPENT_BODY
        STA enemy_frame,X
@store_link:
        LDA #$86                        ; bit 7 set: linked to the part in front; the rest is the count
        STA enemy_var,X                 ; counts down when the part in front is gone
        DEX
        BPL @loop
        LDA #$01
        JMP Script_Advance

SerpentB_Record:                        ; $9087
        boss_record $0A, $0A, {$30,$12,$02}, {$30,$12,$02}, OBJ_ACTIVE, ENEMY_SERPENT_B, 128, 8, 0, 0, 64, $12

; Script command $3A: core, joint and eight links
Cmd_Spawn_LaserWhips:                   ; $9097
        LDA #<LaserWhips_Record
        STA record
        LDA #>LaserWhips_Record
        STA record+1
        JSR Spawn_AllocGraphics
        BCS @done
        LDA #$0A                        ; 10 neighbouring slots
        JSR FindFreeEnemyRun
        BMI @done
        LDY #$00
@part_loop:
        TYA
        PHA
        JSR Spawn_InitEnemy
        PLA
        TAY
        LDA Cmd_Spawn_LaserWhips_Frame,Y
        STA enemy_frame,X
        LDA Cmd_Spawn_LaserWhips_Score,Y
        STA enemy_score,X               ; links use it as their delay in the swing
        LDA #$80                        ; middle of the screen
        STA enemy_x,X
        CPY #$00                        ; only the core moves by itself
        BNE @next_part
        LDA enemy_flags,X
        AND #<~OBJ_STILL
        STA enemy_flags,X
@next_part:
        INX
        INY
        CPY #$0A                        ; all ten parts done?
        BNE @part_loop
@done:
        LDA #$01
        JMP Script_Advance

Cmd_Spawn_LaserWhips_Frame:             ; $90DA
        .byte $10, $15, $00, $00, $00, $00, $00, $00, $00, $00

Cmd_Spawn_LaserWhips_Score:             ; $90E4
        .byte $14, $00, $01, $02, $02, $03, $03, $04, $04, $05

LaserWhips_Record:                      ; $90EE
        spawn_record $2E, {$30,$00,$02}, PLACE_TOP, OBJ_ACTIVE|OBJ_STILL, ENEMY_LASER_WHIPS, 0, 4, $00, $10, 20, $14

; Script command $3B: one enemy per mask bit.
Cmd_Spawn_MechBugDropper:               ; $90FB
        LDA #<MechBugDropper_Record
        STA record
        LDA #>MechBugDropper_Record
        STA record+1
        JMP SpawnColumns

MechBugDropper_Record:                  ; $9106
        spawn_record $15, {$30,$00,$05}, PLACE_TOP, OBJ_ACTIVE|OBJ_COARSE, ENEMY_MECH_BUG_DROPPER, 0, 6, $00, $00, 1, $12

; Script command $3C: one enemy per mask bit.
Cmd_Spawn_SlalomType2:                  ; $9113
        LDA #<SlalomType2_Record
        STA record
        LDA #>SlalomType2_Record
        STA record+1
        JMP SpawnColumns

SlalomType2_Record:                     ; $911E
        spawn_record $0B, {$30,$19,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_SLALOM_TYPE2, 4, 4, $00, $00, 1, $12

; Script command $3D: one enemy per mask bit.
Cmd_Spawn_SideArcer:                    ; $912B
        LDA #<SideArcer_Record
        STA record
        LDA #>SideArcer_Record
        STA record+1
        JMP SpawnColumns

SideArcer_Record:                       ; $9136
        spawn_record $15, {$30,$00,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_SIDE_ARCER, 0, 8, $00, $00, 1, $12

; Script command $3E: one enemy per mask bit.
Cmd_Spawn_ArmouredNode:                 ; $9143
        LDA #<ArmouredNode_Record
        STA record
        LDA #>ArmouredNode_Record
        STA record+1
        JMP SpawnColumns

ArmouredNode_Record:                    ; $914E
        spawn_record $1C, {$20,$00,$05}, PLACE_MAP_EDGE, OBJ_ACTIVE|ENEMY_SCROLLS|OBJ_STILL, ENEMY_ARMOURED_NODE, 0, 1, $00, $00, HP_INVULNERABLE, $00

; Script command $40: create it.
Cmd_Spawn_Boss2Gunship:                 ; $915B
        LDA #<Boss2Gunship_Record
        STA record
        LDA #>Boss2Gunship_Record
        STA record+1
        JMP SpawnBoss

Boss2Gunship_Record:                    ; $9166
        boss_record $0A, $0A, {$30,$22,$02}, {$30,$22,$02}, OBJ_ACTIVE, ENEMY_BOSS2_GUNSHIP, 128, 32, 0, 0, 64, $25

; Script command $41: create it.
Cmd_Spawn_MiniBoss5Hatch:               ; $9176
        LDA #<MiniBoss5Hatch_Record
        STA record
        LDA #>MiniBoss5Hatch_Record
        STA record+1
        JMP SpawnBoss

MiniBoss5Hatch_Record:                  ; $9181
        boss_record $1F, $1F, {$30,$22,$02}, {$30,$22,$02}, OBJ_ACTIVE, ENEMY_MINI_BOSS5_HATCH, 128, 47, 0, 0, HP_INVULNERABLE, $15

; Script command $42: create it.
Cmd_Spawn_Boss1Arms:                    ; $9191
        LDA #<Boss1Arms_Record
        STA record
        LDA #>Boss1Arms_Record
        STA record+1
        JSR Boss_LoadGraphics
        LDX #$14                        ; 21 times
@next_slot:
        JSR Boss_InitSlot
        LDA enemy_flags,X
        ORA Cmd_Spawn_Boss1Arms_Flags,X
        STA enemy_flags,X
        LDA Cmd_Spawn_Boss1Arms_Frame,X
        STA enemy_frame,X
        LDA Cmd_Spawn_Boss1Arms_Var,X
        STA enemy_var,X
        LDA Cmd_Spawn_Boss1Arms_Angle,X
        STA enemy_angle,X
        DEX
        BPL @next_slot
        LDA #$01
        JMP Script_Advance

Cmd_Spawn_Boss1Arms_Flags:              ; $91C2
        .byte $00, $00, $00, $00, $05, $00, $00, $00, $05, $00, $00, $00, $00, $00, $05, $00
        .byte $00, $00, $00, $00, $05

Cmd_Spawn_Boss1Arms_Frame:              ; $91D7
        .byte $20, $21, $00, $00, $10, $22, $00, $00, $10, $23, $00, $00, $00, $00, $10, $24
        .byte $00, $00, $00, $00, $10

Cmd_Spawn_Boss1Arms_Var:                ; $91EC
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $10, $20, $00, $00, $00, $00, $20, $20
        .byte $00, $00, $00, $00, $30

Cmd_Spawn_Boss1Arms_Angle:              ; $9201
        .byte $00, $18, $00, $00, $00, $68, $00, $00, $00, $28, $00, $00, $00, $00, $00, $58
        .byte $00, $00, $00, $00, $00

Boss1Arms_Record:                       ; $9216
        boss_record $07, $0E, {$30,$00,$15}, {$30,$00,$15}, OBJ_ACTIVE|OBJ_STILL, ENEMY_BOSS1_ARMS, 128, 96, 0, 0, 64, $15

; Script command $43: create it.
Cmd_Spawn_Boss3LaserWhip:               ; $9226
        LDA #<Boss3LaserWhip_Record
        STA record
        LDA #>Boss3LaserWhip_Record
        STA record+1
        JSR Boss_LoadGraphics
        LDX #$1C                        ; 29 times
@loop:
        JSR Boss_InitSlot
        LDA Cmd_Spawn_Boss3LaserWhip_Frame,X
        STA enemy_frame,X
        LDA Cmd_Spawn_Boss3LaserWhip_X,X
        STA enemy_x,X
        LDA Cmd_Spawn_Boss3LaserWhip_Angle,X
        STA enemy_angle,X
        LDA Cmd_Spawn_Boss3LaserWhip_Var,X
        STA enemy_var,X
        CPX #$00
        BNE @next
        LDA #$20                        ; row 32
        STA enemy_y,X
@next:
        DEX
        BPL @loop
        LDA #$01
        JMP Script_Advance

Cmd_Spawn_Boss3LaserWhip_Frame:         ; $925F
        .byte $11, $12, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $12
        .byte $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10

Cmd_Spawn_Boss3LaserWhip_X:             ; $927C
        .byte $80, $28, $28, $28, $28, $28, $28, $28, $28, $28, $28, $28, $28, $28, $28, $D8
        .byte $D8, $D8, $D8, $D8, $D8, $D8, $D8, $D8, $D8, $D8, $D8, $D8, $D8

Cmd_Spawn_Boss3LaserWhip_Var:           ; $9299
        .byte $00, $07, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $07
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

Cmd_Spawn_Boss3LaserWhip_Angle:         ; $92B6
        .byte $20, $0C, $1C, $2C, $3C, $4C, $5C, $6C, $7C, $0C, $1C, $2C, $3C, $4C, $5C, $74
        .byte $64, $54, $44, $34, $24, $14, $04, $74, $64, $54, $44, $34, $24

Boss3LaserWhip_Record:                  ; $92D3
        boss_record $2E, $2E, {$30,$11,$01}, {$30,$11,$01}, OBJ_ACTIVE|OBJ_STILL, ENEMY_BOSS3_LASER_WHIP, 128, 24, 0, 0, 64, $25

; Script command $44: create it.
Cmd_Spawn_MiniBoss6Cannon:              ; $92E3
        LDA #<MiniBoss6Cannon_Record
        STA record
        LDA #>MiniBoss6Cannon_Record
        STA record+1
        JSR SpawnBoss
        LDA #$80                        ; half a pixel, both ways
        STA enemy_vx_frac
        STA enemy_vy_frac
        RTS

MiniBoss6Cannon_Record:                 ; $92F7
        boss_record $0D, $0A, {$30,$21,$01}, {$30,$21,$01}, OBJ_ACTIVE, ENEMY_MINI_BOSS6_CANNON, 128, 48, 0, 0, 64, $15

; Script command $45: create it.
Cmd_Spawn_MiniBoss7Warper:              ; $9307
        LDA #<MiniBoss7Warper_Record
        STA record
        LDA #>MiniBoss7Warper_Record
        STA record+1
        JMP SpawnBoss

MiniBoss7Warper_Record:                 ; $9312
        boss_record $2E, $2E, {$30,$15,$05}, {$30,$30,$30}, OBJ_ACTIVE, ENEMY_MINI_BOSS7_WARPER, 128, 96, 0, 0, 64, $15

; Script command $46: create it.
Cmd_Spawn_Boss4Form2Turrets:            ; $9322
        LDA #<Boss4Form2Turrets_Record
        STA record
        LDA #>Boss4Form2Turrets_Record
        STA record+1
        JSR Boss_LoadGraphics
        LDX #$06                        ; 7 times
@next_slot:
        JSR Boss_InitSlot
        LDA enemy_flags,X
        ORA Cmd_Spawn_Boss4Form2Turrets_Flags,X
        STA enemy_flags,X
        LDA Cmd_Spawn_Boss4Form2Turrets_Frame,X
        STA enemy_frame,X
        LDA Cmd_Spawn_Boss4Form2Turrets_Anim,X
        STA enemy_anim,X
        LDA Cmd_Spawn_Boss4Form2Turrets_Var,X
        STA enemy_var,X
        DEX
        BPL @next_slot
        LDA #$01
        JMP Script_Advance

Cmd_Spawn_Boss4Form2Turrets_Flags:      ; $9353
        .byte $00, $20, $20, $20, $20, $20, $20

Cmd_Spawn_Boss4Form2Turrets_Frame:      ; $935A
        .byte $10, $11, $11, $11, $11, $11, $11

Cmd_Spawn_Boss4Form2Turrets_Anim:       ; $9361
        .byte $00, $01, $01, $02, $02, $03, $03

Cmd_Spawn_Boss4Form2Turrets_Var:        ; $9368
        .byte $00, $00, $20, $08, $18, $28, $38

Boss4Form2Turrets_Record:               ; $936F
        boss_record $0E, $0A, {$30,$00,$05}, {$30,$22,$02}, OBJ_ACTIVE, ENEMY_BOSS4_FORM2_TURRETS, 128, 32, 0, 0, 0, $00

; Script command $47: create it.
Cmd_Spawn_MiniBoss8Beams:               ; $937F
        LDA #<MiniBoss8Beams_Record
        STA record
        LDA #>MiniBoss8Beams_Record
        STA record+1
        JMP SpawnBoss

MiniBoss8Beams_Record:                  ; $938A
        boss_record $01, $0F, {$30,$30,$30}, {$30,$30,$30}, OBJ_ACTIVE|OBJ_COARSE, ENEMY_MINI_BOSS8_BEAMS, 128, 32, 0, 0, 64, $00

; Script command $48: create it.
Cmd_Spawn_MiniBoss10Tentacles:          ; $939A
        LDA #<MiniBoss10Tentacles_Record
        STA record
        LDA #>MiniBoss10Tentacles_Record
        STA record+1
        JSR Boss_LoadGraphics
        LDX #$14                        ; 21 times
@next_slot:
        JSR Boss_InitSlot
        LDA a:enemy_flags,X
        ORA Cmd_Spawn_MiniBoss10Tentacles_Flags,X
        STA a:enemy_flags,X
        LDA Cmd_Spawn_MiniBoss10Tentacles_Frame,X
        STA enemy_frame,X
        LDA Cmd_Spawn_MiniBoss10Tentacles_Anim,X
        STA enemy_anim,X
        LDA Cmd_Spawn_MiniBoss10Tentacles_Angle,X
        STA enemy_angle,X
        DEX
        BPL @next_slot
        LDA #$25                        ; 200000 points
        STA enemy_score
        LDA #$01
        JMP Script_Advance

Cmd_Spawn_MiniBoss10Tentacles_Flags:    ; $93D2
        .byte $05, $20, $25, $20, $25, $20, $20, $20, $20, $20, $20, $20, $25, $20, $20, $20
        .byte $20, $20, $20, $20, $25

Cmd_Spawn_MiniBoss10Tentacles_Frame:    ; $93E7
        .byte $20, $21, $10, $21, $10, $22, $00, $00, $23, $00, $00, $23, $10, $22, $00, $00
        .byte $23, $00, $00, $23, $10

Cmd_Spawn_MiniBoss10Tentacles_Anim:     ; $93FC
        .byte $FF, $01, $00, $01, $40, $09, $FF, $FF, $05, $FF, $FF, $01, $80, $09, $FF, $FF
        .byte $05, $FF, $FF, $01, $C0

Cmd_Spawn_MiniBoss10Tentacles_Angle:    ; $9411
        .byte $00, $00, $00, $00, $00, $48, $00, $00, $00, $00, $00, $00, $00, $38, $00, $00
        .byte $00, $00, $00, $00, $00

MiniBoss10Tentacles_Record:             ; $9426
        boss_record $09, $2D, {$30,$00,$15}, {$30,$10,$00}, OBJ_ACTIVE, ENEMY_MINI_BOSS10_TENTACLES, 128, 64, 1, 0, 64, $13

; Script command $49: create it.
Cmd_Spawn_MiniBoss9Rammer:              ; $9436
        LDA #<MiniBoss9Rammer_Record
        STA record
        LDA #>MiniBoss9Rammer_Record
        STA record+1
        JMP SpawnBoss

MiniBoss9Rammer_Record:                 ; $9441
        boss_record $06, $06, {$02,$30,$01}, {$30,$22,$02}, OBJ_ACTIVE|OBJ_COARSE, ENEMY_MINI_BOSS9_RAMMER, 128, 64, 0, 0, 64, $15

; Script command $4A: create it.
Cmd_Spawn_TbcBoss:                      ; $9451
        LDA #<TbcBoss_Record
        STA record
        LDA #>TbcBoss_Record
        STA record+1
        JMP SpawnBoss

TbcBoss_Record:                         ; $945C
        boss_record $0B, $0B, {$30,$11,$01}, {$30,$30,$30}, OBJ_ACTIVE|OBJ_COARSE, ENEMY_TBC_BOSS, 128, 104, 0, 0, 64, $15

; Script command $50: create it.
Cmd_Spawn_StaffRoll:                    ; $946C
        LDA #<StaffRoll_Record
        STA record
        LDA #>StaffRoll_Record
        STA record+1
        JMP SpawnBoss

StaffRoll_Record:                       ; $9477
        boss_record $01, $01, {$30,$28,$18}, {$30,$27,$17}, OBJ_ACTIVE|OBJ_STILL, ENEMY_STAFF_ROLL, 128, 0, 0, 0, 0, $00

; Script command $51: one enemy per mask bit.
Cmd_Spawn_EndingBeam:                   ; $9487
        LDA #<EndingBeam_Record
        STA record
        LDA #>EndingBeam_Record
        STA record+1
        JMP SpawnColumns

EndingBeam_Record:                      ; $9492
        spawn_record $01, {$30,$22,$02}, PLACE_TOP, OBJ_ACTIVE, ENEMY_ENDING_BEAM, 0, 16, $00, $00, HP_INVULNERABLE, $00

; Script command $5F: show "START!".
Cmd_ShowStart:                          ; $949F
        LDA #$03                        ; CHR bank with the banner letters
        STA mmc3_chr_shadow+2
        LDA #$00
        STA enemy_frame
        LDA #OBJ_ACTIVE|OBJ_STILL|OBJ_PAL2
        STA enemy_flags
        LDA #ENEMY_START_BANNER
        STA enemy_type
        LDA #$00
        STA enemy_hp
        LDA #$80                        ; middle of the screen
        STA enemy_var
        STA enemy_x
        LSR A
        STA enemy_y
        LDA #$01
        JMP Script_Advance
