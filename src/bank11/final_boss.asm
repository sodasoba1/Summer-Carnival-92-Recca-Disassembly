; FinalBoss
; bank 11, $A4C8-$A5E3

; Type $27: boss: core that breaks out of a sealed hatch.
FinalBoss_Update:                       ; $A4C8
        LDY enemy_frame
        BEQ FinalBoss_OpenHatch         ; still sealed in
        CPY #FRAME_FINAL_BOSS_OPEN
        BEQ FinalBoss_Fight
        LDA #$F8                        ; hatch opening, then breaking out
        JSR Enemy_AnimLoop
        LDY enemy_frame
        LDA FinalBoss_ChrBanks,Y        ; the tiles change with the frame
        STA mmc3_chr_shadow+2
        CPY #$0F                        ; last picture of the opening
        BNE @exit
        LDA #$40                        ; can be hit from here on
        STA enemy_hp
@exit:
        RTS

FinalBoss_ChrBanks:                     ; $A4E8
        .byte $30, $30, $30, $30, $30, $30, $30, $30, $30, $30, $31, $31, $31, $32, $32, $33

FinalBoss_OpenHatch:                    ; $A4F8
        INC enemy_var                   ; next picture every 16 frames
        LDA enemy_var
        SEC
        SBC #$10
        BNE @exit
        STA enemy_var
        LDA enemy_anim
        CMP #$07                        ; eight pictures
        BEQ @opened
        INC enemy_anim
        LDA #JOB_BOSS_14X14             ; copy it to the name table
        STA split_job
        RTS
@opened:
        LDA #$00
        STA enemy_anim
        INC enemy_frame
@exit:
        RTS

FinalBoss_Fight:                        ; $A51E
        JSR Enemy_BounceX
        JSR Enemy_BounceY
        JSR FinalBoss_Attack
        LDA enemy_var                   ; new random heading every 16 frames
        AND #$0F
        BNE @fly
        LDA random
        STA enemy_angle
@fly:
        LDY #$06                        ; speed
        JMP Enemy_SetVelocity

FinalBoss_Attack:                       ; $A539
        INC enemy_var
        LDA enemy_var                   ; four attacks of 64 frames each
        LSR A
        LSR A
        LSR A
        LSR A
        LSR A
        LSR A
        TAY
        LDA FinalBoss_Attacks,Y
        STA ptr
        LDA FinalBoss_AttacksHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
FinalBoss_Attacks:                      ; $A553
        .lobytes FinalBoss_TwistBeams, FinalBoss_HomingMissiles, FinalBoss_AimedShots
        .lobytes FinalBoss_ShardSpiral

FinalBoss_AttacksHi:                    ; $A557
        .hibytes FinalBoss_TwistBeams, FinalBoss_HomingMissiles, FinalBoss_AimedShots
        .hibytes FinalBoss_ShardSpiral

FinalBoss_TwistBeams:                   ; $A55B
        LDA enemy_var
        AND #$03                        ; every 4 frames
        BNE @exit
        JMP Enemy_FireTwistBeam
@exit:
        RTS

FinalBoss_HomingMissiles:               ; $A566
        LDA enemy_var
        AND #$01                        ; every 2nd frame, 32 in a row
        BNE @exit
        JSR FindFreeEnemy
        BMI @exit
        LDA #OBJ_ACTIVE|OBJ_PAL1
        STA a:enemy_flags,Y
        LDA #ENEMY_HOMING_MISSILE
        STA enemy_type,Y
        LDA #$01
        STA enemy_hp,Y                  ; one hit destroys it
        LSR A
        STA enemy_frame,Y
        LDA enemy_x
        STA enemy_x,Y
        LDA enemy_y
        STA enemy_y,Y
        LDA #$06                        ; speed
        STA enemy_var,Y
        LDA #$40                        ; thrown upward, then it homes
        STA enemy_angle,Y
        LDA #$31                        ; 30 points
        STA enemy_score,Y
@exit:
        RTS

FinalBoss_AimedShots:                   ; $A5A1
        LDA enemy_var
        AND #$03                        ; every 4 frames
        BNE @exit
        JMP Enemy_ShootAimed
@exit:
        RTS

FinalBoss_ShardSpiral:                  ; $A5AC
        LDA enemy_var                   ; one per frame, 8 steps further each time: 16 spokes
        ASL A
        ASL A
        ASL A
        LDY #$03                        ; speed
        JSR PolarToVector
        JSR FindFreeEnemy
        BMI @no_slot
        LDA #OBJ_ACTIVE|OBJ_CHR3|OBJ_PAL2
        STA a:enemy_flags,Y
        LDA #ENEMY_CORE_SHARD
        STA enemy_type,Y
        LDA #$01
        STA enemy_hp,Y
        LSR A
        STA enemy_frame,Y
        LDA enemy_x
        STA enemy_x,Y
        LDA enemy_y
        STA enemy_y,Y
        JSR Enemy_StoreVelocityY
        LDA #$31                        ; 30 points
        STA enemy_score,Y
@no_slot:
        RTS
