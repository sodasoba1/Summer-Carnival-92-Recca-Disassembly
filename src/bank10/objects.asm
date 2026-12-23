; Update, movement and drawing of all object pools
; bank 10, $8EFF-$9190

; Update and draw the player, its two options and the charge glow.
Ships_Update:                           ; $8EFF
        LDX #$00
@loop:
        LDA paused                      ; paused: draw only
        BNE @when_paused
        LDA ship_flags,X
        BPL @next
        JSR Ship_CallUpdate
@when_paused:
        LDA ship_flags,X
        BPL @next
        JSR Ship_Draw
@next:
        INX
        CPX #SHIP_SLOTS
        BNE @loop

Ships_Return:                           ; $8F18
        RTS

; Jump to the handler for ship slot X.
Ship_CallUpdate:                        ; $8F19
        LDY a:ship_type,X
        LDA Ship_UpdateTable,Y
        STA ptr
        LDA Ship_UpdateTableHi,Y
        STA ptr+1
        JMP (ptr)

; Draw ship slot X; the options are drawn on alternate frames.
Ship_Draw:                              ; $8F29
        CPX #$00                        ; the player is always drawn
        BEQ @visible
        TXA
        EOR frame_counter
        AND #$01
        BEQ Ships_Return
@visible:
        LDA ship_y,X
        STA draw_y
        LDA ship_x,X
        STA draw_x
        LDY a:ship_type,X
        LDA Ship_FramesTable,Y
        STA ptr
        LDA Ship_FramesTableHi,Y
        STA ptr+1
        LDA ship_frame,X                ; frame lists hold words
        ASL A
        TAY
        LDA ship_flags,X
        JMP Sprite_Draw

; Update, move and draw the 16 player shots, starting at a rotating slot.
Shots_Update:                           ; $8F55
        LDA a:shot_draw_start           ; begin two slots further each frame
        CLC
        ADC #$02                        ; two slots on
        CMP #SHOT_SLOTS
        BCC @start
        SBC #SHOT_SLOTS
@start:
        STA a:shot_draw_start
        TAX
@loop:
        LDA paused
        BNE @when_paused
        LDA shot_flags,X
        BPL @next
        JSR Shot_CallUpdate
        JSR Shot_Move
@when_paused:
        LDA shot_flags,X
        BPL @next
        JSR Shot_Draw
@next:
        INX
        CPX #SHOT_SLOTS
        BNE @same_slot
        LDX #$00                        ; wrap around
@same_slot:
        CPX a:shot_draw_start
        BNE @loop

Shots_Done:                             ; $8F86
        LDA solid_bg_on                 ; passed on to the IRQ
        STA solid_bg_pending
        RTS

; Jump to the handler for shot X.
Shot_CallUpdate:                        ; $8F8B
        LDY shot_type,X
        LDA Shot_UpdateTable,Y
        STA ptr
        LDA Shot_UpdateTableHi,Y
        STA ptr+1
        JMP (ptr)

; Draw shot X on alternate frames.
Shot_Draw:                              ; $8F9B
        TXA
        EOR frame_counter
        LSR A
        BCC Shots_Done
        LDA shot_y,X
        STA draw_y
        LDA shot_x,X
        STA draw_x
        LDY shot_type,X
        LDA Shot_FramesTable,Y
        STA ptr
        LDA Shot_FramesTableHi,Y
        STA ptr+1
        LDA shot_frame,X
        ASL A
        TAY
        LDA shot_flags,X
        JMP Sprite_Draw

; Move shot X and free it when it leaves the screen.
Shot_Move:                              ; $8FC2
        LDA shot_flags,X                ; carry: bit 4 after the next shifts
        ASL A
        ASL A
        BMI @check_y                    ; OBJ_STILL: only the edge test
        ASL A
        BMI @coarse                     ; OBJ_COARSE
        LDA shot_x_frac,X
        ADC shot_vx_frac,X
        STA shot_x_frac,X
        LDA shot_x,X
        ADC shot_vx,X
        STA shot_x,X
        CLC                             ; within 7 pixels of the left or right edge?
        ADC #$07                        ; -7..6 becomes 0-13
        CMP #$0E                        ; 14 = 7 on either side
        BCC @free
        LDA shot_y_frac,X
        CLC
        ADC shot_vy_frac,X
        STA shot_y_frac,X
        JMP @move_y
@coarse:
        LDA shot_x,X                    ; whole pixels only
        ADC shot_vx,X
        STA shot_x,X
        CLC
        ADC #$07                        ; -7..6 becomes 0-13
        CMP #$0E                        ; 14 = 7 on either side
        BCC @free
        CLC
@move_y:
        LDA shot_y,X                    ; y
        ADC shot_vy,X
        STA shot_y,X
@check_y:
        LDA shot_y,X
        CMP #$E0                        ; below the screen?
        BCC Object_NoUpdate
@free:
        LSR shot_flags,X                ; off screen: free the slot (bit 7 moves to bit 6)

; Handler that does nothing.
Object_NoUpdate:                        ; $9014
        RTS

; Update and move the 32 enemies, then draw them from a rotating slot.
Enemies_Update:                         ; $9015
        LDA paused
        BNE @when_paused
        LDX #$00
@next_slot1:
        LDA enemy_flags,X
        BPL @next1
        JSR Enemy_CallUpdate
        JSR Enemy_Move
@next1:
        INX
        CPX #ENEMY_SLOTS
        BNE @next_slot1
@when_paused:
        LDA a:enemy_draw_start          ; drawing starts four slots further each frame
        CLC
        ADC #$04                        ; four slots on
        CMP #ENEMY_SLOTS
        BCC @start
        SBC #ENEMY_SLOTS
