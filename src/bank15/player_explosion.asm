; Loss of a ship
; bank 15, $FA31-$FAE8

; Type 1: explosion, then lose a ship and respawn.
; Also used by the options and the glow, which just disappear at the end.
Ship_UpdateExploding:                   ; $FA31
        INC ship_timer,X
        LDA ship_timer,X
        LSR A                           ; one frame per 16 ticks
        LSR A
        LSR A
        LSR A
        STA ship_frame,X
        CMP #$04                        ; after 64 ticks it is over
        BNE @still_exploding
        STA ship_flags,X
        CPX #$00
        BNE @exit1
        LDA infinite_lives              ; cheat at power-on
        BNE @respawn
        LDA demo_state                  ; demo
        BMI @respawn
        DEC lives                       ; one ship less
        LDA lives
        CMP #$FF                        ; went below 0
        BEQ @no_ships_left
@respawn:
        LDA ship_target                 ; the option target survives the reset
        PHA
        JSR Player_Reset                ; start values again, then invincible
        PLA
        STA ship_target
        LDA ship_flags
        ORA #SHIP_INVINCIBLE
        STA ship_flags
@exit1:
        RTS
@no_ships_left:
        STX game_active                 ; last ship: the run is over
@loop:
        RTS
@still_exploding:
        CPX #$00
        BNE @loop
        LDY #$0F                        ; one more piece of debris per frame while there are free shots
@next_slot:
        LDA a:shot_flags,Y
        BPL @inactive
        DEY
        BPL @next_slot
        RTS
@inactive:
        LDA #$01                        ; debris around the wreck
        JSR RandomOffset
        LDA vec_x
        CLC
        ADC ship_x
        STA shot_x,Y
        LDA #$00
        STA shot_frame,Y
        STA shot_var,Y
        ADC vec_x+1                     ; skip it when it falls off the screen
        BNE @exit2
        LDA vec_y
        CLC
        ADC ship_y
        STA shot_y,Y
        LDA #$00
        ADC vec_y+1
        BNE @exit2
        LDA game_frame                  ; two palettes in turn
        AND #$01
        ORA #$AE                        ; active, slot 3, palette 2 or 3
        STA a:shot_flags,Y
        LDA #SHOT_DEBRIS
        STA shot_type,Y
@exit2:
        RTS

; Explosion debris.
ShotDebris_Update:                      ; $FAB6
        INC shot_var,X
        LDA shot_var,X
        CMP #$08                        ; 8 ticks
        BEQ @done
        LSR A
        STA shot_frame,X
        RTS
@done:
        LSR shot_flags,X
        RTS

; square = A * A / 2.
;   In: A
;   Out: square (16-bit)
;   Changes: A; Y is kept
; Shift and add, then halved: the result is A * A / 2.
Square:                                 ; $FAC8
        STY save_y
        STA factor
        STA square+1
        LDA #$00
        LDY #$07                        ; 8 times
@loop:
        ASL A
        ROL square+1
        BCC @next
        CLC
        ADC factor
        BCC @next
        INC square+1
@next:
        DEY
        BPL @loop
        LSR square+1
        ROR A
        STA square
        LDY save_y
        RTS
