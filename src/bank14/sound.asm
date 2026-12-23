; Sound engine
; bank 14, $CB10-$D268

; entry: FadeIn
FadeInEntry:                            ; $CB10
        JMP FadeIn

; entry: FadeOut
FadeOutEntry:                           ; $CB13
        JMP FadeOut

; entry: Oam_AddSprite
Oam_AddSpriteEntry:                     ; $CB16
        JMP Oam_AddSprite

; entry: Oam_HideRest
Oam_HideRestEntry:                      ; $CB19
        JMP Oam_HideRest

; entry: Oam_Clear
Oam_ClearEntry:                         ; $CB1C
        JMP Oam_Clear

; entry: Game_Run. No caller found.
Game_RunEntry:                          ; $CB1F
        JMP Game_Run

; entry: Unused_UpdateEnemies. No caller found.
Unused_UpdateEnemiesEntry:              ; $CB22
        JMP Unused_UpdateEnemies

; Called by NMI with PRG banks 6 and 7 mapped: start requested sounds, step all streams, write
; the APU.
Sound_Update:                           ; $CB25
        LDA snd_request_music           ; a new song?
        CMP #SND_NONE
        BEQ @no_music
        LDX #4                          ; music: streams 0-4
        JSR Sound_Start
        LDA #$01
        STA snd_tempo_music
        JSR Sound_InitMusicStacks
        LDA #SND_NONE
        STA snd_request_music
@no_music:
        LDA snd_request_sfx             ; a new effect?
        CMP #SND_NONE
        BEQ @no_sfx
        AND #$C0                        ; lower priority than the one playing: ignore
        CMP snd_sfx_priority
        BCC @ignore
        STA snd_sfx_priority
        LDA snd_request_sfx
        AND #$3F                        ; number without the priority
        LDX #9                          ; effects: streams 5-9
        JSR Sound_Start
        LDA #$01
        STA snd_tempo_sfx
        JSR Sound_InitSfxStacks
@ignore:
        LDA #SND_NONE
        STA snd_request_sfx
@no_sfx:
        LDA #$00                        ; step all ten streams
        STA snd_new_note_mask
        STA snd_active_mask
        LDX #$04                        ; music streams
        JSR Sound_StepStreams
        LDX #$09                        ; effect streams
        JSR Sound_StepStreams
        LDA snd_active_mask
        AND #$0F                        ; pulse, triangle and noise; DPCM below
        STA snd_active_mask             ; build $4015
        LDA APU_4015                    ; sample still playing?
        AND #$10                        ; DPCM bit
        ORA snd_active_mask
        LDY snd_new_note_mask
        CPY #$10                        ; new note on the sample channel?
        BCC @set_channels
        LDY snd_note+4
        CPY #NOTE_REST
        BEQ @set_channels
        AND #$0F                        ; stop the old sample
        STA APU_4015
        LDA Sound_DmcTable+1,Y
        STA APU_4011
        LDA Sound_DmcTable,Y
        STA APU_4010
        LDA Sound_DmcAddress,Y
        STA APU_4012
        LDA Sound_DmcAddress+1,Y
        STA APU_4013
        LDA snd_active_mask
        ORA #$10                        ; DPCM on
@set_channels:
        STA APU_4015
        LDX #$00                        ; snd_ptr = channel, snd_ptr+1 = its register offset
        STX snd_ptr
        STX snd_ptr+1
@channel_loop:
        JSR Sound_ChannelVolume         ; volume and duty
        LDY snd_tmp
        LDX snd_ptr+1
        CPX #$08                        ; the triangle has no volume
        BCC @volume
        LDA #$FF                        ; gate always open
        BNE @set_volume
@volume:
        ORA snd_duty,Y
        ORA #$30                        ; length counter off, constant volume
@set_volume:
        STA APU_4000,X
        JSR Sound_ChannelVibrato        ; vibrato
        LDA snd_tmp+1
        CMP #NOTE_REST                  ; add transpose
        BCS @no_transpose
        ADC snd_transpose,Y
@no_transpose:
        ASL A                           ; two bytes per period
        CPX #$08                        ; no sweep on the triangle
        BCS @no_sweep
        PHA
        LDA snd_sweep,Y
        STA APU_4001,X
        PLA
