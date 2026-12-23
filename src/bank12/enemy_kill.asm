; What happens when an enemy is destroyed
; bank 12, $82A8-$84CD

; kill handler per enemy_type, low bytes.
Enemy_KillTableLo:                      ; $82A8
        .lobytes Kill_TumbleBig, Kill_TumbleSmall, Kill_TumbleSmall, Kill_DropPointItem
        .lobytes Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleBig
        .lobytes Kill_TumbleBig, Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall
        .lobytes Kill_TumbleSmall, Kill_Split4, Kill_TumbleSmall, Kill_TumbleSmall
        .lobytes Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall
        .lobytes Kill_TumbleBig, Kill_LinkedExplode, Kill_ExplodeCounted, Kill_ResumeScript
        .lobytes Kill_TumbleBig, Kill_TumbleBig, Kill_TumbleBig, Kill_ReleaseGroup7
        .lobytes Kill_DetachGroup7, Kill_ExplodeCounted, Kill_TumbleSmall, Kill_TumbleSmall
        .lobytes Kill_TumbleSmall, Kill_ShootBack, Kill_TumbleSmall, Kill_TumbleBig
        .lobytes Kill_TumbleSmall, Kill_ExplodeBigCounted, Kill_ExplodeChain, Kill_Boss
        .lobytes Kill_SplitPair, Kill_TumbleSmall, Kill_BossExplode, Kill_TumbleSmall
        .lobytes Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleBig
        .lobytes Kill_TumbleSmall, Kill_TumbleBig, Kill_ExplodeCounted, Kill_TumbleSmall
        .lobytes Kill_TumbleSmall, Kill_TumbleBig, Kill_TumbleBig, Kill_SquadLeader
        .lobytes Kill_TumbleSmall, Kill_ResumeScript, Kill_TumbleBig, Kill_TumbleSmall
        .lobytes Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall
        .lobytes Kill_Explode, Kill_Explode, Kill_Explode, Kill_Explode
        .lobytes Kill_Explode, Kill_ExplodeBig, Kill_Explode, Kill_StartSequence
        .lobytes Kill_Explode, Kill_Explode, Kill_Explode, Kill_Explode
        .lobytes Kill_Explode, Kill_Explode, Kill_Explode, Kill_Explode
        .lobytes Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted
        .lobytes Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted
        .lobytes Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted
        .lobytes Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted
        .lobytes Kill_BossExplode, Kill_BossExplode, Kill_Boss1Arms, Kill_Boss3LaserWhip
        .lobytes Kill_BossExplode, Kill_BossExplode, Kill_Boss4Form2Turrets, Kill_MiniBoss8Beams
        .lobytes Kill_MiniBoss10Tentacles, Kill_BossExplode, Kill_BossExplode, Kill_ExplodeCounted
        .lobytes Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted
        .lobytes Kill_Nothing, Kill_Nothing, Kill_Nothing, Kill_Nothing
        .lobytes Kill_Nothing, Kill_Nothing, Kill_Nothing, Kill_Nothing
        .lobytes Kill_Nothing, Kill_Nothing, Kill_Nothing, Kill_Nothing
        .lobytes Kill_Nothing, Kill_Nothing, Kill_Nothing, Kill_Nothing

