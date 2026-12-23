; Map scrolling, background effects and palette fades
; bank 12, $871D-$8BBD

; Status bar, scrolling, background effect and palette fades.
Background_Update:                      ; $871D
        JSR StatusRow_Update
        JSR Map_Scroll
        LDA frame_counter
        AND #$07                        ; eight tasks in turn
        ASL A
        TAY
        LDA Background_Tasks,Y
        STA ptr
        LDA Background_Tasks+1,Y
        STA ptr+1
        JMP (ptr)

; no reader found: $8736-$8738
; An RTS and two bytes, probably the end of an older table.
        .byte $60, $88, $8A

; per-frame task by frame_counter AND 7.
Background_Tasks:                       ; $8739
        .addr ScrollEffect_None, Palette_UpdateFades, ScrollEffect_None, ScrollEffect_None
        .addr ScrollEffect_None, ScrollEffect_None, ScrollEffect_None, ScrollEffect_None

; Shared RTS.
ScrollEffect_None:                      ; $8749
        RTS

; Run the scroll effect while the map is stopped, else scroll down the map.
Map_Scroll:                             ; $874A
        LDA scroll_speed
        BNE Map_ScrollUp
        LDY scroll_effect               ; the map stands still
        LDA ScrollEffect_Table,Y
        STA ptr
        LDA ScrollEffect_TableHi,Y
        STA ptr+1
        JMP (ptr)

; Advance stage_scroll by scroll_speed and carry background-attached enemies along.
Map_ScrollUp:                           ; $875D
        LDA paused
        BNE Map_QueueRow_Exit
        LDX #ENEMY_SLOTS-1              ; objects on the ground move with the map
@next_slot:
        LDA enemy_flags,X
        BPL @next
        ASL A                           ; bit 6: ENEMY_SCROLLS
        BPL @next
        LDA enemy_y,X
        CLC
        ADC scroll_speed
        STA enemy_y,X
@next:
        DEX
        BPL @next_slot
        LDA scroll_speed
        BMI Map_ScrollDown              ; scrolls the other way
        LDA stage_scroll                ; scroll position goes down to 0
        SEC
        SBC scroll_speed
        STA stage_scroll
        LDA stage_scroll+1
        SBC #$00
        STA stage_scroll+1
        BCS @send_row                   ; passed the end?
        LDA #$00                        ; end of the map
        STA stage_scroll
        STA stage_scroll+1
        STA scroll_speed
@send_row:
        LDY stage_scroll
        STY row_pos
        LDA stage_scroll+1
        STA row_pos+1
        JSR MapPos_ToScrollY            ; screen row that shows this map row
        STA row_nt

; Build the next 16-pixel row when a new one comes into view.
Map_QueueRow:                           ; $879E
        LDA stage_scroll                ; crossed a 16-pixel line?
        AND #$F0                        ; 16-pixel line
        CMP map_last_row
        BEQ @set_scroll
        LDA map_bank
        LDX #MMC3_PRG_A000
        JSR Bank_Set                    ; map bank
        JSR Map_BuildAttr
        JSR Map_BuildRow
        LDA #JOB_MAP_ROW
        STA vblank_job
        LDA stage_scroll                ; remember the line
        AND #$F0                        ; 16-pixel line
        STA map_last_row
@set_scroll:
        LDY stage_scroll
        LDA stage_scroll+1
        JSR MapPos_ToScrollY
        STA scroll_y

Map_QueueRow_Exit:                      ; $87C8
        RTS

; no reader found: $87C9-$87D3
; Code without a caller: go to the end of the map and stop there.
Unused_StopAtMapEnd:                    ; $87C9
        LDA #$00
        STA stage_scroll
        STA stage_scroll+1
        STA scroll_y
        STA scroll_speed
        RTS

; scroll_speed is negative: the new row comes in at the bottom.
Map_ScrollDown:                         ; $87D4
        LDA stage_scroll
        SEC
        SBC scroll_speed
        STA stage_scroll
        LDA stage_scroll+1
        SBC #$FF                        ; sign extension
        STA stage_scroll+1
        LDA stage_scroll
        CLC
        ADC #$D0                        ; 208 lines below the top
        STA row_pos
        TAY
        LDA stage_scroll+1
        ADC #$00
        STA row_pos+1
        JSR MapPos_ToScrollY
        STA row_nt
        JMP Map_QueueRow

