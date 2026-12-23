; PRG bank 12, mapped at $8000-$9FFF
.include "common.inc"

.segment "BANK12"

.include "bank12/hitboxes.asm"
.include "bank12/collisions.asm"
.include "bank12/enemy_kill.asm"
.include "bank12/player_hits.asm"
.include "bank12/background.asm"
.include "bank12/status_bar.asm"