; high bytes.
Enemy_KillTableHi:                      ; $8328
        .hibytes Kill_TumbleBig, Kill_TumbleSmall, Kill_TumbleSmall, Kill_DropPointItem
        .hibytes Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleBig
        .hibytes Kill_TumbleBig, Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall
        .hibytes Kill_TumbleSmall, Kill_Split4, Kill_TumbleSmall, Kill_TumbleSmall
        .hibytes Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall
        .hibytes Kill_TumbleBig, Kill_LinkedExplode, Kill_ExplodeCounted, Kill_ResumeScript
        .hibytes Kill_TumbleBig, Kill_TumbleBig, Kill_TumbleBig, Kill_ReleaseGroup7
        .hibytes Kill_DetachGroup7, Kill_ExplodeCounted, Kill_TumbleSmall, Kill_TumbleSmall
        .hibytes Kill_TumbleSmall, Kill_ShootBack, Kill_TumbleSmall, Kill_TumbleBig
        .hibytes Kill_TumbleSmall, Kill_ExplodeBigCounted, Kill_ExplodeChain, Kill_Boss
        .hibytes Kill_SplitPair, Kill_TumbleSmall, Kill_BossExplode, Kill_TumbleSmall
        .hibytes Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleBig
        .hibytes Kill_TumbleSmall, Kill_TumbleBig, Kill_ExplodeCounted, Kill_TumbleSmall
        .hibytes Kill_TumbleSmall, Kill_TumbleBig, Kill_TumbleBig, Kill_SquadLeader
        .hibytes Kill_TumbleSmall, Kill_ResumeScript, Kill_TumbleBig, Kill_TumbleSmall
        .hibytes Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall, Kill_TumbleSmall
        .hibytes Kill_Explode, Kill_Explode, Kill_Explode, Kill_Explode
        .hibytes Kill_Explode, Kill_ExplodeBig, Kill_Explode, Kill_StartSequence
        .hibytes Kill_Explode, Kill_Explode, Kill_Explode, Kill_Explode
        .hibytes Kill_Explode, Kill_Explode, Kill_Explode, Kill_Explode
        .hibytes Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted
        .hibytes Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted
        .hibytes Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted
        .hibytes Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted
        .hibytes Kill_BossExplode, Kill_BossExplode, Kill_Boss1Arms, Kill_Boss3LaserWhip
        .hibytes Kill_BossExplode, Kill_BossExplode, Kill_Boss4Form2Turrets, Kill_MiniBoss8Beams
        .hibytes Kill_MiniBoss10Tentacles, Kill_BossExplode, Kill_BossExplode, Kill_ExplodeCounted
        .hibytes Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted, Kill_ExplodeCounted
        .hibytes Kill_Nothing, Kill_Nothing, Kill_Nothing, Kill_Nothing
        .hibytes Kill_Nothing, Kill_Nothing, Kill_Nothing, Kill_Nothing
        .hibytes Kill_Nothing, Kill_Nothing, Kill_Nothing, Kill_Nothing
        .hibytes Kill_Nothing, Kill_Nothing, Kill_Nothing, Kill_Nothing

; Explode and leave a point item.
Kill_DropPointItem:                     ; $83A8
        JSR Item_DropPoints
        JMP Kill_Explode

; Split into four enemies of type $0D.
Kill_Split4:                            ; $83AE
        LDA enemy_frame,X               ; a piece does not split again
        CMP #$08                        ; frames 8 and up are pieces
        BCS @no_split
        JSR FindFreeEnemies4
        BMI @no_split
        LDA enemy_flags,X
        STA split_flags
        LDA enemy_x,X
        STA split_x
        LDA enemy_y,X
        STA split_y
        STX killed_slot
        LDX #$03                        ; 4 times
@part_loop:
        LDY split_slots,X
        LDA split_flags
        STA a:enemy_flags,Y
        LDA #ENEMY_SPLITTER
        STA enemy_type,Y
        LDA Kill_Split4_Frame,X
        STA enemy_frame,Y
        LDA split_x
        STA enemy_x,Y
        LDA split_y
        STA enemy_y,Y
        LDA Kill_Split4_Vx,X
        STA enemy_vx,Y
        LDA Kill_Split4_Vy,X
        STA enemy_vy,Y
        LDA #$01                        ; one hit destroys a piece
        STA enemy_hp,Y
        LDA #$11                        ; 10 points
        STA enemy_score,Y
        DEX
        BPL @part_loop
        LDX killed_slot
        JMP Kill_ExplodeCounted
@no_split:
        JMP Kill_Explode

Kill_Split4_Vx:                         ; $8409
        .byte $FC, $04, $FC, $04

Kill_Split4_Vy:                         ; $840D
        .byte $FC, $FC, $04, $04

