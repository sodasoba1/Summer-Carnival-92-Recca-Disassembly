; Shared enemy creation code
; bank 8, $94C7-$97C7

; Spawn one enemy per set bit of a 16-bit script mask, from the record at record.
; Bit 0 is column 15 (right edge), bit 15 column 0; a column is 16 pixels wide.
SpawnColumns:                           ; $94C7
        JSR Spawn_AllocGraphics
        BCS @done
        LDY #$01
        LDA (script_ptr),Y
        STA column_mask
        INY
        LDA (script_ptr),Y
        STA column_mask+1
        LDA #$0F                        ; bit 0 is the right edge
        STA column
@column_loop:
        LSR column_mask+1
        ROR column_mask
        BCC @next_column
        JSR FindFreeEnemyX
        BMI @done                       ; no slot left: give up
        JSR Spawn_InitEnemy
@next_column:
        DEC column
        BPL @column_loop
@done:
        LDA #$03                        ; command and operands: 3 bytes
        JMP Script_Advance

; Same, with the Y position taken from the script.
SpawnColumnsAt:                         ; $94F2
        JSR Spawn_AllocGraphics
        BCS @done
        LDY #$01
        LDA (script_ptr),Y
        STA spawn_y
        INY
        LDA (script_ptr),Y
        STA column_mask
        INY
        LDA (script_ptr),Y
        STA column_mask+1
        LDA #$0F                        ; bit 0 is the right edge
        STA column
@column_loop:
        LSR column_mask+1
        ROR column_mask
        BCC @next_column
        JSR FindFreeEnemyX
        BMI @done
        JSR Spawn_InitEnemy
@next_column:
        DEC column
        BPL @column_loop
@done:
        LDA #$04                        ; command and operands: 4 bytes
        JMP Script_Advance

; Fill enemy slot X from the 13-byte record at record.
;   In: X = slot, record, column
;   Changes: A, Y
; See spawn_record in include/script.inc for the fields.
Spawn_InitEnemy:                        ; $9522
        LDY #$05                        ; flags with the CHR slot and palette just found
        LDA (record),Y
        ORA spawn_chr
        STA enemy_flags,X
        INY
        LDA (record),Y
        STA enemy_type,X
        INY
        LDA (record),Y
        STA enemy_vx,X
        INY
        LDA (record),Y
        STA enemy_vy,X
        INY
        LDA (record),Y
        STA enemy_var,X
        INY
        LDA (record),Y
        STA enemy_angle,X
        INY
        LDA (record),Y
        STA enemy_hp,X
        INY
        LDA (record),Y
        STA enemy_score,X
        LDA #$00
        STA enemy_frame,X
        STA enemy_anim,X
        STA enemy_vx_frac,X
        STA enemy_vy_frac,X
        STA enemy_state,X
        LDY #$04                        ; placement byte of the record
        LDA (record),Y                  ; bit 7: position already set by the record
        BMI @exit
        TAY
        LDA Spawn_PlacementTable,Y
        STA place_ptr
        LDA Spawn_PlacementTableHi,Y
        STA place_ptr+1
        JMP (place_ptr)
@exit:
        RTS

; where the enemy appears.
Spawn_PlacementTable:                   ; $957A
        .lobytes Spawn_AtTop, Spawn_AtBottom, Spawn_AtLeft, Spawn_AtRight
        .lobytes Spawn_AtScriptY, Spawn_AtMapEdge

Spawn_PlacementTableHi:                 ; $9580
        .hibytes Spawn_AtTop, Spawn_AtBottom, Spawn_AtLeft, Spawn_AtRight
        .hibytes Spawn_AtScriptY, Spawn_AtMapEdge

; X from the column, Y just above the screen.
Spawn_AtTop:                            ; $9586
        LDA column
        ASL A
        ASL A
        ASL A
        ASL A                           ; column * 16 + 8
        ADC #$08                        ; middle of the 16-pixel column
        STA enemy_x,X
        LDA a:enemy_flags,X
        AND #ENEMY_SCROLLS
        BEQ @store_y                    ; in step with the background tiles
        LDA scroll_y
        CLC
        ADC #$08                        ; keeps the ship aligned with the background blocks
        AND #$0F                        ; keeps the ship aligned with the background blocks
@store_y:
        STA enemy_y,X
        RTS

; X from the column, Y at the bottom.
Spawn_AtBottom:                         ; $95A3
        LDA column
        ASL A
        ASL A
        ASL A
        ASL A
        ADC #$08                        ; middle of the 16-pixel column
        STA enemy_x,X
        LDA #$D4                        ; just above the status bar
        STA enemy_y,X
        RTS