; background effect handlers per scroll_effect, low bytes then high bytes.
ScrollEffect_Table:                     ; $87F7
        .lobytes ScrollEffect_None, ScrollEffect_WaveGrow, ScrollEffect_WaveShrink, ScrollEffect_ShakeGrow
        .lobytes ScrollEffect_ShakeShrink, ScrollEffect_WaveBoss, ScrollEffect_Split, ScrollEffect_WaveBossGrow
        .lobytes ScrollEffect_ScrollTable, ScrollEffect_None, ScrollEffect_Settle, ScrollEffect_ScrollDown
        .lobytes ScrollEffect_Drift

ScrollEffect_TableHi:                   ; $8804
        .hibytes ScrollEffect_None, ScrollEffect_WaveGrow, ScrollEffect_WaveShrink, ScrollEffect_ShakeGrow
        .hibytes ScrollEffect_ShakeShrink, ScrollEffect_WaveBoss, ScrollEffect_Split, ScrollEffect_WaveBossGrow
        .hibytes ScrollEffect_ScrollTable, ScrollEffect_None, ScrollEffect_Settle, ScrollEffect_ScrollDown
        .hibytes ScrollEffect_Drift

; Sine wave growing to full strength.
; One step stronger every 4 frames, up to 64.
ScrollEffect_WaveGrow:                  ; $8811
        LDA paused
        BNE @when_paused
        LDA game_frame
        AND #$03                        ; every 4 frames
        BNE @when_paused
        LDA effect_level
        CMP #$40                        ; full strength
        BEQ @when_paused
        INC effect_level
        LDA effect_level
        STA wave_size
        LDA #$00
        STA wave_phase
        JMP LineScroll_BuildWave
@when_paused:
        RTS

; Sine wave fading out.
ScrollEffect_WaveShrink:                ; $882F
        LDA paused
        BNE @when_paused
        LDA game_frame
        AND #$03                        ; every 4 frames
        BNE @when_paused
        LDA effect_level
        BEQ @when_paused
        DEC effect_level
        LDA effect_level
        STA wave_size
        LDA #$00
        STA wave_phase
        JMP LineScroll_BuildWave
@when_paused:
        RTS

; Alternating wave and offset, growing.
ScrollEffect_ShakeGrow:                 ; $884B
        LDA paused
        BNE @when_paused
        LDA game_frame
        AND #$03                        ; every 4 frames
        BNE @when_paused
        LDA effect_level
        CMP #$40                        ; full strength
        BEQ @when_paused
        INC effect_level
@when_paused:
        JMP ScrollEffect_Shake

; Same, fading out.
ScrollEffect_ShakeShrink:               ; $8860
        LDA paused
        BNE @when_paused
        LDA game_frame
        AND #$03                        ; every 4 frames
        BNE @when_paused
        LDA effect_level
        BEQ @when_paused
        DEC effect_level
@when_paused:
        JMP ScrollEffect_Shake

; Odd frames the full wave, even frames a weak one with another phase. Half as fast while a
; bomb is exploding.
ScrollEffect_Shake:                     ; $8873
        LDA frame_counter
        LSR A
        LDY bomb_timer
        BEQ @pick
        LSR A
@pick:
        BCC @weak
        LDA effect_level
        STA wave_size
        LDA #$00
        STA wave_phase
        JMP LineScroll_BuildWave
@weak:
        LDA effect_level
        LSR A
        LSR A
        STA wave_size
        LDA #$08                        ; phase step per line
        STA wave_phase
        JMP LineScroll_BuildWave

; Fill the per-line tables with a sine of amplitude wave_size, phase wave_phase.
LineScroll_BuildWave:                   ; $8895
        LDX #LINE_COUNT-1               ; 32 lines
@loop:
        TXA
        CLC
        ADC wave_phase
        ASL A                           ; 4 angle steps per entry
        ASL A
        LDY wave_size
        JSR MulSine
        LDA vec_x+1
        STA line_scroll_x,X
        ASL A                           ; sign picks the name table
        LDA #PPUCTRL_PLAYFIELD>>1
        ROL A
        STA line_ppuctrl,X
        DEX
        BPL @loop
        STX effect_ready                ; X = $FF: tables are ready for the IRQ
        RTS

; Grow effect_level, then as below.
ScrollEffect_WaveBossGrow:              ; $88B4
        LDA paused
        BNE ScrollEffect_WaveBoss_Exit
        LDA effect_level
        CMP #$78                        ; full strength
        BEQ ScrollEffect_WaveBoss_Exit
        CLC
        ADC #$02                        ; grows by 2
        STA effect_level

