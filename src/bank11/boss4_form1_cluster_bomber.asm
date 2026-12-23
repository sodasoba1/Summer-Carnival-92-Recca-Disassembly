; Boss4Form1ClusterBomber
; bank 11, $A733-$A85A

; Type $2A: boss: appears at random places, throws itself at the player.
; Slot 1 holds the flash or the bomb it throws. enemy_vx keeps the hit points while it cannot be hit.
Boss4Form1ClusterBomber_Update:         ; $A733
        LDY enemy_state,X
        LDA Boss4Form1ClusterBomber_States,Y
        STA ptr
        LDA Boss4Form1ClusterBomber_StatesHi,Y
        STA ptr+1
        JMP (ptr)

; State handlers, low bytes then high bytes.
Boss4Form1ClusterBomber_States:         ; $A743
        .lobytes Boss4Form1ClusterBomber_Appear, Boss4Form1ClusterBomber_Flicker
        .lobytes Boss4Form1ClusterBomber_Open, Boss4Form1ClusterBomber_Throw
        .lobytes Boss4Form1ClusterBomber_Close, Boss4Form1ClusterBomber_Vanish
        .lobytes Boss4Form1ClusterBomber_Flicker, Boss4Form1ClusterBomber_PickPlace

Boss4Form1ClusterBomber_StatesHi:       ; $A74B
        .hibytes Boss4Form1ClusterBomber_Appear, Boss4Form1ClusterBomber_Flicker
        .hibytes Boss4Form1ClusterBomber_Open, Boss4Form1ClusterBomber_Throw
        .hibytes Boss4Form1ClusterBomber_Close, Boss4Form1ClusterBomber_Vanish
        .hibytes Boss4Form1ClusterBomber_Flicker, Boss4Form1ClusterBomber_PickPlace

Boss4Form1ClusterBomber_Vanish:         ; $A753
        LDA enemy_flags+1               ; wait until the thrown bomb is gone
        BMI Boss4Form1ClusterBomber_Return
        LDA enemy_hp                    ; put the hit points away
        STA enemy_vx
        LDA #$00
        STA enemy_hp
        LDA #$78                        ; frames of the flash
        BNE Boss4Form1ClusterBomber_SpawnFlash

Boss4Form1ClusterBomber_Appear:         ; $A766
        LDA #$3C                        ; frames of the flash

Boss4Form1ClusterBomber_SpawnFlash:     ; $A768
        STA flash_time
        JSR FindFreeEnemy
        BMI Boss4Form1ClusterBomber_Return
        INC enemy_state
        LDA #OBJ_ACTIVE|OBJ_STILL|OBJ_CHR3|OBJ_PAL2
        STA a:enemy_flags,Y
        LDA #ENEMY_TELEPORT_FLASH
        STA enemy_type,Y
        LDA #$00
        STA enemy_frame,Y
        STA enemy_hp,Y
        LDA enemy_x
        STA enemy_x,Y
        LDA enemy_y
        STA enemy_y,Y
        LDA flash_time
        STA enemy_anim,Y

Boss4Form1ClusterBomber_Return:         ; $A795
        RTS

Boss4Form1ClusterBomber_Flicker:        ; $A796
        INC enemy_var                   ; for 128 frames
        BPL @flicker
        LDA #$00
        STA enemy_var
        STA enemy_frame
        INC enemy_state
        RTS
@flicker:
        LDA game_frame
        AND #$02                        ; two frames each
        LSR A
        TAY
        LDA Boss4Form1ClusterBomber_FlickerFrames,Y
        STA enemy_frame
        RTS

Boss4Form1ClusterBomber_FlickerFrames:  ; $A7B4
        .byte $00, $05

Boss4Form1ClusterBomber_Open:           ; $A7B6
        LDA #$44                        ; frames 0-4, 5 ticks each
        JSR Enemy_AnimLoop
        BNE @animating
        INC enemy_state
@animating:
        RTS

Boss4Form1ClusterBomber_Close:          ; $A7C1
        LDA #$04                        ; back to frame 0, 5 ticks each
        JSR Enemy_AnimBack
        BNE @animating
        INC enemy_state
@animating:
        RTS

Boss4Form1ClusterBomber_Throw:          ; $A7CC
        LDA enemy_flags+1               ; the flash has to end first
        BMI @exit
        INC enemy_state
        LDA enemy_vx                    ; can be hit from now on
        STA enemy_hp
        LDA ship_y                      ; velocity = distance / 64, as whole and fraction
        SEC
        SBC enemy_y
        STA enemy_vy_frac+1
        LDA #$00
        SBC #$00
        STA enemy_vy+1
        LDA ship_x
        SEC
        SBC enemy_x
        STA enemy_vx_frac+1
        LDA #$00
        SBC #$00
        STA enemy_vx+1
        LDY #$01                        ; two shifts: distance * 4 / 256
@loop:
        ASL enemy_vx_frac+1
        ROL enemy_vx+1
        ASL enemy_vy_frac+1
        ROL enemy_vy+1
        DEY
        BPL @loop
        LDA enemy_x
        STA enemy_x+1
        LDA enemy_y
        STA enemy_y+1
        LDA #OBJ_ACTIVE|OBJ_CHR3|OBJ_PAL3
        STA enemy_flags+1
        LDA #ENEMY_THROWN_FLASH
        STA enemy_type+1
        LDA #$00
        STA enemy_frame+1
        STA enemy_anim+1
        STA enemy_x_frac+1
        STA enemy_y_frac+1
        STA enemy_var+1
        STA enemy_angle+1
        LDA #$53                        ; score of the bomb
        STA enemy_score+1
        LDA #$0A                        ; ten hits to destroy it
        STA enemy_hp+1
@exit:
        RTS

Boss4Form1ClusterBomber_PickPlace:      ; $A840
        LDA random                      ; one of 8 columns
        AND #$E0                        ; 32-pixel column, middle
        ORA #$10                        ; 32-pixel column, middle
        STA enemy_x
        LDA random+1                    ; one of 8 rows, 32-144
        AND #$70                        ; 0-112 in steps of 16
        CLC
        ADC #$20                        ; row 32
        STA enemy_y
        LDA #$00
        STA enemy_state
        RTS
