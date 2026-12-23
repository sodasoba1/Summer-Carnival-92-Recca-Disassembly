; Title menu
; bank 14, $DA23-$DC7F

; Title menu. Sets game_mode, or starts the demo after a timeout.
Title_Run:                              ; $DA23
        LDA #$01                        ; the logo is in the left screen, the menu in the right one
        STA MMC3_MIRRORING
        LDA #BANK_MENUS
        LDX #MMC3_PRG_8000
        JSR Bank_Set
        LDA #$07                        ; Screen_7_Header
        JSR Screen_LoadRightEntry
        LDY start_stage                 ; another logo from Area 1 on
        LDA Title_ScreenTable,Y
        JSR Screen_LoadLeftEntry
        LDA #<(NAMETABLE0 + 18*ROW_TILES + 11)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 18*ROW_TILES + 11)
        STA ppu_dest+1
        LDA #<Text_NormalGame
        STA a:ptr
        LDA #>Text_NormalGame
        STA a:ptr+1
        JSR Ppu_CopyText
        LDA #<(NAMETABLE0 + 20*ROW_TILES + 11)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 20*ROW_TILES + 11)
        STA ppu_dest+1
        LDA #<Text_ScoreAttack
        STA a:ptr
        LDA #>Text_ScoreAttack
        STA a:ptr+1
        JSR Ppu_CopyText
        LDA #<(NAMETABLE0 + 22*ROW_TILES + 11)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 22*ROW_TILES + 11)
        STA ppu_dest+1
        LDA #<Text_TimeAttack
        STA a:ptr
        LDA #>Text_TimeAttack
        STA a:ptr+1
        JSR Ppu_CopyText
        LDA #<(NAMETABLE0 + 25*ROW_TILES + 9)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 25*ROW_TILES + 9)
        STA ppu_dest+1
        LDA #<Text_CreditTop
        STA a:ptr
        LDA #>Text_CreditTop
        STA a:ptr+1
        JSR Ppu_CopyText
        LDA #<(NAMETABLE0 + 26*ROW_TILES + 9)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 26*ROW_TILES + 9)
        STA ppu_dest+1
        LDA #<Text_CreditBottom
        STA a:ptr
        LDA #>Text_CreditBottom
        STA a:ptr+1
        JSR Ppu_CopyText
        LDA #$01
        STA status_bar_on
        LDA #47                         ; replaced by Title_Effects before the screen comes on
        STA irq_latch
        LDA #<IrqLine_TitleWave
        STA irq_first_handler
        LDA #>IrqLine_TitleWave
        STA irq_first_handler+1
        LDA #$01
        STA irq_enable
        LDA #MUSIC_RECCA
        STA snd_request_music
        LDA game_mode
        LSR A                           ; start with the last mode played
        CMP #$03                        ; three entries; Zanki Attack is not listed
        BCC @store
        LDA #$00
@store:
        STA menu_cursor
        JSR Title_DrawCursor
        LDA #$80                        ; low byte 128, high byte 7: about 28 seconds
        STA title_timer
        LDA #$07                        ; high byte
        STA title_timer+1
        JSR Title_FadeInPalettes
        JSR Title_Effects
        LDA #$1E                        ; background and sprites on
        STA ppumask_shadow
        LDA ppuctrl_shadow
        ORA #$80                        ; NMI on
        STA ppuctrl_shadow
        STA PPUCTRL
@next_frame1:
        JSR WaitFrame                   ; title loop
        JSR Title_Effects
        JSR Title_MoveCursor
        JSR Title_DrawCursor
        LDA fade_state                  ; no input while it fades in
        BNE @no_choice
        LDA pad_pressed
        AND #PAD_A|PAD_B|PAD_START
        BNE @pressed
@no_choice:
        DEC title_timer                 ; 1664 frames without input start a demo
        BNE @next_frame1
        DEC title_timer+1
        BNE @next_frame1
        JSR FadeOut
        LDA #$00
        STA a:game_mode
        LDA demo_state                  ; nothing pressed: the demo is next
        ORA #$80                        ; bit 7: demo
        STA demo_state
        RTS
@pressed:
        LDA #SFX_START
        STA snd_request_sfx
        LDX #$0F                        ; blink the cursor 15 times
@blink:
        TXA
        PHA
        JSR WaitFrame
        JSR Title_Effects
        JSR Title_DrawCursor
        JSR WaitFrame
        JSR Title_Effects
        JSR Title_DrawCursor
        JSR WaitFrame
        JSR Title_Effects
        JSR Oam_HideRest
        JSR WaitFrame
        JSR Title_Effects
        JSR Oam_HideRest
        PLA
        TAX
        DEX
        BNE @blink
        JSR FadeOut
        LDA menu_cursor
        ASL A                           ; menu line * 2 = mode
        STA game_mode
        LDA demo_state
        AND #$7F                        ; no demo
        STA demo_state
        RTS

