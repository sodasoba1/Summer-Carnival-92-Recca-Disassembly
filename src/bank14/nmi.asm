; NMI handler and video jobs
; bank 14, $DC80-$DFFF

; OAM DMA, queued video job, status row, palette/scroll/CHR, sound, clock.
Nmi:                                    ; $DC80
        PHA
        TXA
        PHA
        TYA
        PHA
        LDA PPUSTATUS                   ; clear the vblank flag
        LDY #$00
        STY OAMADDR
        LDA #$02                        ; sprites
        STA OAMDMA
        STY irq_count                   ; IRQ counter for this frame
        JSR VideoJob_Vblank             ; at most one big VRAM transfer per frame
        JSR Video_CopyStatusRow
        JSR Nmi_UpdateVideo
        INX                             ; X = 5 after the CHR banks: PRG banks 6 and 7
        STX MMC3_BANK_SELECT
        STX MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        STX MMC3_BANK_DATA
        JSR Sound_Update                ; always with banks 6/7
        LDX #MMC3_PRG_8000              ; give the main program its banks back
        STX MMC3_BANK_SELECT
        LDA prg_r6_shadow
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA prg_r7_shadow
        STA MMC3_BANK_DATA
        JSR Clock_Tick                  ; clock
        INC nmi_done                    ; WaitFrame may go on
        INC irq_activity                ; bank switches in progress must be redone
        PLA
        TAY
        PLA
        TAX
        PLA
        RTI

; Palette, scroll, IRQ and CHR banks for a normal frame.
Nmi_UpdateVideo:                        ; $DCCE
        LDA bomb_timer
        LSR A                           ; bomb flickers: odd frames show the blast
        BCS Nmi_UpdateVideoBomb
        JSR Video_CopyPalette
        LDX irq_enable                  ; IRQs wanted?
        BEQ @no_irq
        LDA irq_first_handler
        STA irq_handler
        LDA irq_first_handler+1
        STA irq_handler+1
        LDA irq_latch
        STA MMC3_IRQ_LATCH
        STX MMC3_IRQ_RELOAD
@no_irq:
        LDA #$00
        STA MMC3_IRQ_DISABLE,X          ; X = 1: this writes to MMC3_IRQ_ENABLE
        LDA ppuctrl_shadow
        STA PPUCTRL
        STA PPUCTRL
        LDA ppumask_shadow
        STA PPUMASK
        LDA scroll_x
        STA PPUSCROLL
        LDA scroll_y
        STA PPUSCROLL
        LDX #$00
        STX MMC3_BANK_SELECT            ; CHR registers 0-5
        LDA mmc3_chr_shadow
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA mmc3_chr_shadow+1
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA mmc3_chr_shadow+2
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA mmc3_chr_shadow+3
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA mmc3_chr_shadow+4
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA mmc3_chr_shadow+5
        STA MMC3_BANK_DATA
        RTS

; Same while the bomb blast is on screen (every other frame).
Nmi_UpdateVideoBomb:                    ; $DD3E
        LDA #$3F                        ; $3F00: palette
        STA PPUADDR
        LDX #$00
        STX PPUADDR
        LDY palette                     ; background all backdrop, blast in palette 3
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        STY PPUDATA
        LDA #$20                        ; white, light blue, red
        STA PPUDATA
        LDA #$22                        ; white, light blue, red
        STA PPUDATA
        LDA #$15                        ; white, light blue, red
        STA PPUDATA
        TSX                             ; read the sprite palettes with the stack pointer
        STX saved_sp
        LDX #<(palette+12)
        TXS
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        STY PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        PLA
        STA PPUDATA
        LDX saved_sp
        TXS
        LDA #$3F                        ; leave the palette, else its colour would show
        STA PPUADDR
        LDX #$00
        STX PPUADDR
        STX PPUADDR
        STX PPUADDR
        LDA #$80                        ; scroll that puts the blast at bomb_x
        SEC
        SBC bomb_x
        TAY
        LDA #PPUCTRL_PLAYFIELD>>1
        ROL A                           ; borrow picks the name table
        STA PPUCTRL
        STA PPUCTRL
        LDA ppumask_shadow
        STA PPUMASK
        STY PPUSCROLL
        STX PPUSCROLL
        LDA #<Irq_BombBottom
        STA irq_handler
        LDA #>Irq_BombBottom
        STA irq_handler+1
        LDA #$CE                        ; IRQ at the end of the play field
        STA MMC3_IRQ_LATCH
        STX MMC3_IRQ_RELOAD
        STA MMC3_IRQ_ENABLE
        STX MMC3_BANK_SELECT
        LDA #$4C                        ; CHR banks of the blast
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA #$4E                        ; second bank of the pair
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA mmc3_chr_shadow+2
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA mmc3_chr_shadow+3
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA mmc3_chr_shadow+4
        STA MMC3_BANK_DATA
        INX
        STX MMC3_BANK_SELECT
        LDA mmc3_chr_shadow+5
        STA MMC3_BANK_DATA
        RTS

