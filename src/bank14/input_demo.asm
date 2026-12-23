; Pad input or recorded demo input
; bank 14, $D9F0-$DA22

; Copy the pad to the game, or replay the demo stream.
; The stream is a list of pairs: buttons held, frames. The score digits, unused in a demo,
; serve as pointer (score, score+1) and frame counter (score+2).
Input_Update:                           ; $D9F0
        LDA demo_state                  ; demo?
        BMI @replay
        LDA pad_pressed
        STA game_pad_pressed
        LDA pad_held
        STA game_pad_held
        RTS
@replay:
        LDX #MMC3_PRG_A000              ; demo input is in bank 3
        LDA #BANK_DEMO
        JSR Bank_Set
        DEC score+2                     ; next entry when this one has run its frames
        BNE @same_entry
        LDA score
        CLC
        ADC #$02                        ; score doubles as the pointer to the recording: next pair
        STA score
        BCC @no_carry
        INC score+1
@no_carry:
        LDY #$01
        LDA (score),Y
        STA score+2
@same_entry:
        LDY #$00
        STY game_pad_pressed            ; recorded demos never press, they only hold
        LDA (score),Y
        STA game_pad_held
        RTS