@no_sweep:
        TAY                             ; period plus vibrato
        CLC
        LDA Sound_PeriodTable,Y
        ADC snd_chan
        STA snd_cmd
        LDA Sound_PeriodTable+1,Y
        STA snd_tmp+1
        ADC snd_tmp2
        CMP snd_tmp+1
        BEQ @set_period                 ; vibrato may not carry into the high byte: that would restart the note
        LDA snd_cmd
        AND #$80                        ; clamp the low byte instead
        BEQ @clamp
        LDA #$FF                        ; $FF if it went below 0, else 0; inverted: 0 or $FF
@clamp:
        EOR #$FF                        ; $FF if it went below 0, else 0; inverted: 0 or $FF
        STA snd_cmd
        LDA snd_tmp+1
@set_period:
        STA snd_tmp2
        LDA snd_cmd
        STA APU_4002,X
        LSR snd_new_note_mask           ; restart the note only when it is new
        BCC @old_note
        LDA snd_tmp2
        AND #$07                        ; period: 11 bits
        ORA #$08                        ; length counter: longest value
        STA APU_4003,X                  ; long length counter
@old_note:
        CLC
        LDA snd_ptr+1
        ADC #$04                        ; next channel's registers
        STA snd_ptr+1
        INC snd_ptr
        LDX snd_ptr
        CPX #$03                        ; the three tone channels
        BCC @channel_loop
        JSR Sound_ChannelVolume         ; noise channel
        ORA #$30                        ; length counter off, constant volume
        STA APU_400C
        LDY snd_tmp+1
        STY APU_400E
        LSR snd_new_note_mask
        BCC @no_noise
        LDA #$08                        ; length counter: longest value
        STA APU_400F
@no_noise:
        LDX #$01                        ; collect the active bits of both halves for the game
        LDY #$09                        ; last effect stream
@half_loop:
        LDA #$04                        ; five streams each
        STA snd_ptr+1
        LDA #$00
        STA snd_ptr
@bit_loop:
        LDA snd_stream_hi,Y
        CMP #$80                        ; carry: stream is on
        ROL snd_ptr
        DEY
        DEC snd_ptr+1
        BPL @bit_loop
        LDA snd_ptr
        ASL A
        CMP #$01
        ROR A
        STA snd_channel_status,X
        DEX
        BPL @half_loop
        RTS

; Rest: volume 0.
Sound_ChannelSilent:                    ; $CC61
        LSR snd_active_mask
        LDA snd_note_flags,X

Sound_KeepFlags:                        ; $CC66
        AND #$1F                        ; stream number
        STA snd_tmp
        LDA #$54                        ; NOTE_REST
        STA snd_tmp+1
        LDA #$00
        RTS

; Volume of the current channel from its envelope.
Sound_ChannelVolume:                    ; $CC71
        LDA snd_note,X                  ; in: X = channel; out: A = volume, snd_tmp = note flags
        CMP #NOTE_REST
        BEQ Sound_ChannelSilent
        STA snd_tmp+1
        LDA snd_note_flags,X
        LSR snd_active_mask
        BCC Sound_KeepFlags             ; channel not playing
        STA snd_tmp
        AND #$1F                        ; stream number
        TAX
        LDA snd_tmp                     ; bits 6-5 (carry counts as a ninth bit): envelope group
        ROL A
        ROL A
        ROL A
        ROL A
        AND #$03                        ; group 0-3
        TAY
        LDA snd_tmp
        ROL A                           ; bit 7: vibrato group
        ROL A
        AND #$01
        STA snd_tmp2
        CLC
        LDA Sound_EnvelopeGroupOffset,Y
        ADC Sound_EnvelopeChannelOffset,X
        TAY                             ; envelope number * 3
        LDA snd_env_select,Y
        TAY
        STX snd_tmp
        CLC
        LDA snd_env_phase,X
        STA snd_chan                    ; phase: upper digit = position, lower digit = fraction
        ADC Sound_EnvelopeRanges+1,Y
        STA snd_env_phase,X
        LDA snd_chan                    ; whole steps
        LSR A
        LSR A
        LSR A
        LSR A
        PHA
        CLC
        ADC Sound_EnvelopeRanges,Y
        CMP Sound_EnvelopeEnds,Y
        BCC @in_range                   ; past the end: stay on the last value
        LDA snd_chan
        STA snd_env_phase,X
        LDA Sound_EnvelopeEnds,Y
        SBC #$01
