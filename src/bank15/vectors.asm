; Reset entry and vectors
; bank 15, $FF96-$FFFF

; Power-on entry.
Reset:                                  ; $FF96
        SEI
        LDX #$00
        STX MMC3_BANK_SELECT            ; select a PRG register first, with bank layout 0
        JMP Boot

; no reader found: $FF9F-$FFDF
; Zeros up to the cartridge header.
        .res 65, $00

; no reader found: $FFE0-$FFF9
; Standard header of the cartridge, for the manufacturer: the game never reads it. Both checksums
; are right: the sum of all PRG bytes without the checksum itself, and the sum of all CHR bytes.
Cartridge_Header:                       ; $FFE0
        .res 11, $00                    ; title, right-aligned in 16 bytes
        .byte "RECCA"
        .dbyt $28CF                     ; PRG checksum
        .dbyt $E4D9                     ; CHR checksum
        .byte $33                       ; PRG and CHR size
        .byte $04                       ; board type
        .byte $01                       ; title is ASCII
        .byte $04                       ; title length - 1
        .byte $D6                       ; licensee: Naxat
        .byte $31                       ; header checksum

; CPU vectors.
        .addr Nmi, Reset, Irq