; Sine wave centred on enemy 0.
ScrollEffect_WaveBoss:                  ; $88C3
        LDX #LINE_COUNT-1
@loop:
        TXA
        ASL A
        ASL A
        LDY effect_level
        JSR MulSine
        LDA #$80                        ; scroll that puts the boss at its x
        SEC
        SBC enemy_x
        STA vec_y
        LDA #$00
        SBC #$00
        STA vec_y+1
        LDA #$00
        STA vec_x
        LDA vec_x+1                     ; sign extension
        BPL @positive
        DEC vec_x
@positive:
        LDA vec_y
        CLC
        ADC vec_x+1
        STA line_scroll_x,X
        LDA vec_y+1
        ADC vec_x
        AND #$01                        ; name table bit
        ORA #PPUCTRL_PLAYFIELD
        STA line_ppuctrl,X
        DEX
        BPL @loop
        STX effect_ready

ScrollEffect_WaveBoss_Exit:             ; $88FD
        RTS

; Move the background sideways, alternating sides, while enemy 0 is type $66.
ScrollEffect_Split:                     ; $88FE
        LDA enemy_type
        CMP #ENEMY_BOSS4_FORM2_TURRETS  ; boss gone?
        BNE @boss_gone
        LDA frame_counter
        LSR A
        LDY bomb_timer
        BEQ @pick_side
        LSR A
@pick_side:
        BCS @other_side
        LDA enemy_score
        STA scroll_x                    ; the boss uses its enemy_score as the distance
        LDA #PPUCTRL_PLAYFIELD
        STA ppuctrl_shadow
        RTS
@other_side:
        LDA enemy_score
        EOR #$FF                        ; negative
        CLC
        ADC #$01
        STA scroll_x
        LDA #PPUCTRL_PLAYFIELD|1
        STA ppuctrl_shadow
        RTS
@boss_gone:
        LDA #$00
        STA scroll_x
        LDA #PPUCTRL_PLAYFIELD|1
        STA ppuctrl_shadow
        RTS

; Scroll through a short table, then return to normal.
ScrollEffect_Settle:                    ; $8931
        LDA fade_level                  ; wait until the fade is over
        BNE @set
        LDY effect_level
        CPY #$07                        ; last entry
        BEQ @finished
        INY
        STY effect_level
@set:
        LDY effect_level
        LDA ScrollEffect_SettleValues,Y
        STA scroll_y
        RTS
@finished:
        LDA #$CF                        ; normal play field again
        STA irq_latch
        LDA #<Irq_PlayfieldEnd
        STA irq_first_handler
        LDA #>Irq_PlayfieldEnd
        STA irq_first_handler+1
        LDA #$00
        STA scroll_effect
        STA effect_level
        STA scroll_y
        RTS

ScrollEffect_SettleValues:              ; $895C
        .byte $B8, $C0, $C8, $D0, $D8, $E0, $E8, $00

; Scroll one pixel a frame, wrapping every 64.
ScrollEffect_ScrollDown:                ; $8964
        LDA paused
        BNE @when_paused
        INC scroll_y
        LDA scroll_y
        AND #$3F                        ; within 64 lines
        STA scroll_y
@when_paused:
        RTS

; Take scroll values from Raster_ScrollTable.
ScrollEffect_ScrollTable:               ; $8971
        LDA frame_counter
        AND #$0F                        ; 16 table entries
        TAY
        LDA Raster_ScrollValues,Y
        STA scroll_x
        LDA Raster_ScrollTable,Y
        STA ppuctrl_shadow
        RTS

; The whole picture follows one entry of a wave: effect_level says which.
ScrollEffect_Drift:                     ; $8981
        LDA frame_counter
        AND #$03                        ; every 4 frames
        BNE @not_this_frame
        LDA #$20                        ; gentle wave
        STA wave_size
        LDA #$00
        STA wave_phase
        JSR LineScroll_BuildWave
        LDA effect_level
        LSR A
        LSR A
        AND #$1F                        ; 32 lines in the tables
        TAY
        LDA line_ppuctrl,Y
        STA ppuctrl_shadow
        LDA line_scroll_x,Y
        STA scroll_x
@not_this_frame:
        RTS

; Wave for the title logo on alternate frames.
; Sprites and background share the picture this way.
Title_Wave:                             ; $89A4
        LDA frame_counter
        LSR A
        BCC @flat
        LDA #$60                        ; wide wave
        STA wave_size
        LDA #$08                        ; phase step per line
        STA wave_phase
        JMP LineScroll_BuildWave