@in_range:
        TAY
        PLA
        LDA Sound_EnvelopeData,Y
        BCS @have_volume                ; carry set: at the end, the lower digit holds the last volume
        LSR A                           ; otherwise the upper digit
        LSR A
        LSR A
        LSR A
@have_volume:
        AND #$0F                        ; lower digit
        LDX snd_ptr
        RTS

; Pitch offset of the current channel.
; Works like the envelope; the result is a signed value, doubled.
Sound_ChannelVibrato:                   ; $CCDA
        LDX snd_tmp2
        CLC
        LDA Sound_VibratoGroupOffset,X
        ADC Sound_VibratoChannelOffset,Y
        TAX
        LDA snd_vibrato_select,X
        TAX
        CLC
        LDA snd_vibrato_phase,Y
        STA snd_chan
        ADC Sound_VibratoRanges+1,X
        STA snd_vibrato_phase,Y
        LDA snd_chan
        LSR A
        LSR A
        LSR A
        LSR A
        PHA
        CLC
        ADC Sound_VibratoRanges,X
        CMP Sound_VibratoEnds,X
        BCC @in_range                   ; past the end: stay on the last value
        LDA snd_chan
        STA snd_vibrato_phase,Y
        LDA Sound_VibratoEnds,X
        SBC #$01
@in_range:
        TAY
        PLA
        LDA Sound_VibratoData,Y
        BCS @have_offset                ; carry set: at the end, take the lower digit
        LSR A
        LSR A
        LSR A
        LSR A
@have_offset:
        AND #$0F                        ; lower digit
        LDY #$00
        CMP #$08                        ; 8-15 are negative
        BCC @positive
        ORA #$F0                        ; sign
        DEY
@positive:
        STY snd_tmp2
        ASL A
        ROL snd_tmp2
        STA snd_chan
        LDY snd_tmp
        LDX snd_ptr+1
        RTS

; Step five channels ending at X.
Sound_StepStreams:                      ; $CD30
        LDA #4                          ; five streams
        STA snd_tmp2
@loop:
        LDA snd_stream_hi,X             ; bit 7 clear: stream is off
        BPL @next
        STA snd_ptr+1
        LDA snd_stream_lo,X
        STA snd_ptr
        LDA snd_active_mask
        ORA Sound_ChannelBits,X
        STA snd_active_mask
        JSR Sound_StepChannel
@next:
        DEX
        DEC snd_tmp2
        BPL @loop
        RTS

; The note goes on: read it again, two bytes back.
Sound_HoldNote:                         ; $CD50
        LDY #$00
        LDA snd_ptr
        SBC #$02                        ; carry is clear: 2 + 1
        STA snd_ptr
        BCS @no_borrow
        DEC snd_ptr+1
@no_borrow:
        LDA (snd_ptr),Y
        INY

; Read a two-byte note.
Sound_ReadNote:                         ; $CD5F
        STX snd_chan
        LDX snd_tmp2
        STA snd_note,X
        LDA (snd_ptr),Y
        STA snd_tmp+1
        AND #$E0                        ; bit 7 vibrato group, bits 6-5 envelope group, stream number below
        ORA snd_chan
        STA snd_note_flags,X
        LDX snd_chan
        RTS

Sound_ChannelBits:                      ; $CD73
        .byte $01, $02, $04, $08, $10, $01, $02, $04, $08, $10

; Count down the note timer and parse when it expires.
Sound_StepChannel:                      ; $CD7D
        LDY #$00
        CPX #5                          ; music and effects have a tempo each
        BCC @music
        LDY #5                          ; effects: snd_tempo_sfx
@music:
        SEC                             ; timer runs out: next note
        LDA snd_timer,X
        SBC snd_tempo_music,Y
        STA snd_timer,X
        BCS Sound_HoldNote
        LDY #$00

; Parse stream bytes until a note is read.
Sound_Parse:                            ; $CD93
        LDA (snd_ptr),Y
        INY
        CMP #$E0                        ; commands start here
        BCS Sound_RunCommand            ; below $E0 = note
        JSR Sound_ReadNote
        INY
        LDA snd_new_note_mask
        ORA Sound_ChannelBits,X
        STA snd_new_note_mask
        LDA snd_tmp+1
        AND #$1F                        ; length - 1
        CLC
        ADC #$01
        ASL A                           ; duration * 4
        ASL A
        ADC snd_timer,X
        STA snd_timer,X
        CLC
        TYA
        ADC snd_ptr
        STA snd_stream_lo,X
        LDA #$00
        ADC snd_ptr+1
        STA snd_stream_hi,X
        LDA Sound_NoteResets,X          ; restart vibrato...
        BMI @envelope
        STA snd_vibrato_phase,X