; Run vblank_job.
; Jobs are set by the main program and cleared here.
VideoJob_Vblank:                        ; $DE39
        LDX vblank_job
        LDA #JOB_NONE
        STA vblank_job
        LDA VideoJobs,X
        STA nmi_ptr
        LDA VideoJobs+1,X
        STA nmi_ptr+1
        JMP (nmi_ptr)

; Run split_job.
VideoJob_Split:                         ; $DE4C
        LDX split_job
        LDA #JOB_NONE
        STA split_job
        LDA VideoJobs,X
        STA nmi_ptr
        LDA VideoJobs+1,X
        STA nmi_ptr+1
        JMP (nmi_ptr)

; Run bottom_job.
VideoJob_Bottom:                        ; $DE5F
        LDX bottom_job
        LDA #$00
        STA bottom_job
        LDA VideoJobs,X
        STA nmi_ptr
        LDA VideoJobs+1,X
        STA nmi_ptr+1
        JMP (nmi_ptr)

; job routines; jobs are byte offsets into this table.
VideoJobs:                              ; $DE72
        .addr Return, Video_CopyMapRow

; no reader found: $DE76-$DE79
; Spare jobs.
        .addr Return, Return
        .addr Video_DrawBossFrame20x10

; no reader found: $DE7C-$DE7D
; Spare job.
        .addr Return
        .addr Video_DrawBossFrame14x14, Video_CopyPalette, Video_DrawEnemyBlast

; no reader found: $DE84-$DE85
; Spare job.
        .addr Return
        .addr Video_CopyBuffer

; no reader found: $DE88-$DE89
; Job without a user.
        .addr Unused_ReadPpuBuffer

; Copy a 20 x 10 tile picture chosen by enemy 0's frame.
; Unrolled because vblank is short: 200 bytes in about 2,300 cycles.
Video_DrawBossFrame20x10:               ; $DE8A
        LDA prg_r7_shadow
        PHA
        LDA #MMC3_PRG_A000
        STA MMC3_BANK_SELECT
        LDA map_bank
        STA MMC3_BANK_DATA
        LDX enemy_frame                 ; picture number
        LDA MiniBoss5Hatch_PicturesLo,X
        STA nmi_ptr
        LDA MiniBoss5Hatch_PicturesHi,X
        STA nmi_ptr+1
        LDX #$00
        LDY #$00
@row:
        LDA MiniBoss5Hatch_RowAddrHi,X
        STA PPUADDR
        LDA MiniBoss5Hatch_RowAddrLo,X
        STA PPUADDR
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        INX
        CPX #10                         ; ten rows
        BEQ @done
        JMP @row
@done:
        LDA #MMC3_PRG_A000
        STA MMC3_BANK_SELECT
        PLA
        STA MMC3_BANK_DATA
        RTS

; Copy a 14 x 14 tile picture chosen by enemy_anim.
; Same, 196 bytes. Runs in the blanked bottom of the screen.
Video_DrawBossFrame14x14:               ; $DF3E
        LDA #MMC3_PRG_A000
        STA MMC3_BANK_SELECT
        LDA map_bank
        STA MMC3_BANK_DATA
        LDX enemy_anim
        LDA FinalBoss_PicturesLo,X
        STA nmi_ptr
        LDA FinalBoss_PicturesHi,X
        STA nmi_ptr+1
        LDX #$00
        LDY #$00
@row:
        LDA FinalBoss_RowAddrHi,X
        STA PPUADDR
        LDA FinalBoss_RowAddrLo,X
        STA PPUADDR
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        INX
        CPX #14                         ; fourteen rows
        BNE @row
        RTS

; Copy the bomb blast rows; the routine runs on into bank 15.
; 14 tiles in each of 14 rows from bomb_row.
Video_DrawBomb:                         ; $DFBF
        LDA #MMC3_PRG_A000
        STA MMC3_BANK_SELECT
        LDA #BANK_BLAST
        STA MMC3_BANK_DATA
        LDA a:bomb_timer                ; the picture follows the time left: grows, then shrinks
        CMP #$0E                        ; the last 14 frames shrink
        BCS @in_range
        LDA #$00
@in_range:
        AND #$0E                        ; 8 pictures, 2 bytes each
        TAX
        LDA Blast_Pictures,X
        STA nmi_ptr
        LDA Blast_Pictures+1,X
        STA nmi_ptr+1
        LDA bomb_row
        TAX
        CLC
        ADC #14                         ; 14 rows
        STA bomb_row_end
        LDY #$00

; One row of 14 tiles.
Bomb_CopyRow:                           ; $DFE9
        LDA PPUSTATUS
        LDA Bomb_RowAddrHi,X
        STA PPUADDR
        LDA Bomb_RowAddrLo,X
        STA PPUADDR
        LDA (nmi_ptr),Y
        STA PPUDATA
        INY
        LDA (nmi_ptr),Y
