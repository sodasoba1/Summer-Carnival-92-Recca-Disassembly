; Setup before a run
; bank 14, $D7E8-$D9EF

; Reset per-run state and draw the first map.
Stage_Init:                             ; $D7E8
        LDX #BANK_SCRIPT
        JSR Bank_SetPair
        JSR Script_InitEntry
        LDX #3                          ; 4 times
        LDA #$00
@fade_loop:
        STA fade_state,X
        STA fade_level,X
        DEX
        BPL @fade_loop
        JSR Status_Init
        JSR Stage_InitChr
        LDX #ENEMY_SLOTS-1
@free_enemies:
        LSR enemy_flags,X               ; clears the active bit
        LSR bullet_flags,X
        DEX
        BPL @free_enemies
        LDX #SHOT_SLOTS-1
@free_shots:
        LSR shot_flags,X
        DEX
        BPL @free_shots
        LDX #$00
        STX end_message
        STX paused
        STX bullet_draw_start
        STX enemy_draw_start
        STX shot_draw_start
        STX frame_counter
        STX bomb_timer
        STX homing_scan
        STX solid_bg_on
        STX ship_timer
        STX item_kills
        STX current_music
        INX
        STX scroll_speed
        LDA #$03                        ; the script runs every 4th frame
        STA script_speed_mask
        JSR Stage_DrawFirstMap
        LDA #$00
        STA scroll_speed
        RTS

; Draw one screen of map 0.
Stage_DrawFirstMap:                     ; $D842
        LDA #$00
        STA map_bank
        LDA #<Map00_FirstPages
        STA map_pages
        LDA #>Map00_FirstPages
        STA map_pages+1
        LDA #<Map00_Blocks
        STA map_blocks
        LDA #>Map00_Blocks
        STA map_blocks+1
        LDA #<Map00_BlockTiles
        STA map_block_tiles
        LDA #>Map00_BlockTiles
        STA map_block_tiles+1
        LDA #<Map00_BlockAttrs
        STA map_block_attrs
        LDA #>Map00_BlockAttrs
        STA map_block_attrs+1
        LDA #<Map_Solid0
        STA map_solid
        LDA #>Map_Solid0
        STA map_solid+1
        LDA #$40                        ; CHR banks of the starfield
        STA mmc3_chr_shadow
        LDA #$42                        ; second bank of the pair
        STA mmc3_chr_shadow+1
        LDA #$00
        STA stage_scroll
        LDA #$0F                        ; 16 pages from the end
        STA stage_scroll+1
        LDX #MMC3_PRG_8000
        LDA #BANK_BACKGROUND
        JSR Bank_Set
        INX
        LDA map_bank
        JSR Bank_Set
        LDA #COLOR_BLACK
        STA palette_target
        LDY #$08                        ; 9 times
@palette_loop:
        LDA Map00_Palette,Y
        STA palette_target+1,Y
        DEY
        BPL @palette_loop
        LDA stage_scroll+1
        PHA
        LDA stage_scroll
        PHA
        SEC                             ; start one row below the screen and work upward
        SBC #$10                        ; one row
        STA stage_scroll
        BCS @no_borrow
        DEC stage_scroll+1
@no_borrow:
        LDA #15                         ; rows to draw
        STA scroll_x
@row_loop:
        LDA #$00
        STA attr_dest+1
        LDA stage_scroll
        SEC
        SBC #$10                        ; row above
        STA row_pos
        TAY
        LDA stage_scroll+1
        SBC #$00
        STA row_pos+1
        JSR MapPos_ToScrollY
        STA row_nt
        JSR Map_BuildRowEntry
        LDA #<line_ppuctrl
        STA ptr
        LDA #>line_ppuctrl
        STA ptr+1
        LDA #64                         ; two rows of 32 tiles
        STA ppu_count
        JSR Ppu_CopyBlock
        LDY stage_scroll
        LDA stage_scroll+1
        JSR MapPos_ToScrollY
        AND #$10                        ; one attribute row covers two map rows: every second time
        BEQ @no_attributes
        JSR Map_BuildAttrEntry
        LDA #<attr_row
        STA ptr
        LDA #>attr_row
        STA ptr+1
        LDA attr_dest
        STA ppu_dest
        LDA attr_dest+1
        STA ppu_dest+1
        LDA #$08                        ; one attribute row
        STA ppu_count
        JSR Ppu_CopyBlock