; screen per start_stage.
Title_ScreenTable:                      ; $DB59
        .byte $00, $00, $00, $00, $08, $08, $08, $08, $08, $08, $08, $00

Title_MoveCursor:                       ; $DB65
        LDX menu_cursor
        LDA pad_pressed
        LSR A                           ; skip PAD_RIGHT and PAD_LEFT
        LSR A
        STA pad_bits
        LSR pad_bits                    ; PAD_DOWN
        BCC @not_down
        LDA Title_CursorDown,X
        TAX
        BCS @moved
@not_down:
        LSR pad_bits                    ; PAD_UP
        BCC @not_up
        LDA Title_CursorUp,X
        TAX
        BCS @moved
@not_up:
        LSR pad_bits                    ; PAD_START
        LSR pad_bits                    ; PAD_SELECT: as Down
        BCC @store
        LDA Title_CursorDown,X
        TAX
@moved:
        LDA #SFX_CURSOR
        STA snd_request_sfx
@store:
        STX menu_cursor
        RTS

Title_DrawCursor:                       ; $DB92
        LDX menu_cursor
        LDA Title_CursorY,X
        STA sprite_y
        LDA #$4F                        ; left of the menu
        STA sprite_x
        LDA #$2D                        ; arrow
        LDX #$03                        ; sprite palette 3
        JSR Oam_AddSprite
        JMP Oam_HideRest

; Next menu line for Up, next line for Down (the first list runs on into the second), cursor Y.
Title_CursorUp:                         ; $DBA7
        .byte $02, $00

Title_CursorDown:                       ; $DBA9
        .byte $01, $02, $00

Title_CursorY:                          ; $DBAC
        .byte $90, $A0, $B0

; Palette fades and logo raster effect.
; With the second logo the two halves are shown in turn: odd frames the waving logo.
Title_Effects:                          ; $DBAF
        LDX #MMC3_PRG_8000
        LDA #BANK_BACKGROUND
        JSR Bank_Set
        JSR Palette_FadeEntry
        LDY start_stage
        LDA Title_ScreenTable,Y
        BEQ @menu_half
        LDA frame_counter
        LSR A
        BCS @logo_half
@menu_half:
        LDA #$00
        STA scroll_y
        LDA #$7F                        ; menu starts at line 127
        STA irq_latch
        LDA #<Irq_TitleMenu
        STA irq_first_handler
        LDA #>Irq_TitleMenu
        STA irq_first_handler+1
        RTS
@logo_half:
        LDA #239                        ; lower half of the arrangement: the logo picture
        STA scroll_y
        LDA #$4F                        ; wave starts at line 79
        STA irq_latch
        LDA #<IrqLine_TitleWave
        STA irq_first_handler
        LDA #>IrqLine_TitleWave
        STA irq_first_handler+1
        JMP Title_WaveEntry

; "NORMAL GAME"
Text_NormalGame:                        ; $DBEA
        ; "NORMAL GAME"
        .byte $0E, $0F, $12, $0D, $01, $0C, $00, $07, $01, $0D, $05
        .byte $FF

; "SCORE ATTACK"
Text_ScoreAttack:                       ; $DBF6
        ; "SCORE ATTACK"
        .byte $13, $03, $0F, $12, $05, $00, $01, $14, $14, $01, $03, $0B
        .byte $FF

; "TIME ATTACK"
Text_TimeAttack:                        ; $DC03
        ; "TIME ATTACK"
        .byte $14, $09, $0D, $05, $00, $01, $14, $14, $01, $03, $0B
        .byte $FF

; no reader found: $DC0F-$DC1B
; Menu entries that the title screen leaves out: both modes are started with button codes.
Unused_Text_ZankiAttack:                ; $DC0F
        ; "ZANKI ATTACK"
        .byte $1A, $01, $0E, $0B, $09, $00, $01, $14, $14, $01, $03, $0B
        .byte TEXT_END

; no reader found: $DC1C-$DC26
Unused_Text_SoundTest:                  ; $DC1C
        ; "SOUND TEST"
        .byte $13, $0F, $15, $0E, $04, $00, $14, $05, $13, $14
        .byte TEXT_END

; All four background palettes from black.
Title_FadeInPalettes:                   ; $DC27
        LDX #$03                        ; 4 times
@loop:
        LDA #FADE_IN
        STA fade_state,X
        LDA #FADE_START
        STA fade_level,X
        DEX
        BPL @loop
        RTS

; no reader found: $DC37-$DC7F
; Zeros before the NMI handler.
        .res 73, $00