Kill_Split4_Frame:                      ; $8411
        .byte $08, $09, $0A, $0B

; Collect four free enemy slots in split_slots; N set = not enough.
FindFreeEnemies4:                       ; $8415
        LDY enemy_free_scan
        BMI @exit
        LDA #$04                        ; four slots
        STA count
@next_slot:
        LDA a:enemy_flags,Y
        BMI @next
        TYA
        LDY count
        STA a:split_y,Y                 ; split_slots-1: count goes from 4 to 1
        TAY
        DEC count
        BEQ @exit
@next:
        DEY
        BPL @next_slot
@exit:
        RTS

; Explode; the stage script, halted for this enemy, goes on.
Kill_ResumeScript:                      ; $8431
        LDA enemy_flags+1               ; marks the part behind it
        ORA #OBJ_COARSE
        STA enemy_flags+1
        INC script_running
        JMP Kill_ExplodeCounted

; Fire an aimed bullet, then explode.
Kill_ShootBack:                         ; $843C
        JSR Enemy_ShootAimed
        JMP Kill_ExplodeCounted

; Boss explosion.
Kill_Boss:                              ; $8442
        JMP Kill_BossExplode

; Kill handler of the pod escort: the ship frees its two pods, which then fly up.
Kill_SplitPair:                         ; $8445
        LDA enemy_frame,X
        AND #$04                        ; a pod itself?
        BNE @pod
        TXA
        PHA
        LDY #$01
@next_pod:
        LDA enemy_flags+1,X
        AND #<~OBJ_STILL
        STA enemy_flags+1,X
        LDA #$FC                        ; up at speed 4
        STA enemy_vy+1,X
        LDA #$00
        STA enemy_vx+1,X
        LDA #$01
        STA enemy_hp+1,X
        LDA #$53                        ; 5000 points
        STA enemy_score+1,X
        LDA #$05                        ; firing pod
        STA enemy_frame+1,X
        INX
        DEY
        BPL @next_pod
        PLA
        TAX
        JMP Kill_TumbleBig
@pod:
        JMP Kill_TumbleSmall

; Kill handler: enemy type $37.
Kill_SquadLeader:                       ; $847B
        LDA enemy_frame,X               ; leader or wingman?
        CMP #$04                        ; frames 4 and up are wingmen
        BCS @wingman
        JMP Kill_ExplodeBig
@wingman:
        JMP Kill_ExplodeCounted

; Kill handler of Boss1Arms: blow up all its parts.
Kill_Boss1Arms:                         ; $8488
        LDX #$18                        ; 24 times
@loop:
        JSR Kill_Explode
        DEX
        BNE @loop
        JMP Kill_BossExplode

; Kill handler of Boss3LaserWhip: blow up both arm roots.
Kill_Boss3LaserWhip:                    ; $8493
        LDX #$01                        ; the links go with them
        JSR Kill_Explode
        LDX #$0F                        ; root of the other whip
        JSR Kill_Explode
        JMP Kill_BossExplode

; Kill handler of Boss4Form2Turrets: a turret, or the boss itself.
Kill_Boss4Form2Turrets:                 ; $84A0
        LDA enemy_anim,X                ; enemy_anim: 0 = the body
        BNE @turret
        JMP Kill_BossExplode
@turret:
        JMP Kill_ExplodeBig

; Kill handler of MiniBoss8Beams: it only counts in state 1.
Kill_MiniBoss8Beams:                    ; $84AB
        LDA enemy_anim
        CMP #$01
        BNE @survive
        LDA #$05                        ; 100000 points
        STA score_digit
        LDA #$01
        JSR Score_Add
        JMP Kill_BossExplode
@survive:
        LDA #$01
        STA enemy_hp
        RTS

; Kill handler of MiniBoss10Tentacles: core or part.
Kill_MiniBoss10Tentacles:               ; $84C4
        CPX #$00
        BNE @part
        JMP Kill_BossExplode
@part:
        JMP Kill_ExplodeCounted
