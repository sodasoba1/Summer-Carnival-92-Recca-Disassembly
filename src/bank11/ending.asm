; TbcBoss, staff roll and ending beams
; bank 11, $BE2C-$BFFF

; Type $6A: last picture after the staff roll; writes "TO BE CONTINUED...".
TbcBoss_Update:                         ; $BE2C
        LDY enemy_anim
        LDA TbcBoss_States,Y
        STA ptr
        LDA TbcBoss_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
TbcBoss_States:                         ; $BE3C
        .lobytes TbcBoss_WriteCopyright, TbcBoss_ClearRow, TbcBoss_WriteText, TbcBoss_Return

TbcBoss_StatesHi:                       ; $BE40
        .hibytes TbcBoss_WriteCopyright, TbcBoss_ClearRow, TbcBoss_WriteText, TbcBoss_Return

TbcBoss_WriteCopyright:                 ; $BE44
        JSR Text_ClearRowBuffers
        LDY #$0D                        ; 14 times
@loop1:
        LDA Text_CreditTop,Y            ; "(c)1992 naxatsoft", two tile rows
        STA line_ppuctrl+9,Y
        LDA Text_CreditBottom,Y
        STA line_scroll_x+9,Y
        DEY
        BPL @loop1
        LDA #$FF                        ; palette 3 for the whole row
        LDY #$07                        ; 8 times
@loop2:
        STA attr_row,Y
        DEY
        BPL @loop2
        LDA #<(NAMETABLE0 + 16*ROW_TILES)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 16*ROW_TILES)
        STA ppu_dest+1
        LDA #$E0                        ; attribute row off the visible table
        STA attr_dest
        LDA #$24                        ; $24xx: a second name table that is not shown
        STA attr_dest+1
        LDA #JOB_MAP_ROW
        STA vblank_job
        INC enemy_anim

TbcBoss_Return:                         ; $BE79
        RTS

; "TO BE CONTINUED...", one letter every 8 frames.
TbcBoss_WriteText:                      ; $BE7A
        INC enemy_var
        LDA enemy_var
        SEC
        SBC #$08                        ; every 8 frames
        BNE @exit
        STA enemy_var
        LDY enemy_angle                 ; letters so far
        LDA Text_ToBeContinued,Y
        CMP #$FF                        ; TEXT_END
        BEQ @text_done
        STA line_ppuctrl+1,Y
        CMP #$00                        ; space: no lower half
        BEQ @store
        ORA #$01                        ; the lower half of a letter is the next tile
@store:
        STA line_scroll_x+1,Y
        LDA #<(NAMETABLE0 + 24*ROW_TILES)
        STA ppu_dest
        LDA #>(NAMETABLE0 + 24*ROW_TILES)
        STA ppu_dest+1
        LDA #$F0                        ; as above
        STA attr_dest
        LDA #$24                        ; $24xx: a second name table that is not shown
        STA attr_dest+1
        LDA #JOB_MAP_ROW
        STA vblank_job
        INC enemy_angle
@exit:
        RTS
@text_done:
        INC enemy_anim
        RTS

TbcBoss_ClearRow:                       ; $BEBA
        INC enemy_anim

Text_ClearRowBuffers:                   ; $BEBD
        LDA #$00
        LDY #$3F                        ; 64 times
@loop:
        STA line_ppuctrl,Y
        DEY
        BPL @loop
        RTS

; Type $6C: scrolls Ending_RowTable up the screen.
StaffRoll_Update:                       ; $BEC8
        JSR StaffRoll_AddStar           ; stars in the background
        LDA enemy_anim
        BNE @running
        LDA #$00
        STA scroll_y
        STA stage_scroll
        STA stage_scroll+1
        STA game_frame
        LDA #<Ending_RowTable           ; first row
        STA roll_rows
        LDA #>Ending_RowTable
        STA roll_rows+1
        INC enemy_anim
        RTS
@running:
        LDA game_frame                  ; one pixel up every 8 frames
        AND #$07
        BNE @not_this_frame
        LDA stage_scroll
        CLC
        ADC #$01
        STA stage_scroll
        TAY
        LDA stage_scroll+1
        ADC #$00
        STA stage_scroll+1
        JSR MapPos_ToScrollY
        STA scroll_y
        LDA stage_scroll
        AND #$0F                        ; a new row comes in every 16 pixels
        BNE @not_this_frame
        JSR StaffRoll_PrepareRow
        JSR StaffRoll_WriteRow
        LDA #JOB_MAP_ROW
        STA vblank_job
