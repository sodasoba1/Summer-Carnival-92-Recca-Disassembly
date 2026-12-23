; Scanline IRQ handlers
; bank 15, $E603-$E9D1

; Acknowledge and jump to irq_handler.
Irq:                                    ; $E603
        PHA
        TXA
        PHA
        TYA
        PHA
        LDA #$00
        STA MMC3_IRQ_DISABLE            ; acknowledge
        STA MMC3_IRQ_ENABLE             ; and keep counting
        JMP (irq_handler)

Irq_Exit:                               ; $E613
        INC irq_activity
        INC irq_count
        PLA
        TAY
        PLA
        TAX
        PLA
        RTI

; Every few lines: horizontal wave from the line tables.
; One call every 4 scanlines from line 48, 40 times. The delay moves the write into hblank.
IrqLine_Wave:                           ; $E61D
        LDX #$02                        ; 2 times
@delay:
        DEX
        BNE @delay
        .assert >* = >@delay, ldwarning, "IRQ delay loop crosses a page and runs slower"
        LDA #4-1
        STA MMC3_IRQ_LATCH              ; next IRQ
        LDA effect_ready
        BEQ @not_ready
        LDA frame_counter
        CLC                             ; the wave travels upward with time
        ADC irq_count
        AND #LINE_COUNT-1
        TAY
        LDA line_ppuctrl,Y
        STA PPUCTRL
        LDA line_scroll_x,Y
        STA PPUSCROLL
        STX PPUSCROLL                   ; X = 0
@check_last:
        LDA irq_count
        CMP #40-1
        BNE @done
        LDA #<Irq_PlayfieldEnd
        STA irq_handler
        LDA #>Irq_PlayfieldEnd
        STA irq_handler+1
@done:
        INC irq_activity
        INC irq_count
        PLA
        TAY
        PLA
        TAX
        PLA
        RTI
@not_ready:
        LDX #PPUCTRL_PLAYFIELD
        STX PPUCTRL
        LDA PPUSTATUS
        LDA scroll_x
        STA PPUSCROLL
        LDA scroll_y
        STA PPUSCROLL
        JMP @check_last

; Every few lines: scroll values from Raster_ScrollTable.
IrqLine_Table:                          ; $E66F
        LDX #$02                        ; 2 times
@delay:
        DEX
        BNE @delay
        .assert >* = >@delay, ldwarning, "IRQ delay loop crosses a page and runs slower"
        LDA #4-1
        STA MMC3_IRQ_LATCH
        LDA frame_counter
        SEC
        ADC irq_count
        AND #$0F                        ; 16 table entries
        TAY
        LDA Raster_ScrollTable,Y
        STA PPUCTRL
        LDA Raster_ScrollValues,Y
        STA PPUSCROLL
        STX PPUSCROLL
        LDA irq_count
        CMP #40-1
        BNE @done
        LDA #<Irq_PlayfieldEnd
        STA irq_handler
        LDA #>Irq_PlayfieldEnd
        STA irq_handler+1
@done:
        INC irq_activity
        INC irq_count
        PLA
        TAY
        PLA
        TAX
        PLA
        RTI

; PPUCTRL (name table bit), then X scroll, for 16 steps.
Raster_ScrollTable:                     ; $E6A8
        .byte $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A9, $A9, $A9, $A9, $A9, $A9, $A9

Raster_ScrollValues:                    ; $E6B8
        .byte $00, $02, $03, $04, $04, $04, $03, $02, $00, $FE, $FD, $FC, $FC, $FC, $FD, $FE

; Vertical stretch.
; 16 bands of 32 pixels squeezed or stretched: each band is as high as its latch says.
IrqLine_Stretch:                        ; $E6C8
        LDA PPUSTATUS
        LDX #$02                        ; 2 times
@delay:
        DEX
        BNE @delay
        .assert >* = >@delay, ldwarning, "IRQ delay loop crosses a page and runs slower"
        LDA effect_level
        LSR A
        LSR A
        CLC
        ADC irq_count
        AND #$0F                        ; 16 table entries
        TAY
        LDA Raster_StretchLatches,Y
        STA MMC3_IRQ_LATCH
        LDA #PPUCTRL_PLAYFIELD
        STA PPUCTRL
        LDY irq_count
        BEQ @check_last                 ; first band starts at the top anyway
        LDA Raster_StretchAddrHi,Y      ; jump to the next band's first tile row
        STA PPUADDR
        LDA Raster_StretchAddrLo,Y
        STA PPUADDR
        LDA #$00
        STA PPUSCROLL
        STA PPUSCROLL