@flat:
        LDA #$00
        STA wave_size
        LDA #$00
        STA wave_phase
        JMP LineScroll_BuildWave

; Step the four background palette fades.
Palette_UpdateFades:                    ; $89BF
        LDX #$03                        ; 4 times
@loop:
        LDY fade_state,X
        LDA Palette_FadeTable,Y
        STA ptr
        LDA Palette_FadeTableHi,Y
        STA ptr+1
        JSR JumpToPointer
        DEX
        BPL @loop
        RTS

; handler per fade_state, low bytes then high bytes.
Palette_FadeTable:                      ; $89D5
        .lobytes ScrollEffect_None, Palette_FadeIn, Palette_FadeOut, Palette_Pulse

Palette_FadeTableHi:                    ; $89D9
        .hibytes ScrollEffect_None, Palette_FadeIn, Palette_FadeOut, Palette_Pulse

; Step palette X toward palette_target: three colours, fade_level lower each time.
Palette_FadeIn:                         ; $89DD
        STX count
        TXA
        ASL A                           ; palette * 3
        ADC count
        TAY
        LDA #$03                        ; three colours per palette
        STA count                       ; colours left
@loop:
        LDA palette_target+1,Y
        SEC
        SBC fade_level,X
        BPL @in_range
        LDA #COLOR_BLACK
@in_range:
        STA palette+1,Y
        INY
        DEC count
        BNE @loop
        LDA fade_level,X                ; next step is brighter
        SEC
        SBC #$10                        ; one brightness step
        STA fade_level,X
        BPL @exit
        LDA #FADE_IDLE
        STA fade_state,X
@exit:
        RTS

; Step palette X toward black.
Palette_FadeOut:                        ; $8A0C
        TXA
        STA count
        ASL A
        ADC count
        TAY
        LDA #$03                        ; three colours per palette
        STA count
        STA all_black
@loop:
        LDA palette+1,Y
        SEC
        SBC #$10                        ; 16 = one step of brightness
        BCS @store
        LDA #COLOR_BLACK
        DEC all_black                   ; counts the black ones
@store:
        STA palette+1,Y
        INY
        DEC count
        BNE @loop
        LDA all_black                   ; all three black: finished
        BNE @exit
        STA fade_state,X
@exit:
        RTS

; Fade palette X out and in repeatedly.
; fade_level counts down from $40: positive = brighter, negative = darker.
Palette_Pulse:                          ; $8A35
        LDA fade_level,X
        BPL @brighter
        JSR Palette_FadeOut
        LDA fade_level,X
        SEC
        SBC #$10                        ; one brightness step
        CMP #$C0                        ; below the range: start again at the top
        BNE @in_range
        LDA #$40                        ; brightest step
@in_range:
        STA fade_level,X
        LDA #FADE_PULSE
        STA fade_state,X
        RTS
@brighter:
        JSR Palette_FadeIn
        LDA #FADE_PULSE
        STA fade_state,X
        RTS

; Build the attribute row for the current map row.
Map_BuildAttr:                          ; $8A5B
        LDA attr_dest+1                 ; wait until NMI has sent the last attribute row
        BNE Map_BuildAttr
        JSR Map_GetBlockRows
        LDY #15                         ; 16 times
@loop1:
        LDA (ptr),Y
        STA line_scroll_x,Y
        LDA (src2),Y
        STA line_scroll_x+16,Y
        DEY
        BPL @loop1
        LDX #14                         ; 15 times
@loop2:
        LDY line_scroll_x+17,X          ; four blocks per attribute byte
        LDA (map_block_attrs),Y
        ASL A
        ASL A
        LDY line_scroll_x+16,X
        ORA (map_block_attrs),Y
        ASL A
        ASL A
        LDY line_scroll_x+1,X
        ORA (map_block_attrs),Y
        ASL A
        ASL A
        LDY line_scroll_x,X
        ORA (map_block_attrs),Y
        STA attr_bits
        TXA                             ; 8 attribute bytes
        LSR A
        TAY
        LDA attr_bits
        STA attr_row,Y
        DEX
        DEX
        BPL @loop2
        LDA row_nt                      ; $23C0 + 8 * (screen row / 2)
        AND #$E0                        ; two block rows share an attribute row
        LSR A
        LSR A
        ORA #$C0                        ; $23C0 = attribute table
        STA attr_dest
        LDA #$23                        ; $23C0 = attribute table
        STA attr_dest+1
        RTS

