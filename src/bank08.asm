; PRG bank 8, mapped at $8000-$9FFF
.include "common.inc"

.segment "BANK08"

.include "bank08/script_engine.asm"
.include "bank08/spawn_commands.asm"
.include "bank08/spawn_common.asm"
.include "bank08/stage_script.asm"
