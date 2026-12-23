; Main flow and frame loop
; bank 14, $D406-$D7E7

; Logos, title, game, then soft reset.
Main:                                   ; $D406
        LDA #$00
        STA infinite_lives
        LDA #BANK_MENUS
        LDX #MMC3_PRG_8000
        JSR Bank_Set                    ; bank of the menu code
        JSR Logos_ShowEntry
        JSR Intro_Run
        LDA pad_held                    ; Select held: the "CHANGE LIMIT" screen first
        AND #PAD_SELECT
        BEQ @not_pressed
        LDA #BANK_MENUS
        LDX #MMC3_PRG_8000
        JSR Bank_Set
        JSR LimitSelect_RunEntry
        LDA #$00
        STA infinite_lives
        LDA pad_held                    ; all of A B Select Start Up?
        CMP #PAD_A|PAD_B|PAD_SELECT|PAD_START|PAD_UP ; ...and it ends with this combination: unlimited ships
        BNE @not_pressed
        STA infinite_lives
@not_pressed:
        JSR Title_Run
        LDA #$00
        STA MMC3_MIRRORING
        JSR Main_StartMode
        JMP Reset                       ; back to Reset; warm_boot keeps the scores

; Start the demo, sound test or game selected on the title screen.
Main_StartMode:                         ; $D444
        LDA demo_state
        BMI @demo
        LDA game_mode
        BNE @run                        ; a timed mode was chosen on the title screen
        LDA pad_held
        CMP #PAD_A|PAD_B|PAD_SELECT|PAD_START|PAD_UP
        BEQ @secret_mode
        LDA pad_held
        AND #PAD_SELECT
        BEQ @run
        LDX #MMC3_PRG_8000
        LDA #BANK_MENUS
        JSR Bank_Set                    ; sound test
        JMP SoundTest_RunEntry
@secret_mode:
        LDA #MODE_ZANKI                 ; all five buttons: the hidden Zanki Attack
        STA game_mode                   ; Zanki Attack
@run:
        JMP Game_Run
@demo:
        JMP Demo_Run

; Fly-in title letters; A, B or Start skips.
Intro_Run:                              ; $D46D
        LDA #$01
        STA MMC3_MIRRORING              ; horizontal arrangement for the two title halves
        LDA #BANK_MENUS
        LDX #MMC3_PRG_8000
        JSR Bank_Set
        LDA #$05                        ; Screen_5_Header
        JSR Screen_LoadLeftEntry
        LDA #$05                        ; Screen_5_Header
        JSR Screen_LoadRightEntry
        LDX #BANK_SCRIPT
        JSR Bank_SetPair
        JSR Banner_SpawnTitleEntry
        LDA #PPUCTRL_PLAYFIELD
        STA ppuctrl_shadow
        LDA #239                        ; the picture starts one line down, as sprites do
        STA scroll_y
        JSR FadeIn
        LDX #30                         ; half a second
        JSR WaitFrames
        LDY #$02                        ; three seconds
@next_frame1:
        TYA
        PHA
        LDX #60                         ; 60 times
@next_frame2:
        TXA
        PHA
        JSR WaitFrame
        JSR Objects_Update
        LDA pad_pressed                 ; A, B or Start skips the intro
        AND #PAD_A|PAD_B|PAD_START
        BNE @pressed
        PLA
        TAX
        DEX
        BNE @next_frame2
        PLA
        TAY
        DEY
        BPL @next_frame1
        LDA pad_held
        AND #PAD_START
        BEQ @not_pressed                ; both ways lead to the same place
@not_pressed:
        JMP FadeOut
@pressed:
        PLA
        PLA
        JMP FadeOut

; no reader found: $D4C7-$D5E4
; Code without a caller: an earlier title sequence. It writes a line of large letters, scrolls it
; in, blows it up with explosions, then writes a second line. Sounds and subroutines are those of
; the finished game.
Unused_Intro:                           ; $D4C7
        LDX #ENEMY_SLOTS-1
@free_enemies:
        LSR enemy_flags,X
        DEX
        BPL @free_enemies
        LDA #$00
        JSR Unused_Intro_ClearRow
        LDY #$08