@envelope:
        LDA Sound_NoteEnvResets,X       ; ...and envelope
        BMI @exit
        STA snd_env_phase,X
@exit:
        RTS

; Vibrato start value per stream; $FF = goes on from where it is.
Sound_NoteResets:                       ; $CDD3
        .byte $00, $00, $00, $FF, $FF, $00, $00, $00, $FF, $FF

; Same for the envelope.
Sound_NoteEnvResets:                    ; $CDDD
        .byte $00, $00, $00, $00, $FF, $00, $00, $00, $00, $FF

Sound_RunCommand:                       ; $CDE7
        STX snd_chan
        AND #$1F                        ; 0-31
        STA snd_cmd
        ASL A
        TAX
        LDA Sound_CommandTable,X
        STA snd_tmp
        LDA Sound_CommandTable+1,X
        STA snd_tmp+1
        LDX snd_chan
        JMP (snd_tmp)

; handlers for stream bytes $E0-$FF.
Sound_CommandTable:                     ; $CDFE
        .addr Sound_Parse, Sound_Parse, Sound_Parse, Sound_Parse
        .addr Sound_Parse, Sound_Parse, Sound_Parse, Sound_Parse
        .addr SoundCmd_Envelope, SoundCmd_Envelope, SoundCmd_Envelope, SoundCmd_Envelope
        .addr SoundCmd_Vibrato, SoundCmd_Vibrato, Sound_Parse, Sound_Parse
        .addr SoundCmd_Duty, SoundCmd_Duty, SoundCmd_Duty, SoundCmd_Duty
        .addr SoundCmd_LoopStart, SoundCmd_LoopEnd, SoundCmd_SweepOff, SoundCmd_Sweep
        .addr SoundCmd_Transpose, SoundCmd_Tempo, SoundCmd_Skip, Sound_Parse
        .addr SoundCmd_Call, SoundCmd_Jump, SoundCmd_Return, SoundCmd_End

Sound_EnvelopeGroupOffset:              ; $CE3E
        .byte $00, $08, $10, $18

Sound_EnvelopeChannelOffset:            ; $CE42
        .byte $00, $01, $02, $03, $03, $04, $05, $06, $07, $07

; $E8-$EB n: envelope n for one of four volume groups.
SoundCmd_Envelope:                      ; $CE4C
        LDA Sound_EnvelopeChannelOffset,X
        STA snd_tmp+1
        LDA snd_cmd
        AND #$03                        ; group 0-3
        TAX
        LDA Sound_EnvelopeGroupOffset,X
        CLC
        ADC snd_tmp+1
        TAX
        LDA (snd_ptr),Y
        ASL A                           ; number * 3: start, speed, end
        CLC
        ADC (snd_ptr),Y
        INY
        STA snd_env_select,X
        LDX snd_chan
        JMP Sound_Parse

Sound_VibratoGroupOffset:               ; $CE6C
        .byte $00, $06

Sound_VibratoChannelOffset:             ; $CE6E
        .byte $00, $01, $02, $02, $02, $03, $04, $05, $02, $02

; $EC-$ED n: vibrato n for one of two groups. The offsets above are shared by triangle, noise and
; DPCM, so a vibrato set in a noise or DPCM stream is the triangle's. There are vibratos 0-8;
; the final boss song also asks for number 9, which reads past the table and raises the note.
SoundCmd_Vibrato:                       ; $CE78
        LDA Sound_VibratoChannelOffset,X
        STA snd_tmp+1
        LDA snd_cmd
        AND #$01
        TAX
        LDA Sound_VibratoGroupOffset,X
        CLC
        ADC snd_tmp+1
        TAX
        LDA (snd_ptr),Y
        ASL A                           ; number * 3: start, speed, end
        CLC
        ADC (snd_ptr),Y
        INY
        STA snd_vibrato_select,X
        LDX snd_chan
        JMP Sound_Parse

Sound_DutyBits:                         ; $CE98
        .byte $00, $40, $80, $C0

