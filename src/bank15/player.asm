; Player ship
; bank 15, $F321-$F458

; Type 3: charge glow above the player.
Ship_UpdateCharge:                      ; $F321
        LDA charge                      ; one picture per 16 steps of charge
        LSR A
        LSR A
        LSR A
        LSR A
        STA ship_frame,X
        LDA ship_x
        STA ship_x,X
        LDA ship_y
        SEC
        SBC #16                         ; 16 pixels ahead of the ship
        STA ship_y,X
        RTS

; Type 4: fly to the end position without input.
Ship_UpdateAutopilot:                   ; $F33A
        JSR Ship_AutoX
        JSR Ship_AutoY
        JSR Ship_TiltCenter
        LDA #$00                        ; hide everything else: the ship gets the first 16 sprites
        STA oam_cursor
        LDA #$40                        ; room for all 64 sprites
        STA oam_limit

Ship_AutopilotDone:                     ; $F34B
        JMP Ship_UpdateInvincible

; One pixel per frame toward the start column.
Ship_AutoX:                             ; $F34E
        LDA ship_x
        CMP #SHIP_START_X
        BEQ Ship_AutopilotDone
        BCS @go_left
        INC ship_x
        RTS
@go_left:
        DEC ship_x
        RTS

; One pixel per frame toward the start row.
Ship_AutoY:                             ; $F35F
        LDA ship_y
        CMP #SHIP_START_Y
        BEQ Ship_AutopilotDone
        BCS @go_up
        INC ship_y
        RTS
@go_up:
        DEC ship_y
        RTS

; Type 0: movement, speed select, weapon, invincibility blink.
Ship_UpdatePlayer:                      ; $F370
        LDY ship_speed                  ; frame depends on speed and direction
        LDA game_pad_held
        AND #PAD_LEFT|PAD_RIGHT
        TAX
        LDA Ship_MoveTable,X
        STA ptr
        LDA Ship_MoveTableHi,X
        STA ptr+1
        JSR JumpToPointer
        LDA game_pad_held
        LSR A                           ; PAD_DOWN and PAD_UP into bits 1-0
        LSR A
        AND #$03                        ; two direction bits
        TAX
        LDA Ship_MoveTableY,X           ; then up/down
        STA ptr
        LDA Ship_MoveTableYHi,X
        STA ptr+1
        JSR JumpToPointer
        LDX #$00
        JSR Ship_UpdateFire             ; X = 0
        LDA game_pad_pressed            ; Select
        AND #PAD_SELECT
        BEQ Ship_UpdateInvincible
        LDA #SFX_SPEED
        STA snd_request_sfx
        INC ship_speed                  ; 0-7; the table goes up and down again
        LDA ship_speed
        AND #$07                        ; eight speed steps
        STA ship_speed

; Count down the invincibility and blink meanwhile.
Ship_UpdateInvincible:                  ; $F3AF
        LDA ship_timer                  ; invincible after respawn
        BEQ Ship_QueueProbe
        DEC ship_timer
        BEQ @over
        AND #$03                        ; change the palette every 4th frame
        BNE Ship_QueueProbe
        LDA ship_flags
        EOR #OBJ_PAL1
        STA ship_flags
        JMP Ship_QueueProbe
@over:
        LDA ship_flags                  ; clear invincibility
        AND #<~(SHIP_INVINCIBLE|OBJ_PAL1)
        STA ship_flags

; Queue the background probe under the ship.
Ship_QueueProbe:                        ; $F3CC
        LDA ship_x
        STA probe_x
        LDA ship_y
        STA probe_y
        JSR Probe_Address
        LDA probe_x
        STA ship_probe
        LDA probe_y
        STA ship_probe+1
        RTS

; handlers for left/right then up/down.
Ship_MoveTable:                         ; $F3E4
        .lobytes Ship_TiltCenter, Ship_MoveRight, Ship_MoveLeft

Ship_MoveTableY:                        ; $F3E7
        .lobytes Ship_MoveNone, Ship_MoveDown, Ship_MoveUp, Ship_MoveNone

Ship_MoveTableHi:                       ; $F3EB
        .hibytes Ship_TiltCenter, Ship_MoveRight, Ship_MoveLeft

Ship_MoveTableYHi:                      ; $F3EE
        .hibytes Ship_MoveNone, Ship_MoveDown, Ship_MoveUp, Ship_MoveNone

; Frame 5 is level, 0 full left, 10 full right.
Ship_TiltCenter:                        ; $F3F2
        LDA ship_frame
        CMP #$05                        ; frame 5 = level
        BEQ @exit
        BCS @tilt_left
        INC ship_frame
        RTS
@tilt_left:
        DEC ship_frame
@exit:
        RTS

; Y = ship_speed in all four.
Ship_MoveRight:                         ; $F403
        LDA ship_x
        SEC                             ; carry adds one more pixel
        ADC Ship_SpeedTable,Y
        CMP #SHIP_MAX_X
        BCC @in_range
        LDA #SHIP_MAX_X
@in_range:
        STA ship_x
        LDA ship_frame
        CMP #$0A                        ; full tilt
        BEQ @exit
        INC ship_frame
@exit:
        RTS

Ship_MoveLeft:                          ; $F41E
        LDA ship_x
        CLC                             ; borrow takes one more pixel
        SBC Ship_SpeedTable,Y
        CMP #SHIP_MIN_X
        BCS @in_range
        LDA #SHIP_MIN_X
@in_range:
        STA ship_x
        LDA ship_frame
        BEQ @exit
        DEC ship_frame
@exit:
        RTS

Ship_MoveDown:                          ; $F437
        LDA ship_y
        SEC
        ADC Ship_SpeedTable,Y
        CMP #SHIP_MAX_Y
        BCC @in_range
        LDA #SHIP_MAX_Y
@in_range:
        STA ship_y
        RTS

Ship_MoveUp:                            ; $F448
        LDA ship_y
        CLC
        SBC Ship_SpeedTable,Y
        CMP #SHIP_MIN_Y
        BCS @in_range
        LDA #SHIP_MIN_Y
@in_range:
        STA ship_y

Ship_MoveNone:                          ; $F458
        RTS
