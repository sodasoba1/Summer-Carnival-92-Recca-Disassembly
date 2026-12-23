; Sprite list helpers and fades
; bank 14, $D341-$D405

; Add an 8x16 sprite: A = tile, X = attributes, at sprite_x, sprite_y.
;   In: A = tile, X = attributes, sprite_y, sprite_x
;   Out: sprite_x advanced by 8
;   A and X are kept
Oam_AddSprite:                          ; $D341
        PHA                             ; kept for the caller
        TXA
        PHA
        LDA oam_cursor
        CMP oam_limit
        BEQ @list_full                  ; sprite list full?
        ASL A                           ; 4 bytes per sprite
        ASL A
        TAX
        PLA
        STA oam+2,X
        PLA
        STA oam+1,X
        LDA sprite_y
        STA oam,X
        LDA sprite_x
        STA oam+3,X
        CLC
        ADC #$08                        ; next letter
        STA sprite_x
        INC oam_cursor
        LDA oam+2,X
        TAX
        RTS
@list_full:
        PLA
        TAX
        PLA
        RTS

; Hide all 64 sprites.
Oam_Clear:                              ; $D36F
        LDA #$00
        STA oam_cursor
        LDA #64                         ; all of them
        STA oam_limit

; Hide the sprites from oam_cursor to oam_limit.
Oam_HideRest:                           ; $D377
        LDA oam_limit
        CMP oam_cursor
        BEQ @exit
        ASL A
        ASL A
        STA oam_end
        LDA oam_cursor
        ASL A
        ASL A
        TAX
        LDA #SPRITE_HIDDEN
@loop:
        STA oam,X
        INX
        INX
        INX
        INX                             ; Y = $EF is below the screen
        CPX oam_end
        BNE @loop
@exit:
        RTS

; Turn NMI and rendering on and fade to palette_target.
;   Changes: A, X, Y
FadeIn:                                 ; $D394
        LDA ppuctrl_shadow
        ORA #$80                        ; NMI on
        STA ppuctrl_shadow
        STA PPUCTRL
        JSR Oam_Clear
        JSR WaitFrame                   ; let NMI show the cleared sprites first
        LDX #FADE_START
        STX fade_step
        LDA #$1E                        ; background and sprites on
        STA ppumask_shadow
@step:
        LDY #24                         ; 25 times
@color_loop:
        LDA palette_target,Y            ; each pass is 16 steps ($10) closer to the target
        SEC
        SBC fade_step
        BPL @in_range
        LDA #COLOR_BLACK
@in_range:
        STA palette,Y
        DEY
        BPL @color_loop
        LDA #JOB_PALETTE
        STA vblank_job                  ; send the palette in the next vblank
        LDX #$01
        JSR WaitFrames
        LDA fade_step
        SEC
        SBC #$10                        ; one brightness step
        STA fade_step
        BPL @step
        RTS

; Fade to black, then rendering off and sound channels stopped.
;   Changes: A, X, Y
FadeOut:                                ; $D3D0
        LDX #$04                        ; four brightness steps
        STX fade_step
@step:
        LDY #24                         ; 25 times
@color_loop:
        LDA palette,Y
        SEC
        SBC #$10                        ; one brightness step
        BCS @in_range
        LDA #COLOR_BLACK
@in_range:
        STA palette,Y
        DEY
        BPL @color_loop
        LDA #JOB_PALETTE
        STA vblank_job
        LDX #$01
        JSR WaitFrames
        DEC fade_step
        BNE @step
        LDA ppuctrl_shadow
        AND #$7F                        ; NMI off after the next frame
        STA ppuctrl_shadow
        LDA #$00
        STA ppumask_shadow
        STA irq_enable
        STA snd_request_music
        STA snd_request_sfx
        JMP WaitFrame