; $F0-$F3: pulse duty.
SoundCmd_Duty:                          ; $CE9C
        LDA snd_cmd
        AND #$03                        ; duty 0-3
        TAX
        LDA Sound_DutyBits,X
        LDX snd_chan
        STA snd_duty,X
        JMP Sound_Parse

; $F4 n: repeat n times.
; Each stream has a stack of 6 bytes for loops and calls.
SoundCmd_LoopStart:                     ; $CEAC
        LDA snd_stack_ptr,X
        TAX
        LDA (snd_ptr),Y
        INY
        STA snd_stack,X
        DEX
        TXA
        LDX snd_chan
        STA snd_stack_ptr,X
        JMP Sound_Parse

; $F6
SoundCmd_SweepOff:                      ; $CEBE
        LDA #$00
        STA snd_sweep,X
        JMP Sound_Parse

; $F7 n (n is then also read as the next note).
SoundCmd_Sweep:                         ; $CEC6
        LDA (snd_ptr),Y
        STA snd_sweep,X
        JMP Sound_Parse                 ; the byte is not skipped, so it is also taken as the next note

; $F8 n
SoundCmd_Transpose:                     ; $CECE
        LDA (snd_ptr),Y
        STA snd_transpose,X
        INY
        JMP Sound_Parse

; $F9 n
SoundCmd_Tempo:                         ; $CED7
        LDA (snd_ptr),Y
        INY
        CPX #5                          ; effect streams have their own tempo
        BCS @sfx
        STA snd_tempo_music
        JMP Sound_Parse
@sfx:
        STA snd_tempo_sfx
        JMP Sound_Parse

; $FA n: ignored.
SoundCmd_Skip:                          ; $CEEA
        LDA (snd_ptr),Y
        INY
        JMP Sound_Parse

; $FC addr
SoundCmd_Call:                          ; $CEF0
        LDA (snd_ptr),Y
        INY
        STA snd_tmp
        LDA (snd_ptr),Y
        INY
        STA snd_tmp+1
        TYA                             ; return address = here
        LDY snd_stack_ptr,X
        CLC
        ADC snd_ptr
        STA snd_stack,Y
        DEY
        LDA #$00
        ADC snd_ptr+1
        STA snd_stack,Y
        DEY
        STY snd_stack_ptr,X
        LDA snd_tmp+1
        STA snd_ptr+1
        LDA snd_tmp
        STA snd_ptr
        LDY #$00
        JMP Sound_Parse

; Drop the counter and skip the address.
SoundCmd_LoopDone:                      ; $CF1B
        INY
        INY
        TXA
        LDX snd_chan
        STA snd_stack_ptr,X
        JMP Sound_Parse

; $F5 addr: jump back until the count runs out.
SoundCmd_LoopEnd:                       ; $CF25
        LDA snd_stack_ptr,X
        TAX
        INX
        DEC snd_stack,X
        BEQ SoundCmd_LoopDone
        LDX snd_chan

; $FD addr
SoundCmd_Jump:                          ; $CF30
        LDA (snd_ptr),Y
        INY
        PHA
        LDA (snd_ptr),Y
        STA snd_ptr+1
        PLA
        STA snd_ptr
        LDY #$00
        JMP Sound_Parse

; $FE
SoundCmd_Return:                        ; $CF40
        LDY snd_stack_ptr,X
        INY
        LDA snd_stack,Y
        STA snd_ptr+1
        INY
        LDA snd_stack,Y
        STA snd_ptr
        STY snd_stack_ptr,X
        LDY #$00
        JMP Sound_Parse

; $FF: channel off.
SoundCmd_End:                           ; $CF55
        LDA #$00                        ; stream off
        STA snd_stream_hi,X
        STA snd_sfx_priority            ; any effect may follow
        LDA Sound_ChannelBits,X
        EOR #$1F                        ; the low five bits only
        AND snd_active_mask
        STA snd_active_mask
        LDX snd_tmp2
        LDA #NOTE_REST
        STA snd_note,X
        LDA snd_chan
        STA snd_note_flags,X
        TAX
        RTS

