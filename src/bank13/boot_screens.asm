; Bank entry points, boot screens and the "CHANGE LIMIT" screen
; bank 13, $8000-$80F0

; entry: Screen_LoadLeft
Screen_LoadLeftEntry:                   ; $8000
        JMP Screen_LoadLeft

; entry: Screen_LoadRight
Screen_LoadRightEntry:                  ; $8003
        JMP Screen_LoadRight

; entry: Screen_Draw
Screen_DrawEntry:                       ; $8006
        JMP Screen_Draw

; entry: Logos_Show
Logos_ShowEntry:                        ; $8009
        JMP Logos_Show

; entry: LimitSelect_Run
LimitSelect_RunEntry:                   ; $800C
        JMP LimitSelect_Run

; entry: Results_Show
Results_ShowEntry:                      ; $800F
        JMP Results_Show

; entry: SoundTest_Run
SoundTest_RunEntry:                     ; $8012
        JMP SoundTest_Run

; Show three boot screens for 120 frames each, on a cold boot only.
; Skipped after a soft reset.
Logos_Show:                             ; $8015
        LDA #WARM_BOOT_MARK             ; only after power-on
        CMP warm_boot
        BEQ @exit
        STA warm_boot
        LDA #$01
        JSR Screen_LoadLeft
        JSR FadeInEntry
        LDX #120                        ; two seconds
        JSR WaitFrames
        JSR FadeOutEntry
        LDA #$02                        ; Screen_2_Header
        JSR Screen_LoadLeft
        JSR FadeInEntry
        LDX #120                        ; two seconds
        JSR WaitFrames
        JSR FadeOutEntry
        LDA #$03                        ; Screen_3_Header
        JSR Screen_LoadLeft
        JSR FadeInEntry
        LDX #120                        ; two seconds
        JSR WaitFrames
        JSR FadeOutEntry
@exit:
        RTS

; "CHANGE LIMIT" screen: choose the score that Time Attack demands at the 2-minute mark; Start
; leaves.
LimitSelect_Run:                        ; $8050
        LDA #$06                        ; the frame with the menu font
        JSR Screen_LoadLeft
        LDA #<(NAMETABLE0 + 16*ROW_TILES + 11)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES + 11)
        STA ppu_dest+1
        LDA #<Text_ChangeLimit
        STA a:ptr
        LDA #>Text_ChangeLimit
        STA a:ptr+1
        JSR Ppu_CopyText
        JSR LimitSelect_Draw
        JSR FadeInEntry
@next_frame:
        JSR WaitFrame
        JSR LimitSelect_ReadPad
        JSR LimitSelect_Draw
        LDA pad_pressed
        AND #PAD_START
        BEQ @next_frame
        JMP FadeOutEntry

; Left/right pick the digit; Down raises its value, Up lowers it. The value stays within 1-9.
LimitSelect_ReadPad:                    ; $8082
        LDA pad_pressed
        LDX limit_digit
        LSR A                           ; carry: PAD_RIGHT
        BCC @not_right
        LDY LimitSelect_DigitRight,X
        STY limit_digit
@not_right:
        LSR A                           ; carry: PAD_LEFT
        BCC @not_left
        LDY LimitSelect_DigitLeft,X
        STY limit_digit
@not_left:
        LDX limit_value
        LSR A                           ; carry: PAD_DOWN
        BCC @not_down
        LDY LimitSelect_ValueUp-$21,X
        STY limit_value
@not_down:
        LSR A                           ; carry: PAD_UP
        BCC @exit
        LDY LimitSelect_ValueDown-$21,X
        STY limit_value
@exit:
        RTS

; Next digit for each digit; the lists overlap, so each one ends inside the following one.
LimitSelect_DigitRight:                 ; $80AF
        .byte $00, $00

LimitSelect_DigitLeft:                  ; $80B1
        .byte $01, $02, $03, $04, $05, $06, $06

; Next digit tile, one lower and one higher; first entry = DIGIT_0+1. The first list runs on into
; the second.
LimitSelect_ValueDown:                  ; $80B8
        .byte $21, $21

LimitSelect_ValueUp:                    ; $80BA
        .byte $22, $23, $24, $25, $26, $27, $28, $29, $29

; Queue the limit digits for NMI.
LimitSelect_Draw:                       ; $80C3
        LDX #6                          ; 7 times
        LDA #DIGIT_0
@loop:
        STA line_ppuctrl,X
        DEX
        BPL @loop
        LDA limit_value
        LDY limit_digit
        LDX LimitSelect_Column,Y
        STA line_ppuctrl,X
        LDA #<(NAMETABLE0 + 18*ROW_TILES + 14)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 18*ROW_TILES + 14)
        STA ppu_dest+1
        LDA #7                          ; seven digits
        STA ppu_count
        LDA #JOB_BUFFER
        STA vblank_job
        RTS

; text column per digit position.
LimitSelect_Column:                     ; $80EA
        .byte $06, $05, $04, $03, $02, $01, $00