@copy1:
        LDA Unused_Intro_Text1,Y
        STA line_ppuctrl+11,Y
        ORA #$01                        ; the lower half of a letter is the next tile
        STA line_scroll_x+11,Y
        DEY
        BPL @copy1
        LDA #<$2A00
        STA ppu_dest
        LDA #>$2A00
        STA ppu_dest+1
        LDA #<$2BD0
        STA attr_dest
        LDA #>$2BD0
        STA attr_dest+1
        LDA #JOB_MAP_ROW
        STA vblank_job
        LDX #60
        JSR WaitFrames
        LDA #$26
        STA snd_request_music
        LDX #120
        JSR WaitFrames
        LDA #MUSIC_BOSS_CLEAR
        STA snd_request_music
        LDX #240                        ; four seconds of explosions
@next_frame1:
        TXA
        PHA
        JSR WaitFrame
        JSR Unused_Intro_Explosion
        JSR Objects_Update
        PLA
        TAX
        DEX
        BNE @next_frame1
        LDA #$55                        ; palette 1
        JSR Unused_Intro_ClearRow
        LDA #<$2A00
        STA ppu_dest
        LDA #>$2A00
        STA ppu_dest+1
        LDA #<$23E0
        STA attr_dest
        LDA #>$23E0
        STA attr_dest+1
        LDA #JOB_MAP_ROW
        STA vblank_job
        JSR WaitFrame
        LDA #$55
        JSR Unused_Intro_ClearRow
        LDY #$08
@copy2:
        LDA Unused_Intro_Text2,Y
        AND #$7F
        STA line_ppuctrl+11,Y
        ORA #$01
        STA line_scroll_x+11,Y
        DEY
        BPL @copy2
        LDA #<(NAMETABLE0 + 16*ROW_TILES)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES)
        STA ppu_dest+1
        LDA #<$23E0
        STA attr_dest
        LDA #>$23E0
        STA attr_dest+1
        LDA #JOB_MAP_ROW
        STA vblank_job
@next_frame2:
        JSR WaitFrame
        JSR Objects_Update
        DEC scroll_y
        BNE @next_frame2
        LDA #$27
        STA snd_request_sfx
        LDX #255
        JSR WaitFrames
        RTS

; Empty the row buffer; A = attributes.
Unused_Intro_ClearRow:                  ; $D576
        LDY #$07
@attributes:
        STA attr_row,Y
        DEY
        BPL @attributes
        LDY #$3F
        LDA #$00
@tiles:
        STA line_ppuctrl,Y
        DEY
        BPL @tiles
        RTS

; Tiles of a large font.
Unused_Intro_Text1:                     ; $D589
        .byte $40, $4C, $5C, $4E, $5E, $60, $70, $62, $40

Unused_Intro_Text2:                     ; $D592
        .byte $42, $52, $44, $54, $46, $56, $48, $58, $4A

; Up to six explosions at random places around the centre.
Unused_Intro_Explosion:                 ; $D59B
        LDA #ENEMY_SLOTS-1
        STA enemy_free_scan
        LDA #$05
        STA blast_count
@next:
        JSR FindFreeEnemy
        BMI @exit
        LDA #$00
        JSR RandomOffset
        LDA #ENEMY_EXPLOSION_BIG
        STA enemy_type,Y
        LDA vec_x
        CLC
        ADC #$80
        STA enemy_x,Y
        LDA #$00
        ADC vec_x+1
        BNE @exit                       ; off the screen
        LDA vec_y
        CLC
        ADC #$80
        STA enemy_y,Y
        LDA #$00
        ADC vec_y+1
        BNE @exit
        STA enemy_frame,Y
        STA enemy_anim,Y
        STA enemy_hp,Y
        LDA frame_counter
        AND #$01
        ORA #OBJ_ACTIVE|OBJ_STILL|OBJ_CHR1
        STA a:enemy_flags,Y
        DEC blast_count
        BPL @next
@exit:
        RTS

; Play, then show the results.
Game_Run:                               ; $D5E5
        JSR Player_Reset
        JSR Game_Play
        LDA #BANK_MENUS
        LDX #MMC3_PRG_8000
        JSR Bank_Set
        JMP Results_ShowEntry