@start:
        STA a:enemy_draw_start
        TAX
@next_slot2:
        LDA enemy_flags,X
        BPL @next2
        JSR Enemy_Draw
@next2:
        INX
        CPX #ENEMY_SLOTS
        BNE @same_slot
        LDX #$00
@same_slot:
        CPX a:enemy_draw_start
        BNE @next_slot2
        RTS

; Jump to the handler for enemy X.
Enemy_CallUpdate:                       ; $904E
        LDA enemy_type,X
        ASL A
        TAY
        LDA Enemy_UpdateTable,Y
        STA ptr
        LDA Enemy_UpdateTable+1,Y
        STA ptr+1
        JMP (ptr)

; Draw enemy X.
Enemy_Draw:                             ; $9060
        LDA enemy_y,X
        STA draw_y
        LDA enemy_x,X
        STA draw_x
        LDA enemy_type,X
        ASL A
        TAY
        LDA Enemy_FramesTable,Y
        STA ptr
        LDA Enemy_FramesTable+1,Y
        STA ptr+1
        LDA enemy_frame,X
        ASL A
        TAY
        LDA enemy_flags,X
        JMP Sprite_Draw

; Move enemy X and free it when it leaves the screen.
Enemy_Move:                             ; $9083
        LDA enemy_flags,X
        ASL A
        ASL A
        BMI @check_y                    ; OBJ_STILL: only the edge test
        ASL A
        BMI @coarse                     ; OBJ_COARSE: whole pixels
        LDA enemy_x_frac,X
        ADC enemy_vx_frac,X
        STA enemy_x_frac,X
        LDA enemy_x,X                   ; left or right edge
        ADC enemy_vx,X
        STA enemy_x,X
        CLC                             ; within 7 pixels of the left or right edge?
        ADC #$07                        ; -7..6 becomes 0-13
        CMP #$0E                        ; 14 = 7 on either side
        BCC @free
        LDA enemy_y_frac,X
        CLC
        ADC enemy_vy_frac,X
        STA enemy_y_frac,X
        JMP @move_y
@coarse:
        LDA enemy_x,X
        ADC enemy_vx,X
        STA enemy_x,X
        CLC
        ADC #$07                        ; -7..6 becomes 0-13
        CMP #$0E                        ; 14 = 7 on either side
        BCC @free
        CLC
@move_y:
        LDA enemy_y,X
        ADC enemy_vy,X
        STA enemy_y,X
@check_y:
        LDA enemy_y,X
        CMP #$D8                        ; covered by the status bar?
        BCC @exit
@free:
        LSR enemy_flags,X               ; free the slot
@exit:
        RTS

; Update, move and draw the 32 enemy bullets, starting at a rotating slot.
Bullets_Update:                         ; $90D6
        LDA a:bullet_draw_start
        CLC
        ADC #$04                        ; four slots on
        CMP #BULLET_SLOTS
        BCC @start
        SBC #BULLET_SLOTS
@start:
        STA a:bullet_draw_start
        TAX
@loop:
        LDA paused
        BNE @when_paused
        LDA bullet_flags,X
        BPL @next
        JSR Bullet_CallUpdate
        JSR Bullet_Move
@when_paused:
        LDA bullet_flags,X
        BPL @next
        JSR Bullet_Draw
@next:
        INX
        CPX #BULLET_SLOTS
        BNE @same_slot
        LDX #$00
@same_slot:
        CPX a:bullet_draw_start
        BNE @loop
        RTS

; Jump to the handler for bullet X.
Bullet_CallUpdate:                      ; $910A
        LDY bullet_type,X
        LDA Bullet_UpdateTableLo,Y
        STA ptr
        LDA Bullet_UpdateTableHi,Y
        STA ptr+1
        JMP (ptr)

; Draw bullet X.
Bullet_Draw:                            ; $911A
        LDA bullet_y,X
        STA draw_y
        LDA bullet_x,X
        STA draw_x
        LDY bullet_type,X
        LDA Bullet_FramesTableLo,Y
        STA ptr
        LDA Bullet_FramesTableHi,Y
        STA ptr+1
        LDA bullet_frame,X
        ASL A
        TAY
        LDA bullet_flags,X
        JMP Sprite_Draw

; Move bullet X and free it when it leaves the screen.
Bullet_Move:                            ; $913C
        LDA bullet_flags,X
        ASL A
        ASL A
        BMI @check_y                    ; OBJ_STILL: only the edge test
        ASL A
        BMI @coarse                     ; OBJ_COARSE: whole pixels
        LDA bullet_x_frac,X
        ADC bullet_vx_frac,X
        STA bullet_x_frac,X
        LDA bullet_x,X
        ADC bullet_vx,X
        STA bullet_x,X
        CLC                             ; within 7 pixels of the left or right edge?
        ADC #$07                        ; -7..6 becomes 0-13
        CMP #$0E                        ; 14 = 7 on either side
        BCC @free
        LDA bullet_y_frac,X
        CLC
        ADC bullet_vy_frac,X
        STA bullet_y_frac,X
        JMP @move_y
@coarse:
        LDA bullet_x,X
        ADC bullet_vx,X
        STA bullet_x,X
        CLC
        ADC #$08                        ; -8..7 becomes 0-15
        CMP #$10                        ; 16 = 8 on either side
        BCC @free
        CLC
@move_y:
        LDA bullet_y,X
        ADC bullet_vy,X
        STA bullet_y,X
@check_y:
        LDA bullet_y,X
        CMP #$D8                        ; below the play field
        BCC @exit
@free:
        LSR bullet_flags,X              ; free the slot
@exit:
        RTS