; Load the five stream pointers of sound A; X = last channel.
;   In: A = sound number, X = 4 (music) or 9 (effects)
;   Changes: A, X, Y
; A header is ten bytes: five stream addresses.
Sound_Start:                            ; $CF72
        STA snd_ptr                     ; A x 10 = header offset
        LDY #$00
        STY snd_ptr+1
        ASL A                           ; times 5...
        ROL snd_ptr+1
        ASL A
        ROL snd_ptr+1
        ADC snd_ptr
        BCC @no_carry
        INC snd_ptr+1
@no_carry:
        ASL A                           ; ...times 2 = 10 bytes per sound
        ROL snd_ptr+1
        STA snd_ptr
        LDA snd_ptr+1
        ORA #>Sound_Headers
        STA snd_ptr+1
        LDY #$04                        ; five streams
        STY snd_tmp
        LDY #9 + <Sound_Headers
@loop:
        LDA (snd_ptr),Y
        STA snd_stream_hi,X
        DEY
        LDA (snd_ptr),Y
        STA snd_stream_lo,X
        LDA #$00                        ; start with the first note at once
        STA snd_timer,X
        CPY #3 + <Sound_Headers
        BCS @no_sweep
        STA snd_sweep,X
@no_sweep:
        CPY #5 + <Sound_Headers
        BCS @no_transpose
        STA snd_transpose,X
@no_transpose:
        DEX
        DEY
        DEC snd_tmp
        BPL @loop
        LDA #$00
        STA APU_4011                    ; sample output to zero
        RTS

Sound_Init:                             ; $CFBF
        LDA #$00
        STA APU_4010
        LDA #$40                        ; no frame counter interrupt
        STA APU_4017
        LDA #$0F                        ; all but DPCM on
        STA APU_4015
        LDY #$00
        STY APU_4001
        STY APU_4005
        STY snd_active_mask
        STY snd_new_note_mask
        STY snd_sfx_priority
        DEY
        STY snd_request_music
        STY snd_request_sfx
        JSR Sound_InitMusicStacks

Sound_InitSfxStacks:                    ; $CFE4
        LDA #$23                        ; last byte of each stream's 6-byte stack
        LDX #$00
@loop:
        STA snd_stack_ptr+5,X
        CLC
        ADC #$06                        ; six stack bytes per stream
        INX
        CPX #5                          ; five streams
        BCC @loop
        RTS

Sound_InitMusicStacks:                  ; $CFF3
        LDA #$05                        ; last byte of the first stack
        LDX #$00
@loop:
        STA snd_stack_ptr,X
        CLC
        ADC #$06                        ; six stack bytes per stream
        INX
        CPX #5                          ; five streams
        BCC @loop
        RTS

; 84 timer periods.
Sound_PeriodTable:                      ; $D002
        .byte $AE, $06, $4E, $06, $F3, $05, $9E, $05, $4D, $05, $01, $05, $B9, $04, $75, $04
        .byte $35, $04, $F9, $03, $BF, $03, $8A, $03, $57, $03, $27, $03, $F9, $02, $CF, $02
        .byte $A6, $02, $80, $02, $5C, $02, $3A, $02, $1A, $02, $FC, $01, $DF, $01, $C5, $01
        .byte $AB, $01, $93, $01, $7C, $01, $67, $01, $53, $01, $40, $01, $2E, $01, $1D, $01
        .byte $0D, $01, $FE, $00, $EF, $00, $E2, $00, $D5, $00, $C9, $00, $BE, $00, $B3, $00
        .byte $A9, $00, $A0, $00, $97, $00, $8E, $00, $86, $00, $7F, $00, $77, $00, $71, $00
        .byte $6A, $00, $64, $00, $5F, $00, $59, $00, $54, $00, $50, $00, $4B, $00, $47, $00
        .byte $43, $00, $3F, $00, $3B, $00, $38, $00, $35, $00, $32, $00, $2F, $00, $2C, $00
        .byte $2A, $00, $28, $00, $25, $00, $23, $00, $21, $00, $1F, $00, $1D, $00, $1C, $00
        .byte $1A, $00, $19, $00, $17, $00, $16, $00, $15, $00, $14, $00, $12, $00, $11, $00
        .byte $10, $00, $0F, $00, $0E, $00, $0E, $00, $FF, $FF

; Three bytes per envelope: start, speed in 1/16 bytes per frame, end. Read through two labels.
Sound_EnvelopeRanges:                   ; $D0AC
        .byte $00, $10

