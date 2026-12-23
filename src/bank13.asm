; PRG bank 13, mapped at $8000-$9FFF
.include "common.inc"

.segment "BANK13"

.include "bank13/boot_screens.asm"
.include "bank13/results.asm"
.include "bank13/sound_test.asm"
.include "bank13/screens.asm"