@check_last:
        LDA irq_count
        CMP #16-1
        BNE @done
        LDA #<Irq_PlayfieldEnd
        STA irq_handler
        LDA #>Irq_PlayfieldEnd
        STA irq_handler+1
        INC effect_level                ; the bands move
@done:
        INC irq_count
        INC irq_activity
        PLA
        TAY
        PLA
        TAX
        PLA
        RTI

; Vertical stretch plus wave.
; Like IrqLine_Stretch, with a sideways wave from the line tables on top.
IrqLine_StretchWave:                    ; $E717
        LDA effect_level
        LSR A
        LSR A
        SEC
        ADC irq_count
        AND #$0F                        ; 16 table entries
        TAY
        LDA Raster_StretchLatches,Y
        STA MMC3_IRQ_LATCH
        LDA effect_ready
        BEQ @not_ready
        LDA effect_level
        LSR A
        LSR A
        CLC
        ADC irq_count
        AND #LINE_COUNT-1
        TAY
        LDA line_ppuctrl,Y
        STA PPUCTRL
        AND #$01                        ; name table bit
        TAX
        LDA Raster_StretchHigh,X
        LDX irq_count
        BEQ @set_scroll
        ORA Raster_StretchAddrHi,X
        STA PPUADDR
        LDA Raster_StretchAddrLo,X
        STA PPUADDR
@set_scroll:
        LDA line_scroll_x,Y
        STA PPUSCROLL
        LDA #$00
        STA PPUSCROLL
@check_last:
        LDA irq_count
        CMP #16-1
        BNE @done
        LDA #<Irq_PlayfieldEnd
        STA irq_handler
        LDA #>Irq_PlayfieldEnd
        STA irq_handler+1
        INC effect_level
@done:
        INC irq_activity
        INC irq_count
        PLA
        TAY
        PLA
        TAX
        PLA
        RTI
@not_ready:
        LDY #PPUCTRL_PLAYFIELD
        STY PPUCTRL
        LDY PPUSTATUS
        STA PPUSCROLL
        STA PPUSCROLL
        JMP @check_last

; Scanlines per band - 1.
Raster_StretchLatches:                  ; $E787
        .byte $03, $04, $05, $07, $09, $0B, $0D, $0E, $0F, $0E, $0D, $0B, $09, $07, $05, $04

; High byte of each name table address.
Raster_StretchHigh:                     ; $E797
        .byte $20, $24

; Name table offset of tile rows 0, 1, 2...: high bytes, then low bytes.
Raster_StretchAddrHi:                   ; $E799
; no reader found: $E799-$E799
; The first band needs no address: it starts at the top anyway.
        .byte $20
        .byte $20, $20, $20, $20, $20, $20, $20, $21, $21, $21, $21, $21, $21, $21, $21

Raster_StretchAddrLo:                   ; $E7A9
; no reader found: $E7A9-$E7A9
; First band, as above.
        .byte $00
        .byte $20, $40, $60, $80, $A0, $C0, $E0, $00, $20, $40, $60, $80, $A0, $C0, $E0

; Switch to the plain play field for the lower part.
; Used by raster effect 9: other CHR banks below the split.
Irq_BossSplit:                          ; $E7B9
        LDA #<Irq_PlayfieldEnd
        STA irq_handler
        LDA #>Irq_PlayfieldEnd
        STA irq_handler+1
        LDX #$08                        ; 8 times
@delay:
        DEX
        BNE @delay
        .assert >* = >@delay, ldwarning, "IRQ delay loop crosses a page and runs slower"
        LDA #80-1
        STA MMC3_IRQ_LATCH
        LDA #PPUCTRL_PLAYFIELD
        STA PPUCTRL
        LDA PPUSTATUS
        STX PPUSCROLL
        LDA scroll_y
        STA PPUSCROLL
        STX MMC3_BANK_SELECT            ; CHR register 0 = bank 0
        STX MMC3_BANK_DATA
        INX                             ; CHR register 1 = bank 2
        STX MMC3_BANK_SELECT
        INX
        STX MMC3_BANK_DATA
        JMP Irq_Exit