; Point ptr and src2 at the two block rows sharing an attribute row.
; row_nt bit 4 says which half this row is; the other one lies ahead or behind it.
Map_GetBlockRows:                       ; $8AAA
        LDA scroll_speed
        BMI @backward                   ; scrolling down
        LDA row_nt
        AND #$10                        ; odd or even block row
        BNE @lower_half
        LDY row_pos+1
        LDA row_pos
        AND #$F0                        ; row within the page
        CLC
        ADC map_blocks
        STA ptr
        LDA map_blocks+1
        ADC (map_pages),Y
        STA ptr+1
        LDA row_pos
        CLC
        ADC #$10                        ; next row down
        PHA
        LDA row_pos+1
        ADC #$00
        TAY
        PLA
        AND #$F0                        ; row within the page
        CLC
        ADC map_blocks
        STA src2
        LDA map_blocks+1
        ADC (map_pages),Y
        STA src2+1
        RTS
@lower_half:
        LDY row_pos+1
        LDA row_pos
        AND #$F0                        ; row within the page
        CLC
        ADC map_blocks
        STA src2
        LDA map_blocks+1
        ADC (map_pages),Y
        STA src2+1
        LDA row_pos
        CLC
        ADC #$E0                        ; two rows up
        PHA
        LDA row_pos+1
        ADC #$00
        TAY
        PLA
        AND #$F0                        ; row within the page
        CLC
        ADC map_blocks
        STA ptr
        LDA map_blocks+1
        ADC (map_pages),Y
        STA ptr+1
        RTS
@backward:
        LDA row_nt
        AND #$10                        ; odd or even block row
        BNE @backward_lower
        LDY row_pos+1
        LDA row_pos
        AND #$F0                        ; row within the page
        CLC
        ADC map_blocks
        STA ptr
        LDA map_blocks+1
        ADC (map_pages),Y
        STA ptr+1
        LDA row_pos
        SEC
        SBC #$10                        ; one row up
        PHA
        LDA row_pos+1
        SBC #$00
        TAY
        PLA
        AND #$F0                        ; row within the page
        CLC
        ADC map_blocks
        STA src2
        LDA map_blocks+1
        ADC (map_pages),Y
        STA src2+1
        RTS
@backward_lower:
        LDY row_pos+1
        LDA row_pos
        AND #$F0                        ; row within the page
        CLC
        ADC map_blocks
        STA src2
        LDA map_blocks+1
        ADC (map_pages),Y
        STA src2+1
        LDA row_pos
        SEC
        SBC #$10                        ; one row up
        PHA
        LDA row_pos+1
        SBC #$00
        TAY
        PLA
        AND #$F0                        ; row within the page
        CLC
        ADC map_blocks
        STA ptr
        LDA map_blocks+1
        ADC (map_pages),Y
        STA ptr+1
        RTS

; Expand one row of 16 map blocks into two rows of 32 tiles.
Map_BuildRow:                           ; $8B66
        LDY row_pos+1                   ; page number, then row in the page
        LDA row_pos
        AND #$F0                        ; row within the page
        CLC
        ADC map_blocks
        STA ptr
        LDA map_blocks+1
        ADC (map_pages),Y
        STA ptr+1
        LDX #$1E                        ; 31 times
@loop:
        TXA
        LSR A
        TAY
        LDA (ptr),Y                     ; block number x 4
        LDY #$00
        STY src2+1
        ASL A
        ROL src2+1
        ASL A                           ; 4 tiles per block
        ROL src2+1
        ADC map_block_tiles
        STA src2
        LDA src2+1
        ADC map_block_tiles+1
        STA src2+1
        LDA (src2),Y
        STA line_ppuctrl,X              ; upper row
        INY
        LDA (src2),Y
        STA line_ppuctrl+1,X
        INY
        LDA (src2),Y
        STA line_scroll_x,X             ; lower row
        INY
        LDA (src2),Y
        STA line_scroll_x+1,X
        DEX
        DEX
        BPL @loop
        LDA row_nt                      ; name table address = $2000 + row * 4
        LDY #$08                        ; becomes $20 after two shifts
        STY ppu_dest+1
        AND #$F0                        ; row * 16
        ASL A
        ROL ppu_dest+1
        ASL A
        ROL ppu_dest+1
        STA ppu_dest
        RTS
