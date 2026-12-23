; MiniBoss7Warper
; bank 11, $B659-$B891

; Type $65: boss: orange insect that dissolves and reappears; each time another attack: bombs, bouncing orbs, then chained shots.
MiniBoss7Warper_Update:                 ; $B659
        LDY enemy_anim
        LDA MiniBoss7Warper_States,Y
        STA ptr
        LDA MiniBoss7Warper_StatesHi,Y
        STA ptr+1
        JSR JumpToPointer
        LDA #$60                        ; y of the boss in its picture
        JMP Boss_ScrollBgToEnemy

; State handlers, low bytes then high bytes.
MiniBoss7Warper_States:                 ; $B66E
        .lobytes MiniBoss7Warper_StartWarp, MiniBoss7Warper_Dissolve, MiniBoss7Warper_Move
        .lobytes MiniBoss7Warper_Reappear
        .lobytes MiniBoss7Warper_Attack

MiniBoss7Warper_StatesHi:               ; $B673
        .hibytes MiniBoss7Warper_StartWarp, MiniBoss7Warper_Dissolve, MiniBoss7Warper_Move
        .hibytes MiniBoss7Warper_Reappear
        .hibytes MiniBoss7Warper_Attack

; Pick a new place and switch to the per-line wave that tears the picture apart.
; enemy_angle keeps the hit points while it cannot be hit.
MiniBoss7Warper_StartWarp:              ; $B678
        LDA #$00
        STA enemy_vx
        STA enemy_vy
        STA enemy_var
        LDA random                      ; velocity = distance / 32, so it arrives after 32 frames
        AND #$F0                        ; 16-pixel column, middle
        ORA #$08                        ; 16-pixel column, middle
        SEC
        SBC enemy_x
        BCS @no_borrow1
        DEC enemy_vx
@no_borrow1:
        STA enemy_vx_frac
        LDA random+1
        AND #$30                        ; height 96-144
        CLC
        ADC #$60                        ; row 96
        SEC
        SBC enemy_y
        BCS @no_borrow2
        DEC enemy_vy
@no_borrow2:
        STA enemy_vy_frac
        LDY #$02                        ; three shifts: distance * 8 / 256
@loop:
        ASL enemy_vx_frac
        ROL enemy_vx
        ASL enemy_vy_frac
        ROL enemy_vy
        DEY
        BPL @loop
        INC enemy_anim
        LDA enemy_hp
        STA enemy_angle
        LDA #$05                        ; ScrollEffect 5: the wave
        STA scroll_effect
        LDA #$2F                        ; 47: the counter starts at 0
        STA irq_latch                   ; IRQ from line 47 on
        LDA #<IrqLine_Wave
        STA irq_first_handler
        LDA #>IrqLine_Wave
        STA irq_first_handler+1
        LDA #$00
        STA effect_level
        STA solid_bg_on                 ; no wall collision while the picture is distorted
        STA ship_hit_wall
        STA ship_probe+1
        STA enemy_hp
        STA effect_ready
        LDA enemy_flags
        ORA #OBJ_STILL                  ; do not move yet
        STA enemy_flags
        RTS

MiniBoss7Warper_Dissolve:               ; $B6EC
        LDA effect_level
        CLC
        ADC #$02                        ; as fast as it dissolves
        STA effect_level
        CMP #$78                        ; full strength after 60 frames
        BNE @exit
        LDA enemy_flags
        AND #<~OBJ_STILL                ; now move
        STA enemy_flags
        INC enemy_anim
@exit:
        RTS

MiniBoss7Warper_Move:                   ; $B701
        INC enemy_var
        LDA enemy_var
        CMP #$20                        ; there after 32 frames
        BNE @exit
        ORA enemy_flags                 ; $20 is OBJ_STILL
        STA enemy_flags
        LDA #$00
        STA enemy_vx
        INC enemy_anim
@exit:
        RTS

MiniBoss7Warper_Reappear:               ; $B718
        LDA effect_level
        SEC
        SBC #$02                        ; as fast as it dissolves
        STA effect_level
        BPL @exit                       ; wave gone?
        LDA #$CF                        ; back to the normal raster setup
        STA irq_latch
        LDA #<Irq_PlayfieldEndBlank
        STA irq_first_handler
        LDA #>Irq_PlayfieldEndBlank
        STA irq_first_handler+1
        LDA #$00
        STA scroll_effect
        STA effect_level
        STA enemy_var
        INC enemy_anim
        INC solid_bg_on                 ; the picture is solid again
        STA ship_hit_wall
        STA ship_probe+1
        LDA enemy_angle                 ; hit points back
        STA enemy_hp
        LDA random                      ; orb attack starts at a random angle
        STA enemy_state
@exit:
        RTS

MiniBoss7Warper_Attack:                 ; $B74E
        INC enemy_var
        LDA enemy_var
        CMP #$80                        ; 128 frames per attack
        BNE @run_attack
        INC enemy_frame                 ; next one: bombs, orbs, bombs, burst
        LDA enemy_frame
        AND #$03                        ; four attacks in turn
        STA enemy_frame
        LDA #$00
        STA enemy_anim
        RTS