; Y from the column, X at the left edge.
Spawn_AtLeft:                           ; $95B4
        LDA #$08                        ; left edge
        STA enemy_x,X
        LDA column
        ASL A
        ASL A
        ASL A
        ASL A
        ADC #$08                        ; middle of the 16-pixel column
        STA enemy_y,X
        RTS

; Y from the column, X at the right edge.
Spawn_AtRight:                          ; $95C5
        LDA #$F8                        ; right edge
        STA enemy_x,X
        LDA column
        ASL A
        ASL A
        ASL A
        ASL A
        ADC #$08                        ; middle of the 16-pixel column
        STA enemy_y,X
        RTS

; X from the column, Y from the script.
Spawn_AtScriptY:                        ; $95D6
        LDA column
        ASL A
        ASL A
        ASL A
        ASL A
        ADC #$08                        ; middle of the 16-pixel column
        STA enemy_x,X
        LDA spawn_y
        STA enemy_y,X
        RTS

; Top or bottom, depending on scroll direction.
Spawn_AtMapEdge:                        ; $95E7
        LDA scroll_speed
        BMI @bottom                     ; scrolling down: from the bottom
        JMP Spawn_AtTop
@bottom:
        JMP Spawn_AtBottom

; Load boss graphics and create a single-slot boss from the 16-byte record at record.
SpawnBoss:                              ; $95F1
        JSR Boss_LoadGraphics
        LDX #$00
        JSR Boss_InitSlot
        LDA #$01
        JMP Script_Advance

; Set two CHR banks and two sprite palettes from the record.
Boss_LoadGraphics:                      ; $95FE
        LDY #$00
@loop1:
        LDA (record),Y
        STA a:mmc3_chr_shadow+2,Y
        INY
        CPY #$02                        ; both CHR banks
        BNE @loop1
@loop2:
        LDA (record),Y
        STA palette+11,Y                ; sprite palettes 0 and 1
        INY
        CPY #$08                        ; two palettes with their backdrop bytes
        BNE @loop2
        RTS

; Fill enemy slot X from the second half of the record.
Boss_InitSlot:                          ; $9615
        LDY #$08                        ; flags in the boss half of the record
        LDA (record),Y
        STA enemy_flags,X
        INY
        LDA (record),Y
        STA enemy_type,X
        INY
        LDA (record),Y
        STA enemy_x,X
        INY
        LDA (record),Y
        STA enemy_y,X
        INY
        LDA (record),Y
        STA enemy_vx,X
        INY
        LDA (record),Y
        STA enemy_vy,X
        INY
        LDA (record),Y
        STA enemy_hp,X
        INY
        LDA (record),Y
        STA enemy_score,X
        LDA #$00
        STA enemy_frame,X
        STA enemy_anim,X
        STA enemy_vx_frac,X
        STA enemy_vy_frac,X
        STA enemy_var,X
        STA enemy_angle,X
        STA enemy_state,X
        RTS

; Find a CHR slot and a palette for the record. Carry set = none free.
;   In: record
;   Out: spawn_chr = flag bits; carry set = both slots busy
;   Changes: A, X, Y
Spawn_AllocGraphics:                    ; $965D
        JSR Spawn_AllocChr
        BCS @exit
        JSR Spawn_AllocPalette
        BCS @exit
        LDA spawn_chr
        ORA spawn_palette
        STA spawn_chr
        CLC
@exit:
        RTS

; Find or load the record's CHR bank.
Spawn_AllocChr:                         ; $966F
        LDY #$00                        ; already loaded?
        LDA (record),Y
        CMP mmc3_chr_shadow+2           ; sprite CHR slot 0 and 1
        BEQ @use_slot0
        CMP mmc3_chr_shadow+3
        BEQ @use_slot1
        LDX #ENEMY_SLOTS-1              ; is slot 2 free?
@next_slot1:
        LDA enemy_flags,X
        BPL @inactive1
        AND #OBJ_CHR_MASK
        BEQ @try_slot1                  ; in use
@inactive1:
        LDA bullet_flags,X
        BPL @next1
        AND #OBJ_CHR_MASK
        BEQ @try_slot1
@next1:
        DEX
        BPL @next_slot1
        LDY #$00
        LDA (record),Y
        STA mmc3_chr_shadow+2
@use_slot0:
        LDA #$00
        STA spawn_chr
        CLC
        RTS
@try_slot1:
        LDX #ENEMY_SLOTS-1              ; is slot 3 free?
@next_slot2:
        LDA enemy_flags,X
        BPL @inactive2
        AND #OBJ_CHR_MASK
        CMP #OBJ_CHR1
        BEQ @none_free