@no_attributes:
        LDA stage_scroll
        CLC
        ADC #$10                        ; one row
        STA stage_scroll
        BCC @no_carry
        INC stage_scroll+1
@no_carry:
        DEC scroll_x
        BNE @row_loop
        LDA #$00
        STA attr_dest+1
        PLA
        STA stage_scroll
        TAY
        PLA
        STA stage_scroll+1
        JSR MapPos_ToScrollY
        STA scroll_y
        LDA #PPUCTRL_PLAYFIELD
        STA ppuctrl_shadow
        RTS

; CHR banks and sprite palettes that stay the same for the whole run.
Stage_InitChr:                          ; $D920
        LDA demo_state
        ASL A                           ; bit 7 of demo_state: demo?
        LDA #$00
        ROL A
        TAY
        LDA Stage_ItemChr,Y
        STA mmc3_chr_shadow+4
        LDA #$05                        ; sprite bank shared by all stages
        STA mmc3_chr_shadow+5
        LDX #$05                        ; 6 times
@loop:
        LDA #COLOR_BLACK
        STA palette+13,X                ; palettes 0 and 1 belong to the enemies
        STA palette_target+13,X
        LDA Stage_SpritePalettes,X      ; 2 and 3 are fixed
        STA palette+19,X
        STA palette_target+19,X
        DEX
        BPL @loop
        RTS

Stage_SpritePalettes:                   ; $D948
        .byte $30, $21, $02, $30, $16, $06

; CHR bank R4 for game/demo.
Stage_ItemChr:                          ; $D94E
        .byte $04, $2B

; Clear both nametables, reset score/clock/lives, draw the status bar.
Status_Init:                            ; $D950
        JSR Ppu_ClearNametables
        LDY game_mode
        LDA Status_StartLives,Y
        STA lives
        LDA #2                          ; normal speed
        STA ship_speed
        LDX #$05                        ; 6 times
        LDA #DIGIT_0
@clock_loop:
        STA clock,X
        DEX
        BPL @clock_loop
        LDA #$00
        STA game_active
        LDX #$07                        ; 8 times
        LDA #DIGIT_0
@score_loop:
        STA score,X
        DEX
        BPL @score_loop
        LDX #$02                        ; 3 times
@palette_loop:
        LDA Status_Palette,X
        STA palette_target+10,X
        STA palette+10,X
        DEX
        BPL @palette_loop
        LDX #MMC3_PRG_8000
        LDA #BANK_BACKGROUND
        JSR Bank_Set
        JSR StatusRow_BuildTopEntry
        LDA #<(NAMETABLE1 + 28*ROW_TILES)
        STA ppu_dest
        LDA #>(NAMETABLE1 + 28*ROW_TILES)
        STA ppu_dest+1
        LDA #$20                        ; one row of tiles
        STA ppu_count
        LDA #<status_row
        STA ptr
        LDA #>status_row
        STA ptr+1
        JSR Ppu_CopyBlock
        JSR StatusRow_BuildBottomEntry
        LDA #<(NAMETABLE1 + 29*ROW_TILES)
        STA ppu_dest
        LDA #>(NAMETABLE1 + 29*ROW_TILES)
        STA ppu_dest+1
        LDA #$20                        ; one row of tiles
        STA ppu_count
        LDA #<status_row
        STA ptr
        LDA #>status_row
        STA ptr+1
        JSR Ppu_CopyBlock
        LDA #<$27C0
        STA ppu_dest
        LDA #>$27C0
        STA ppu_dest+1
        LDA #$40                        ; attributes of the bottom: palette 3
        STA ppu_count
        LDA #$FF                        ; palette 3 for every block
        JSR Ppu_Fill
        LDA #IRQ_PLAYFIELD_LINE
        STA irq_latch
        LDA #<Irq_PlayfieldEnd
        STA irq_first_handler
        LDA #>Irq_PlayfieldEnd
        STA irq_first_handler+1
        LDX #$00
        STX scroll_effect
        STX effect_level
        STX effect_ready
        INX
        STX irq_enable
        STX status_bar_on
        RTS

; lives per game_mode.
Status_StartLives:                      ; $D9E8
        .byte $04, $04, $04, $04, $04, $04, $31, $31
