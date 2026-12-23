; PRG bank 14, mapped at $C000-$DFFF
.include "common.inc"

.segment "BANK14"

.include "bank14/samples.asm"
.include "bank14/sound.asm"
.include "bank14/boot.asm"
.include "bank14/sprites_fades.asm"
.include "bank14/main.asm"
.include "bank14/stage_init.asm"
.include "bank14/input_demo.asm"
.include "bank14/title.asm"
.include "bank14/nmi.asm"