@not_this_frame:
        LDX #$00
        RTS

; Find the name table row just below the screen and clear the row buffers.
StaffRoll_PrepareRow:                   ; $BF12
        LDA scroll_y
        CLC
        ADC #$D0                        ; row below the play field: 208 lines on
        TAY
        LDA #$00
        ADC #$00
        JSR MapPos_ToScrollY
        PHA
        AND #$F0                        ; y * 4 = row * 32
        LDY #$08                        ; becomes $20 after two shifts
        STY ppu_dest+1
        ASL A
        ROL ppu_dest+1                  ; high bits go into $20xx-$23xx
        ASL A
        ROL ppu_dest+1
        STA ppu_dest
        PLA
        AND #$E0                        ; 32-pixel attribute row
        LSR A                           ; attribute address: $23C0 + y / 32 * 8
        LSR A
        ORA #$C0                        ; $23C0 = attribute table
        STA attr_dest
        LDA #$23                        ; $23C0 = attribute table
        STA attr_dest+1
        LDA #$00
        LDY #$3F                        ; 64 times
@loop:
        STA line_ppuctrl,Y
        DEY
        BPL @loop
        RTS

; no reader found: $BF46-$BF50
; Code without a caller: every attribute of the queued row to palette 3.
Unused_FillAttrRow:                     ; $BF46
        LDA #$FF
        LDY #$07
@loop:
        STA attr_row,Y
        DEY
        BPL @loop
        RTS

StaffRoll_WriteRow:                     ; $BF51
        LDA stage_scroll
        AND #$10                        ; text only on every other row
        BNE @exit
        LDY #$00
        LDA (roll_rows),Y
        STA ptr
        INY
        LDA (roll_rows),Y
        BEQ @finished                   ; end of the list
        STA ptr+1
        LDY #$00
        LDA (ptr),Y                     ; first byte: column
        TAX
        INY
@next_char:
        LDA (ptr),Y
        INY
        CMP #$FF                        ; TEXT_END
        BEQ @end_of_row
        CMP #$00
        BEQ @next
        STA line_ppuctrl,X
        ORA #$01                        ; the lower half is the next tile
        STA line_scroll_x,X
@next:
        INX
        BNE @next_char
@end_of_row:
        LDA roll_rows
        CLC
        ADC #$02                        ; next pointer
        STA roll_rows
        BCC @exit
        INC roll_rows+1
@exit:
        RTS
@finished:
        INC script_running              ; let the script go on
        LSR enemy_flags                 ; free this object
        RTS

StaffRoll_AddStar:                      ; $BF91
        JSR FindFreeBullet
        BMI @no_slot
        LDA game_frame                  ; random colour...
        AND #$03                        ; active, coarse speed, CHR slot 0, palette 0-3
        ORA #$90                        ; active, coarse speed, CHR slot 0, palette 0-3
        STA bullet_flags,Y
        LDA #BULLET_ENDING_STAR
        STA bullet_type,Y
        LDA random+1                    ; ...size, speed and column
        AND #$03                        ; size 0-3
        STA bullet_frame,Y
        LDA #$00
        STA bullet_vx,Y
        STA bullet_y,Y
        LDA random
        AND #$07                        ; speed 1-8
        CLC
        ADC #$01
        STA bullet_vy,Y
        LDA random+1
        EOR random
        STA bullet_x,Y
@no_slot:
        RTS

; Type $6D: pillars of light after the staff roll.
EndingBeam_Update:                      ; $BFC9
        JSR FindFreeEnemy
        BMI @no_slot
        LDA #SFX_EXPLOSION_BIG          ; just a column of explosions as it falls
        STA snd_request_sfx
        LDA #OBJ_ACTIVE|OBJ_STILL|OBJ_CHR3|OBJ_PAL3
        STA a:enemy_flags,Y
        LDA #ENEMY_EXPLOSION_BIG
        STA enemy_type,Y
        LDA #$00
        STA enemy_frame,Y
        STA enemy_anim,Y
        STA enemy_hp,Y
        LDA enemy_x,X
        STA enemy_x,Y
        LDA enemy_y,X
        STA enemy_y,Y
@no_slot:
        RTS

; no reader found: $BFF4-$BFFF
; Remains of an older version of the routine above: its last four bytes, then more old code.
        .byte $99, $51, $05, $60, $D1, $05, $BD, $D1, $04, $99, $D1, $04