@run_attack:
        LDY enemy_frame
        LDA MiniBoss7Warper_Attacks,Y
        STA ptr
        LDA MiniBoss7Warper_AttacksHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
MiniBoss7Warper_Attacks:                ; $B779
        .lobytes MiniBoss7Warper_ThrowBombs, MiniBoss7Warper_ThrowOrbs
        .lobytes MiniBoss7Warper_ThrowBombs, MiniBoss7Warper_Burst

MiniBoss7Warper_AttacksHi:              ; $B77D
        .hibytes MiniBoss7Warper_ThrowBombs, MiniBoss7Warper_ThrowOrbs
        .hibytes MiniBoss7Warper_ThrowBombs, MiniBoss7Warper_Burst

MiniBoss7Warper_ThrowBombs:             ; $B781
        LDA enemy_var
        AND #$0F                        ; a ring of eight every 16 frames
        BNE @exit
        LDA #$08                        ; eight bombs or none
        JSR FindFreeEnemies
        BMI @exit
        LDX #$08                        ; 8 times
@loop:
        LDY slot_list,X
        LDA #OBJ_ACTIVE|OBJ_CHR3|OBJ_PAL3
        STA a:enemy_flags,Y
        LDA #ENEMY_HEAVY_ORB_BOMB
        STA enemy_type,Y
        LDA #$00
        STA enemy_frame,Y
        STA enemy_var,Y
        LDA enemy_x
        STA enemy_x,Y
        LDA enemy_y
        STA enemy_y,Y
        TYA
        PHA
        LDA enemy_var                   ; each ring turned a little further
        LSR A
        CLC
        ADC MiniBoss7Warper_ShotAngles-1,X
        STA enemy_angle,Y
        LDY #$04                        ; speed
        JSR PolarToVector
        PLA
        TAY
        JSR Enemy_StoreVelocityY
        LDA #$0A                        ; ten hits each
        STA enemy_hp,Y
        LDA #$13                        ; 1000 points
        STA enemy_score,Y
        DEX
        BNE @loop
@exit:
        RTS

MiniBoss7Warper_ShotAngles:             ; $B7D6
        .byte $08, $18, $28, $38, $48, $58, $68, $78

MiniBoss7Warper_ThrowOrbs:              ; $B7DE
        LDA enemy_var
        AND #$03                        ; one every 4 frames, all in the same direction
        BNE @exit
        JSR FindFreeEnemy
        BMI @exit
        LDA #OBJ_ACTIVE|OBJ_CHR3|OBJ_PAL2
        STA a:enemy_flags,Y
        LDA #ENEMY_HEAVY_BOUNCING_ORB
        STA enemy_type,Y
        LDA enemy_x
        STA enemy_x,Y
        LDA enemy_y
        STA enemy_y,Y
        LDA #$00
        STA enemy_x_frac,Y
        STA enemy_y_frac,Y
        LDA #$06                        ; speed; grows with every bounce
        STA enemy_var,Y
        TYA
        PHA
        LDA enemy_state
        AND #$07                        ; one of eight diagonal directions
        ASL A
        ASL A
        ASL A
        ASL A
        ORA #$08                        ; between the directions of the other ring
        STA enemy_angle,Y
        PHA
        LDA enemy_var,Y
        TAY
        PLA
        JSR PolarToVector
        PLA
        TAY
        JSR Enemy_StoreVelocityY
        LDA #$01
        STA enemy_hp,Y
        LSR A
        STA enemy_frame,Y
        LDA #$10                        ; 1 point
        STA enemy_score,Y
@exit:
        RTS

; Uses all 32 bullets at once: four chains of eight.
MiniBoss7Warper_Burst:                  ; $B83A
        LDA enemy_var
        CMP #$04                        ; once per attack
        BNE @exit
        LDY #$1F                        ; 32 times
@loop:
        TYA
        AND #$07                        ; link within its chain; link 0 leads
        TAX
        LDA MiniBoss7Warper_ChainFlags,X
        STA bullet_flags,Y
        LDA #BULLET_BEAM_BURST
        STA bullet_type,Y
        LDA #$00
        STA bullet_frame,Y
        TYA                             ; chain number gives the starting angle
        LSR A
        LSR A
        LSR A
        TAX
        LDA MiniBoss7Warper_ChainAngles,X
        STA bullet_var,Y
        LDA enemy_x
        STA bullet_x,Y
        STA bullet_x_frac,Y
        STA bullet_vx,Y
        STA bullet_vx_frac,Y
        LDA enemy_y
        STA bullet_y,Y                  ; the speed fields are used for old positions, so all start here
        STA bullet_y_frac,Y
        STA bullet_vy,Y
        STA bullet_vy_frac,Y
        DEY
        BPL @loop
        LDX #$00
@exit:
        RTS

MiniBoss7Warper_ChainFlags:             ; $B886
        .byte $C0, $F0, $F0, $F0, $F0, $F0, $F0, $F0

MiniBoss7Warper_ChainAngles:            ; $B88E
        .byte $10, $30, $50, $70
