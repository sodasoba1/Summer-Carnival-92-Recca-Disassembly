; Sound stream commands for Sound_Parse (bank 14). Notes are byte pairs: pitch ($54 = rest),
; then vibrato group in bit 7, envelope group in bits 6-5 and length - 1 in bits 4-0. See docs/SOUND.md.

.macro m_ContE0
        .byte $E0
.endmacro
.macro m_ContE1
        .byte $E1
.endmacro
.macro m_ContE2
        .byte $E2
.endmacro
.macro m_ContE3
        .byte $E3
.endmacro
.macro m_ContE4
        .byte $E4
.endmacro
.macro m_ContE5
        .byte $E5
.endmacro
.macro m_ContE6
        .byte $E6
.endmacro
.macro m_ContE7
        .byte $E7
.endmacro
.macro m_Envelope0 value
        .byte $E8, value
.endmacro
.macro m_Envelope1 value
        .byte $E9, value
.endmacro
.macro m_Envelope2 value
        .byte $EA, value
.endmacro
.macro m_Envelope3 value
        .byte $EB, value
.endmacro
.macro m_Vibrato0 value
        .byte $EC, value
.endmacro
.macro m_Vibrato1 value
        .byte $ED, value
.endmacro
.macro m_ContEE
        .byte $EE
.endmacro
.macro m_ContEF
        .byte $EF
.endmacro
.macro m_Duty0
        .byte $F0
.endmacro
.macro m_Duty1
        .byte $F1
.endmacro
.macro m_Duty2
        .byte $F2
.endmacro
.macro m_Duty3
        .byte $F3
.endmacro
.macro m_LoopStart value
        .byte $F4, value
.endmacro
.macro m_LoopEnd target
        .byte $F5, <(target), >(target)
.endmacro
.macro m_SweepOff
        .byte $F6
.endmacro
.macro m_Sweep
        .byte $F7
.endmacro
.macro m_Transpose value
        .byte $F8, value
.endmacro
.macro m_Tempo value
        .byte $F9, value
.endmacro
.macro m_Skip value
        .byte $FA, value
.endmacro
.macro m_ContFB
        .byte $FB
.endmacro
.macro m_Call target
        .byte $FC, <(target), >(target)
.endmacro
.macro m_Jump target
        .byte $FD, <(target), >(target)
.endmacro
.macro m_Return
        .byte $FE
.endmacro
.macro m_End
        .byte $FF
.endmacro