@inactive2:
        LDA bullet_flags,X
        BPL @next2
        AND #OBJ_CHR_MASK
        CMP #OBJ_CHR1
        BEQ @none_free
@next2:
        DEX
        BPL @next_slot2
        LDY #$00
        LDA (record),Y
        STA mmc3_chr_shadow+3
@use_slot1:
        LDA #OBJ_CHR1
        STA spawn_chr
        CLC
        RTS
@none_free:
        SEC
        RTS

; Find or load the record's sprite palette.
; Looks for the same three colours first, then for a palette nobody uses.
Spawn_AllocPalette:                     ; $96C5
        LDY #$01
        LDA (record),Y
        CMP palette+22                  ; sprite palette 3?
        BNE @try_palette2
        INY
        LDA (record),Y
        CMP palette+23
        BNE @try_palette2
        INY
        LDA (record),Y
        CMP palette+24
        BEQ @found3
@try_palette2:
        LDY #$01
        LDA (record),Y
        CMP palette+19                  ; sprite palette 2?
        BNE @try_palette1
        INY
        LDA (record),Y
        CMP palette+20
        BNE @try_palette1
        INY
        LDA (record),Y
        CMP palette+21
        BEQ @found2
@try_palette1:
        LDY #$01
        LDA (record),Y
        CMP palette+16                  ; sprite palette 1?
        BNE @try_palette0
        INY
        LDA (record),Y
        CMP palette+17
        BNE @try_palette0
        INY
        LDA (record),Y
        CMP palette+18
        BEQ @use_palette1
@try_palette0:
        LDY #$01
        LDA (record),Y
        CMP palette+13                  ; sprite palette 0?
        BNE @find_unused
        INY
        LDA (record),Y
        CMP palette+14
        BNE @find_unused
        INY
        LDA (record),Y
        CMP palette+15
        BEQ @use_palette0
@find_unused:
        LDA #$00                        ; count objects per palette
        STA palette_users
        STA palette_users+1
        LDY #ENEMY_SLOTS-1
@next_slot:
        LDA a:enemy_flags,Y
        BPL @inactive
        AND #OBJ_PAL_MASK
        TAX
        INC palette_users,X
@inactive:
        LDA bullet_flags,Y
        BPL @next
        AND #OBJ_PAL_MASK
        TAX
        INC palette_users,X
@next:
        DEY
        BPL @next_slot
        LDA palette_users+1
        BEQ @use_palette1               ; nobody uses palette 1
        LDA palette_users
        BEQ @use_palette0               ; nobody uses palette 0
        SEC
        RTS
@found3:
        LDA #$01                        ; answers palette 1 although palette 3 matched
        STA spawn_palette
        CLC
        RTS
@found2:
        LDA #OBJ_PAL2
        STA spawn_palette
        CLC
        RTS
@use_palette1:
        LDY #$01
        LDA (record),Y
        STA palette+16
        INY
        LDA (record),Y
        STA palette+17
        INY
        LDA (record),Y
        STA palette+18
        LDA #OBJ_PAL1
        STA spawn_palette
        CLC
        RTS
@use_palette0:
        LDY #$01
        LDA (record),Y
        STA palette+13
        INY
        LDA (record),Y
        STA palette+14
        INY
        LDA (record),Y
        STA palette+15
        LDA #$00
        STA spawn_palette
        CLC
        RTS

; Next free enemy slot in X; N set = none.
;   Out: X = slot, N set if none
;   Changes: A
FindFreeEnemyX:                         ; $9790
        LDX enemy_free_scan
        BMI @exit
@next_slot:
        LDA enemy_flags,X
        BPL @inactive
        DEX
        BPL @next_slot
@inactive:
        STX enemy_free_scan             ; the next search starts here
@exit:
        RTS

; First of A consecutive free enemy slots in X; N set = none.
;   In: A = count
;   Out: X = first slot, N set if none
;   Changes: A, Y
FindFreeEnemyRun:                       ; $979E
        STA run_length                  ; last possible start
        LDA #$00
        STA run_start
        LDA #ENEMY_SLOTS+1
        SEC
        SBC run_length
        STA run_last
@start_loop:
        LDX run_start
        LDY run_length                  ; all flags of the run
        LDA #$00
@slot_loop:
        ORA enemy_flags,X
        INX
        DEY
        BNE @slot_loop
        ASL A                           ; bit 7 set: one of them is in use
        BCC @found
        INC run_start
        LDA run_start
        CMP run_last
        BNE @start_loop
        LDA #$FF                        ; negative: no run found
        RTS
@found:
        LDX run_start
        RTS