; Used by raster effect 10: the lower part starts at a row chosen by effect_level.
Irq_BossSplit2:                         ; $E7EC
        LDA #<Irq_PlayfieldEndBlank
        STA irq_handler
        LDA #>Irq_PlayfieldEndBlank
        STA irq_handler+1
        LDX #$06                        ; 6 times
@delay:
        DEX
        BNE @delay
        .assert >* = >@delay, ldwarning, "IRQ delay loop crosses a page and runs slower"
        LDA #120-1
        STA MMC3_IRQ_LATCH
        LDA #PPUCTRL_PLAYFIELD
        STA PPUCTRL
        LDA #$1E                        ; background and sprites on
        STA PPUMASK
        LDA effect_level
        ASL A
        TAY
        LDA Raster_SplitAddresses+1,Y
        STA PPUADDR
        LDA Raster_SplitAddresses,Y
        STA PPUADDR
        STX PPUSCROLL
        STX PPUSCROLL
        INC irq_activity
        PLA
        TAY
        PLA
        TAX
        PLA
        RTI

; Name table address of the first row below the split, per effect_level.
Raster_SplitAddresses:                  ; $E826
        .byte $40, $22, $20, $22, $00, $22, $E0, $21, $C0, $21, $A0, $21, $80, $21, $60, $21

; Wave for the title logo.
; One call every 2 scanlines, 81 times.
IrqLine_TitleWave:                      ; $E836
        LDX #$02                        ; 2 times
@delay:
        DEX
        BNE @delay
        .assert >* = >@delay, ldwarning, "IRQ delay loop crosses a page and runs slower"
        INX                             ; latch 1 = every 2 lines
        STX MMC3_IRQ_LATCH
        LDA effect_ready
        BEQ @not_ready
        LDA frame_counter
        CLC
        ADC irq_count
        AND #LINE_COUNT-1
        TAY
        LDA line_scroll_x,Y
        STA PPUSCROLL
        STX PPUSCROLL
@check_last:
        LDA irq_count
        CMP #81-1
        BNE @done
        LDA #<Irq_ScreenBottom
        STA irq_handler
        LDA #>Irq_ScreenBottom
        STA irq_handler+1
@done:
        INC irq_activity
        INC irq_count
        PLA
        TAY
        PLA
        TAX
        PLA
        RTI
@not_ready:
        LDX #PPUCTRL_PLAYFIELD
        STX PPUCTRL
        LDA PPUSTATUS
        LDA scroll_x
        STA PPUSCROLL
        LDA scroll_y
        STA PPUSCROLL
        JMP @check_last

; Start of the status bar.
Irq_PlayfieldEnd:                       ; $E881
        LDA status_bar_on               ; no bar: more time for VRAM work
        BEQ Irq_PlayfieldEndBlank
        LDX #$05                        ; 5 times
@delay:
        DEX
        BNE @delay
        .assert >* = >@delay, ldwarning, "IRQ delay loop crosses a page and runs slower"
        LDA #<Irq_ScreenBottom
        STA irq_handler
        LDA #>Irq_ScreenBottom
        STA irq_handler+1
        INC irq_activity
        LDA #24-1
        STA MMC3_IRQ_LATCH
        LDA #PPUCTRL_PLAYFIELD|1
        STA PPUCTRL
        LDA #$0E                        ; sprites off
        STA PPUMASK
        LDA #>$2760
        STA PPUADDR
        LDA #<$2760
        STA PPUADDR
        STX PPUSCROLL
        STX PPUSCROLL
        LDY #$02                        ; CHR bank of the status bar
        STX MMC3_BANK_SELECT
        STY MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        STY MMC3_BANK_DATA
        PLA
        TAY
        PLA
        TAX
        PLA
        RTI

; Same with the bar off: use the time for VRAM work.
; Rendering stays off for the last 32 lines, which makes the vblank that much longer.
Irq_PlayfieldEndBlank:                  ; $E8C8
        STA MMC3_IRQ_DISABLE            ; bar off: blank the screen early and use the time
        LDY PPUSTATUS
        STA PPUMASK
        LDX #$07                        ; 7 times
