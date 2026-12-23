; Free-slot search
; bank 15, $E9D2-$EA3B

; Collect A free shot slots in slot_list; N set = not enough.
;   In: A = count
;   Out: slot_list+1.. = slots, N set if not enough
;   Changes: A, Y
FindFreeShots:                          ; $E9D2
        STA count
        LDY #$0B                        ; the last four belong to the options
@next_slot:
        LDA a:shot_flags,Y
        BMI @next
        TYA
        LDY count
        STA a:slot_list,Y               ; filled from the end
        TAY
        DEC count
        BEQ @exit
@next:
        DEY
        BPL @next_slot
@exit:
        RTS

; Next free enemy slot in Y; N set = none.
;   Out: Y = slot, N set if none
;   Changes: A
FindFreeEnemy:                          ; $E9EA
        LDY enemy_free_scan
        BMI @exit                       ; known to be full in this frame
@next_slot:
        LDA a:enemy_flags,Y
        BPL @inactive
        DEY
        BPL @next_slot
@inactive:
        STY enemy_free_scan             ; the next search starts here
@exit:
        RTS

; Collect A free enemy slots in slot_list; N set = not enough.
;   In: A = count
;   Out: slot_list+1.. = slots, N set if not enough
;   Changes: A, Y
FindFreeEnemies:                        ; $E9F9
        LDY enemy_free_scan
        BMI @exit
        STA count
@next_slot:
        LDA a:enemy_flags,Y
        BMI @next
        TYA
        LDY count
        STA a:slot_list,Y
        TAY
        DEC count
        BEQ @exit
@next:
        DEY
        BPL @next_slot
@exit:
        RTS

; Next free bullet slot in Y; N set = none.
;   Out: Y = slot, N set if none
;   Changes: A
FindFreeBullet:                         ; $EA13
        LDY bullet_free_scan
        BMI @exit                       ; known to be full in this frame
@next_slot:
        LDA bullet_flags,Y
        BPL @inactive
        DEY
        BPL @next_slot
@inactive:
        STY bullet_free_scan            ; the next search starts here
@exit:
        RTS

; Collect A free bullet slots in slot_list; N set = not enough.
;   In: A = count
;   Out: slot_list+1.. = slots, N set if not enough
;   Changes: A, Y
FindFreeBullets:                        ; $EA22
        LDY bullet_free_scan
        BMI @exit
        STA count
@next_slot:
        LDA bullet_flags,Y
        BMI @next
        TYA
        LDY count
        STA a:slot_list,Y
        TAY
        DEC count
        BEQ @exit
@next:
        DEY
        BPL @next_slot
@exit:
        RTS
