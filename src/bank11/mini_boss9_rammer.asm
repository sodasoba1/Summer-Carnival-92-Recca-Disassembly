; MiniBoss9Rammer
; bank 11, $BD2E-$BE2B

; Type $69: boss: violet ship that dives; gravity wells.
MiniBoss9Rammer_Update:                 ; $BD2E
        LDA #$40                        ; y of the boss in its picture
        JSR Boss_ScrollBgToEnemy
        LDY enemy_anim
        LDA MiniBoss9Rammer_States,Y
        STA ptr
        LDA MiniBoss9Rammer_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
MiniBoss9Rammer_States:                 ; $BD43
        .lobytes MiniBoss9Rammer_PickMove, MiniBoss9Rammer_MoveAndFire, MiniBoss9Rammer_Pause
        .lobytes MiniBoss9Rammer_Dive
        .lobytes MiniBoss9Rammer_Rise, MiniBoss9Rammer_PickColumn

MiniBoss9Rammer_StatesHi:               ; $BD49
        .hibytes MiniBoss9Rammer_PickMove, MiniBoss9Rammer_MoveAndFire, MiniBoss9Rammer_Pause
        .hibytes MiniBoss9Rammer_Dive
        .hibytes MiniBoss9Rammer_Rise, MiniBoss9Rammer_PickColumn

MiniBoss9Rammer_PickMove:               ; $BD4F
        LDA enemy_x                     ; player within 4 pixels of its column: dive
        SEC
        SBC ship_x
        CLC
        ADC #$04                        ; at most 4 pixels off: close enough
        CMP #$09                        ; at most 4 pixels off: close enough
        BCC MiniBoss9Rammer_StartDive

; Also the state after the way back up.
MiniBoss9Rammer_PickColumn:             ; $BD5D
        LDA random
        AND #$F0                        ; 16-pixel column, middle
        ORA #$08                        ; 16-pixel column, middle
        STA enemy_var
        CMP enemy_x
        BEQ @exit
        LDA #$02                        ; carry clear: the column is to the left
        BCS @store
        EOR #$FF                        ; negative
        CLC
        ADC #$01
@store:
        STA enemy_vx
        LDA #$01
        STA enemy_anim
@exit:
        RTS

MiniBoss9Rammer_StartDive:              ; $BD7E
        LDA #$08                        ; down at speed 8
        STA enemy_vy
        LDA #$03                        ; dive
        STA enemy_anim
        RTS

MiniBoss9Rammer_MoveAndFire:            ; $BD89
        LDA game_frame
        AND #$1F                        ; fan and beam every 32 frames
        BNE @not_this_frame
        LDA #$00
        JSR Boss4Form2Turrets_FireFan
        JSR Enemy_FireBeam
@not_this_frame:
        LDA game_frame                  ; a well every 128 frames
        ASL A
        BNE @move
        JSR MiniBoss9Rammer_DropWell
@move:
        LDA enemy_x
        SEC
        SBC enemy_var                   ; there yet?
        BNE @exit
        STA enemy_vx
        LDA #$10                        ; short pause
        STA enemy_var
        INC enemy_anim
@exit:
        RTS

MiniBoss9Rammer_Pause:                  ; $BDB4
        DEC enemy_var,X
        BNE @exit
        LDA #$00
        STA enemy_anim
@exit:
        RTS

MiniBoss9Rammer_Dive:                   ; $BDBF
        LDA enemy_y
        CMP #$A0                        ; bottom of the dive
        BNE @exit
        LDA #$F8                        ; back up at the same speed
        STA enemy_vy
        INC enemy_anim
@exit:
        RTS

MiniBoss9Rammer_Rise:                   ; $BDCF
        LDA enemy_y
        SEC
        SBC #$40                        ; row 64
        BNE @exit
        STA enemy_vy
        INC enemy_anim
@exit:
        RTS

; Gravity well or repulsor well, half and half.
MiniBoss9Rammer_DropWell:               ; $BDDE
        JSR FindFreeEnemy
        BMI @no_slot
        LDA random
        AND #$01
        TAX
        LDA MiniBoss9Rammer_WellFlags,X
        STA a:enemy_flags,Y
        LDA MiniBoss9Rammer_WellTypes,X
        STA enemy_type,Y
        LDA #$00
        STA enemy_frame,Y
        STA enemy_state,Y
        STA enemy_anim,Y
        STA enemy_vx,Y
        LDA #$04                        ; down at speed 4
        STA enemy_vy,Y
        CLC
        ADC enemy_y
        STA enemy_y,Y
        LDA enemy_x
        STA enemy_x,Y
        LDA random
        AND #$1F                        ; falls 16-47 frames before it opens
        CLC
        ADC #$10                        ; at least 16 frames
        STA enemy_var,Y
        LDA #$00
        STA enemy_hp,Y
@no_slot:
        LDX #$00
        RTS

MiniBoss9Rammer_WellFlags:              ; $BE28
        .byte $90, $91

MiniBoss9Rammer_WellTypes:              ; $BE2A
        .byte $4C, $4D