Sound_EnvelopeEnds:                     ; $D0AE
        .byte $04, $00, $05, $04, $04, $10, $0A, $15, $01, $16, $0A, $01, $15, $16, $03, $17
        .byte $17, $04, $1C, $1C, $04, $22, $22, $01, $2A, $2A, $01, $2B, $2B, $01, $2C, $2C
        .byte $04, $39, $39, $0A, $48, $48, $13, $4F, $2C, $0A, $39, $17, $07, $1C, $4F, $01
        .byte $50, $50, $01, $51, $51, $01, $52, $52, $01, $53, $53, $01, $54, $2C, $01, $39
        .byte $0A, $04, $15, $54, $05, $5C, $5C, $05, $66, $66, $05, $6F, $6F, $02, $7C, $2C
        .byte $06, $39

; One volume per byte in the upper digit; in an envelope's last byte the lower digit is held.
Sound_EnvelopeData:                     ; $D100
        .byte $86, $54, $32, $10, $FF, $FF, $CA, $64, $32, $10, $12, $34, $34, $34, $34, $34
        .byte $34, $34, $34, $34, $34, $44, $33, $43, $21, $32, $12, $10, $64, $34, $32, $43
        .byte $21, $00, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $A0, $77, $55, $12, $34, $56, $56
        .byte $56, $56, $56, $54, $34, $32, $32, $12, $10, $BB, $AA, $98, $76, $55, $55, $44
        .byte $44, $33, $32, $22, $11, $12, $21, $11, $67, $65, $43, $21, $43, $21, $00, $22
        .byte $11, $66, $88, $99, $23, $43, $32, $21, $21, $21, $21, $21, $46, $24, $62, $46
        .byte $23, $51, $35, $13, $51, $00, $34, $55, $43, $21, $21, $21, $21, $21, $10, $11
        .byte $22, $33, $43, $43, $43, $43, $43, $32, $32, $12, $12, $10

; Three bytes per vibrato: start, speed, end.
Sound_VibratoRanges:                    ; $D17C
        .byte $00, $04

Sound_VibratoEnds:                      ; $D17E
        .byte $10, $10, $14, $20, $10, $23, $20, $20, $14, $30, $20, $23, $30, $30, $04, $3B
        .byte $3B, $04, $3E, $10, $04, $20, $30, $02, $3B

; One signed offset per byte, digits used as in the envelopes.
Sound_VibratoData:                      ; $D197
        .byte $00, $00, $00, $00, $00, $00, $01, $0F, $02, $0E, $02, $0E, $02, $0E, $01, $00
        .byte $77, $66, $55, $44, $33, $22, $11, $00, $FF, $EE, $DD, $CC, $BB, $AA, $99, $88
        .byte $88, $99, $AA, $BB, $CC, $DD, $EE, $FF, $00, $11, $22, $33, $44, $55, $66, $77
        .byte $00, $20, $E0, $20, $E0, $20, $E0, $30, $D0, $30, $D0, $00, $00, $00

; rate, level, address, length per drum note.
Sound_DmcTable:                         ; $D1D5
        .byte $0F, $3C

Sound_DmcAddress:                       ; $D1D7
        .byte $00, $10, $0F, $40, $24, $20, $0F, $40, $1E, $18, $0E, $40, $1E, $18, $0D, $40
        .byte $1E, $18, $0F, $3C, $04, $34, $0D, $3C, $04, $34, $0C, $3C, $04, $34, $0B, $3C
        .byte $04, $34, $0A, $3C, $04, $34, $0F, $40, $11, $34, $0E, $40, $11, $34, $0D, $40
        .byte $11, $34, $0C, $40, $11, $34, $0B, $40, $11, $34, $0A, $40, $11, $34, $09, $40
        .byte $11, $34, $08, $40, $11, $34, $07, $40, $11, $34, $06, $40, $11, $34, $05, $40
        .byte $11, $34, $02, $40, $11, $34, $04, $40, $11, $34, $03, $40, $11, $34, $02, $40
        .byte $11, $34, $01, $40, $11, $34, $00, $40, $11, $34, $0F, $30, $2C, $1C, $0E, $30
        .byte $2C, $1C, $0D, $30, $2C, $1C, $0C, $30, $2C, $1C, $0B, $30, $2C, $1C, $0A, $30
        .byte $2C, $1C, $09, $30, $2C, $1C, $08, $30, $2C, $1C, $07, $30, $2C, $1C, $0F, $30
        .byte $33, $01