; Play one attract demo and select the next.
Demo_Run:                               ; $D5F5
        JSR Player_Reset
        JSR Demo_Play
        LDA demo_state
        AND #$03                        ; demo number
        TAX
        LDA Demo_Next,X
        ORA #$80                        ; the next start is a demo again
        STA demo_state
        RTS

; next demo number.
Demo_Next:                              ; $D60A
        .byte $01, $02, $00

; Reset weapon, speed, charge and the four ship slots.
Player_Reset:                           ; $D60D
        LDX #$00
        STX charge
        STX option_type
        STX main_weapon_level
        STX main_weapon
        LDX #SHIP_SLOTS-1
@slot_loop:
        LDA Player_StartValues,X
        STA ship_flags,X
        LDA Player_StartTypes,X
        STA a:ship_type,X
        LDA Player_StartFrames,X
        STA ship_frame,X
        LDA Player_StartTimers,X
        STA ship_timer,X
        LDA Player_StartAux,X
        STA ship_aux,X
        LDA Player_StartTargets,X
        STA ship_target,X
        DEX
        BPL @slot_loop
        LDA #SHIP_START_X
        STA ship_x
        LDA #SHIP_START_Y
        STA ship_y
        RTS

; six RAM fields x four slots.
; Player, two options, charge glow.
Player_StartValues:                     ; $D64A
        .byte $8A, $0B, $0B, $8E

Player_StartTypes:                      ; $D64E
        .byte $00, $02, $02, $03

Player_StartFrames:                     ; $D652
        .byte $05, $08, $08, $00

Player_StartTimers:                     ; $D656
        .byte $80, $20, $60, $00

Player_StartAux:                        ; $D65A
        .byte $00, $40, $40, $00

Player_StartTargets:                    ; $D65E
        .byte $00, $FF, $FF, $00

; Main loop until game_active clears, then the end banner.
Game_Play:                              ; $D662
        JSR Stage_Init
        JSR FadeIn
        INC game_active
@next_frame1:
        JSR WaitFrame                   ; one pass per frame
        JSR Pause_Update
        JSR Game_Frame
        LDA game_active
        BNE @next_frame1
        LDA #$00                        ; the run is over: stop the bomb and pause, fade the music
        STA bomb_timer
        STA paused
        LDA #MUSIC_OVER
        STA snd_request_music
        JSR WaitFrame
        LDX #BANK_SCRIPT
        JSR Bank_SetPair
        JSR Enemies_ClearEntry
        JSR Game_Frame
        JSR WaitFrame
        LDX #BANK_SCRIPT
        JSR Bank_SetPair
        JSR Banner_SpawnEndEntry
        JSR Game_Frame
        LDY #4                          ; keep moving for five seconds
@next_frame2:
        TYA
        PHA
        LDX #60                         ; 60 times
@next_frame3:
        TXA
        PHA
        JSR WaitFrame
        JSR Game_Frame
        PLA
        TAX
        DEX
        BNE @next_frame3
        PLA
        TAY
        DEY
        BPL @next_frame2
        JMP FadeOut

; Same loop driven by recorded input; any button ends it.
; The score digits hold the demo pointer, see Input_Update.
Demo_Play:                              ; $D6B8
        JSR Stage_Init
        JSR FadeIn
        LDA demo_state
        ASL A
        TAY
        LDA Demo_Streams,Y
        STA score
        LDA Demo_Streams+1,Y
        STA score+1
        LDA #$00
        STA score+2
        INC game_active
@next_frame:
        JSR WaitFrame
        JSR Game_Frame
        LDA clock+2                     ; demo ends when the clock shows 40 seconds
        CMP #DIGIT_0+4
        BEQ @end
        LDA game_active
        BEQ @end
        LDA pad_held
        BEQ @next_frame
@end:
        LDA #$00
        STA bomb_timer
        JMP FadeOut

; recorded input per demo.
Demo_Streams:                           ; $D6EE
        .addr Demo_0_Input, Demo_1_Input, Demo_2_Input

; Start toggles pause; draw PAUSE while paused.
Pause_Update:                           ; $D6F4
        LDA a:ship_type                 ; no pause while the ship explodes or flies by itself
        BNE @cannot_pause
        LDA pad_pressed
        AND #PAD_START
        BEQ @not_pressed
        LDA #SFX_PAUSE
        STA snd_request_sfx
        LDA paused                      ; toggle
        EOR #$01
        STA paused