@delay:
        DEX
        BNE @delay
        .assert >* = >@delay, ldwarning, "IRQ delay loop crosses a page and runs slower"
        JSR VideoJob_Split              ; boss picture
        JSR Probes_Run                  ; background probes
        LDA PPUSTATUS
        LDA #>$2760
        STA PPUADDR
        LDA #<$2760
        STA PPUADDR
        LDX #$00
        STX PPUSCROLL
        STX PPUSCROLL
        JMP Irq_Exit

; Bomb frames: copy the next blast picture.
; Runs in the blanked lines below the play field.
Irq_BombBottom:                         ; $E8F4
        LDA #$00
        STA MMC3_IRQ_DISABLE
        STA PPUMASK
        JSR Video_DrawBomb
        LDX #$00
        STX PPUSCROLL
        STX PPUSCROLL
        JMP Irq_Exit

; Below the status bar: background probes and bottom_job.
; All VRAM reads for the hit tests happen here, once per frame.
Irq_ScreenBottom:                       ; $E90A
        LDA #$00
        STA MMC3_IRQ_DISABLE
        STA PPUMASK
        JSR Probes_Run
        JSR VideoJob_Bottom
        LDX #$00
        STX PPUSCROLL
        STX PPUSCROLL
        INC irq_activity
        PLA
        TAY
        PLA
        TAX
        PLA
        RTI

; Read the tiles under the player and shots; mark hits on solid ones.
Probes_Run:                             ; $E928
        LDX solid_bg_pending
        BEQ @off                        ; nothing solid on this map
        LDX #MMC3_PRG_A000
        STX MMC3_BANK_SELECT
        LDX map_bank
        STX MMC3_BANK_DATA
        LDX ship_probe+1
        BEQ @store_wall                 ; 0 = no probe
        LDY ship_probe
        LDA PPUSTATUS
        STX PPUADDR
        STY PPUADDR
        LDA PPUDATA                     ; first read returns old data
        LDA PPUDATA
        STA nmi_ptr
        LDA PPUSTATUS
        STX PPUADDR
        STY PPUADDR
        LDA PPUDATA
        LDY PPUDATA
        CPY nmi_ptr                     ; the two reads differ: do not trust them
        BEQ @reads_agree
        LDY #$00
@reads_agree:
        LDA (map_solid),Y               ; solid?
        TAX
@store_wall:
        STX ship_hit_wall
        LDX #SHOT_SLOTS
@shot_loop:
        LDY shot_probe_hi-1,X           ; sixteen shots
        BEQ @next
        STY PPUADDR
        LDY shot_probe_lo-1,X
        STY PPUADDR
        LDY PPUDATA
        LDY PPUDATA
        LDA (map_solid),Y
        BEQ @clear_probe
        LDA #$00
        STA shot_type-1,X               ; the shot becomes a spark
        STA shot_frame-1,X
@clear_probe:
        STA shot_probe_hi-1,X
@next:
        DEX
        BNE @shot_loop
        STX solid_bg_pending
        STX ship_probe+1
        LDA #MMC3_PRG_A000
        STA MMC3_BANK_SELECT
        LDA prg_r7_shadow
        STA MMC3_BANK_DATA
        RTS
@off:
        STX ship_hit_wall
        RTS

; pixels per frame for ship_speed.
Ship_SpeedTable:                        ; $E9A3
        .byte $01, $02, $03, $04, $05, $04, $03, $02

; Background palette 3.
Status_Palette:                         ; $E9AB
        .byte $20, $22, $15

; Below the title logo: back to an unscrolled menu.
Irq_TitleMenu:                          ; $E9AE
        LDA #$00
        STA MMC3_IRQ_DISABLE
        LDX #$07                        ; 7 times
@delay:
        DEX
        BNE @delay
        .assert >* = >@delay, ldwarning, "IRQ delay loop crosses a page and runs slower"
        STX PPUSCROLL
        STX PPUSCROLL
        STX MMC3_BANK_SELECT            ; CHR register 0 = bank 0
        STX MMC3_BANK_DATA
        JMP Irq_Exit

; no reader found: $E9C7-$E9D1
; Code without a caller: Y = free enemy slot below 12.
Unused_FindFreeEnemy12:                 ; $E9C7
        LDY #$0B
@next_slot:
        LDA a:enemy_flags,Y
        BPL @inactive
        DEY
        BPL @next_slot
@inactive:
        RTS
