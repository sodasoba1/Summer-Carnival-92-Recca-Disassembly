; Status bar
; bank 12, $8BBE-$9FFF

; Rebuild one of the two status rows each frame.
StatusRow_Update:                       ; $8BBE
        LDA status_row_pending          ; previous row not sent yet
        BNE @exit
        LDA frame_counter
        LSR A
        BCS StatusRow_BuildTop          ; alternate between the two rows
        BCC StatusRow_BuildBottom
@exit:
        RTS

; Speed gauge, charge gauge and remaining ships.
StatusRow_BuildTop:                     ; $8BCA
        LDX #31                         ; 32 times
@copy:
        LDA StatusRow_TopTemplate,X
        STA status_row,X
        DEX
        BPL @copy
        LDY ship_speed
        LDA #TILE_GAUGE_SPEED
        LDX Ship_SpeedTable,Y           ; length of the gauge = speed in pixels
        BNE @next1
@speed_loop:
        STA status_row+5,X
@next1:
        DEX
        BNE @speed_loop
        LDA charge
        LSR A                           ; one block per 16 steps
        LSR A
        LSR A
        LSR A
        BEQ @ships
        TAY
        LDA #TILE_GAUGE_CHARGE
@charge_loop:
        STA status_row+14,Y
        DEY
        BNE @charge_loop
@ships:
        LDY lives
        BEQ @send
        CPY #$FF                        ; no ship left
        BEQ @send
        CPY #$08                        ; up to seven are drawn as symbols
        BCS @as_number
        LDA #TILE_SHIP
@ship_loop:
        STA status_row+23,Y
        DEY
        BNE @ship_loop
@send:
        LDA #$83                        ; PPU address $2383
        STA status_row_dest
        LDA status_bar_on
        STA status_row_pending
        RTS
@as_number:
        LDA #TILE_SHIP
        STA status_row+24
        LDA #TILE_TIMES
        STA status_row+25
        LDA lives
        JSR ToDecimalTiles
        STY status_row+26
        STA status_row+27
        BNE @send

; Score, best value and clock.
StatusRow_BuildBottom:                  ; $8C29
        LDX #31                         ; 32 times
@copy:
        LDA StatusRow_BottomTemplate,X
        STA status_row,X
        DEX
        BPL @copy
        LDY game_mode
        LDA StatusRow_BestTable,Y
        STA ptr
        LDA StatusRow_BestTable+1,Y
        STA ptr+1
        JSR JumpToPointer
        LDA demo_state
        BMI @blank_score
        LDA score+6                     ; digits run from ones to millions
        STA status_row+3
        LDA score+5
        STA status_row+4
        LDA score+4
        STA status_row+5
        LDA score+3
        STA status_row+6
        LDA score+2
        STA status_row+7
        LDA score+1
        STA status_row+8
        LDA score
        STA status_row+9
        BNE @clock
@blank_score:
        LDA #DIGIT_0
        STA status_row+3
        STA status_row+4
        STA status_row+5
        STA status_row+6
        STA status_row+7
        STA status_row+8
        STA status_row+9
@clock:
        LDA clock
        STA status_row+23
        LDA clock+1
        STA status_row+24
        LDA clock+2
        STA status_row+26
        LDA clock+3
        STA status_row+27
        LDA clock+4
        STA status_row+29
        LDA clock+5
        STA status_row+30
        LDA #$A3                        ; PPU address $23A3
        STA status_row_dest
        LDA status_bar_on
        STA status_row_pending
        RTS

; how to show the best value, per game_mode.
StatusRow_BestTable:                    ; $8CAB
        .addr StatusRow_BestNormal, StatusRow_BestScoreAttack, StatusRow_BestTime, StatusRow_BestZanki

; Update and show best_normal.
StatusRow_BestNormal:                   ; $8CB3
        LDX #$06                        ; highest digit first
@loop:
        LDA score,X
        CMP best_normal,X
        BEQ @next1
        BCC @show
        BCS @new_best
@next1:
        DEX
        BPL @loop
        BMI @show
@new_best:
        LDA score,X
        STA best_normal,X
        DEX
        BPL @new_best
@show:
        LDA best_normal+6
        STA status_row+13
        LDA best_normal+5
        STA status_row+14
        LDA best_normal+4
        STA status_row+15
        LDA best_normal+3
        STA status_row+16
        LDA best_normal+2
        STA status_row+17
        LDA best_normal+1
        STA status_row+18
        LDA best_normal
        STA status_row+19
        RTS

; Update and show best_score_attack.
StatusRow_BestScoreAttack:              ; $8CF8
        LDX #$06                        ; 7 times
@loop:
        LDA score,X
        CMP best_score_attack,X
        BEQ @next1
        BCC @show
        BCS @new_best
@next1:
        DEX
        BPL @loop
        BMI @show
@new_best:
        LDA score,X
        STA best_score_attack,X
        DEX
        BPL @new_best
@show:
        LDA best_score_attack+6
        STA status_row+13
        LDA best_score_attack+5
        STA status_row+14
        LDA best_score_attack+4
        STA status_row+15
        LDA best_score_attack+3
        STA status_row+16
        LDA best_score_attack+2
        STA status_row+17
        LDA best_score_attack+1
        STA status_row+18
        LDA best_score_attack
        STA status_row+19
        RTS

; Show best_zanki.
StatusRow_BestZanki:                    ; $8D34
        LDY #$19                        ; icon of the special modes
        STY status_row+10
        INY
        STY status_row+11
        LDA #DIGIT_0
        STA status_row+12
        LDA best_zanki
        JSR ToDecimalTiles
        STY status_row+18
        STA status_row+19
        RTS

; Show best_time_attack.
StatusRow_BestTime:                     ; $8D4E
        LDY #$19                        ; icon of two tiles
        STY status_row+10
        INY
        STY status_row+11
        LDY #TILE_COLON
        LDA best_time_attack
        STA status_row+12
        LDA best_time_attack+1
        STA status_row+13
        STY status_row+14
        LDA best_time_attack+2
        STA status_row+15
        LDA best_time_attack+3
        STA status_row+16
        STY status_row+17
        LDA best_time_attack+4
        STA status_row+18
        LDA best_time_attack+5
        STA status_row+19
        RTS

; no reader found: $8D7E-$8D9D
; An empty status row.
        .res 32, $00

; 32 tiles.
StatusRow_TopTemplate:                  ; $8D9E
        .byte $00, $02, $03, $04, $05, $06, $07, $07, $07, $07, $00, $09, $0A, $0B, $0C, $0D
        .byte $0D, $0D, $0D, $0D, $0D, $0D, $0D, $00, $00, $00, $00, $00, $00, $00, $00, $00

; 32 tiles.
StatusRow_BottomTemplate:               ; $8DBE
        .byte $00, $10, $11, $20, $20, $20, $20, $20, $20, $20, $12, $13, $14, $20, $20, $20
        .byte $20, $20, $20, $20, $15, $16, $17, $20, $20, $18, $20, $20, $18, $20, $20, $00

; no reader found: $8DDE-$8E67
; Machine code: an older version of the status bar rows above. The start is overwritten.
        .incbin "bank12/Unused_8DDE.bin"

; no reader found: $8E68-$9FFF
; Object lists in a format Recca has no reader for, then zeros from $9E24. See docs/LEFTOVERS.md.
        .incbin "bank12/Unused_8E68.bin"