@not_pressed:
        LDA paused                      ; five letters: P A U S E
        BEQ @exit
        LDX #$03                        ; sprite palette 3
        LDA #$60                        ; one row in the middle of the screen
        STA sprite_y
        LDA #$6C                        ; letters 8 pixels apart
        STA sprite_x
        LDA #$8D                        ; tile: P
        JSR Oam_AddSprite
        LDA #$60                        ; same row
        STA sprite_y
        LDA #$74                        ; next letter
        STA sprite_x
        LDA #$9D                        ; tile: A
        JSR Oam_AddSprite
        LDA #$60                        ; same row
        STA sprite_y
        LDA #$7C                        ; next letter
        STA sprite_x
        LDA #$8F                        ; tile: U
        JSR Oam_AddSprite
        LDA #$60                        ; same row
        STA sprite_y
        LDA #$84                        ; next letter
        STA sprite_x
        LDA #$9F                        ; tile: S
        JSR Oam_AddSprite
        LDA #$60                        ; same row
        STA sprite_y
        LDA #$8C                        ; next letter
        STA sprite_x
        LDA #$CF                        ; tile: E
        JSR Oam_AddSprite
@exit:
        RTS
@cannot_pause:
        LDA #$00
        STA paused
        RTS

; One frame: objects, background, collisions, stage script.
Game_Frame:                             ; $D756
        LDA #ENEMY_SLOTS-1
        STA enemy_free_scan
        LDA #BULLET_SLOTS-1
        STA bullet_free_scan
        LDA paused                      ; paused: game_frame stands still
        BNE @when_paused
        INC game_frame
@when_paused:
        JSR Objects_Update              ; objects first
        LDX #MMC3_PRG_8000
        LDA #BANK_BACKGROUND
        JSR Bank_Set
        JSR Background_UpdateEntry      ; background, then collisions
        JSR Collisions_UpdateEntry
        LDX #BANK_SCRIPT
        JSR Bank_SetPair                ; last: the stage script
        JMP Script_RunEntry

; Enemies_Update with the PRG banks saved and restored. No caller found.
Unused_UpdateEnemies:                   ; $D77C
; no reader found: $D77C-$D795
        LDA prg_r7_shadow
        PHA
        LDA prg_r6_shadow
        PHA
        LDX #BANK_OBJECTS
        JSR Bank_SetPair
        JSR Enemies_UpdateEntry
        LDX #MMC3_PRG_8000
        PLA
        JSR Bank_Set
        LDX #MMC3_PRG_A000
        PLA
        JMP Bank_Set

; Update all objects in one of four orders, then hide unused sprites.
; When there are too many sprites, a different pool loses some each time.
Objects_Update:                         ; $D796
        LDX #BANK_OBJECTS
        JSR Bank_SetPair
        LDA frame_counter
        AND #$03                        ; order 0-3
        TAY
        LDA Objects_OrderTable,Y
        STA ptr
        LDA Objects_OrderTableHi,Y
        STA ptr+1
        JSR JumpToPointer
        JMP Oam_HideRest                ; hide what was not redrawn

Objects_OrderTable:                     ; $D7B0
        .lobytes Objects_Order0, Objects_Order1, Objects_Order2, Objects_Order3

Objects_OrderTableHi:                   ; $D7B4
        .hibytes Objects_Order0, Objects_Order1, Objects_Order2, Objects_Order3

Objects_Order0:                         ; $D7B8
        JSR Ships_UpdateEntry
        JSR Bullets_UpdateEntry
        JSR Shots_UpdateEntry
        JMP Enemies_UpdateEntry

Objects_Order1:                         ; $D7C4
        JSR Bullets_UpdateEntry
        JSR Ships_UpdateEntry
        JSR Shots_UpdateEntry
        JMP Enemies_UpdateEntry

Objects_Order2:                         ; $D7D0
        JSR Ships_UpdateEntry
        JSR Enemies_UpdateEntry
        JSR Bullets_UpdateEntry
        JMP Shots_UpdateEntry

Objects_Order3:                         ; $D7DC
        JSR Ships_UpdateEntry
        JSR Enemies_UpdateEntry
        JSR Bullets_UpdateEntry
        JMP Shots_UpdateEntry
