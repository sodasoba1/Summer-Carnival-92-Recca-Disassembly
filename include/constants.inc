; Constants

; Enemy types (enemy_type)
ENEMY_TURRET                = $00
ENEMY_SWEEP_SPINNER         = $01
ENEMY_REBOUNDER             = $02
ENEMY_ITEM_CARRIER          = $03
ENEMY_SPIRAL_SHOOTER        = $04
ENEMY_SLALOM_DROPPER        = $05
ENEMY_DROP_GUNNER           = $06
ENEMY_BOMB_SPRAYER          = $07
ENEMY_HEAVY_ROCKETER        = $08
ENEMY_DIVE_SIDE_SWEEPER     = $09
ENEMY_DIVE_SIDE_SWEEPER_MIRROR = $0A
ENEMY_SIDE_TURNER_L         = $0B
ENEMY_SIDE_TURNER_R         = $0C
ENEMY_SPLITTER              = $0D
ENEMY_DELAYED_HOMING_SHIP   = $0E
ENEMY_DELAYED_HOMING_SHIP_MIRROR = $0F
ENEMY_PARKED_FIGHTER        = $10
ENEMY_PHANTOM               = $11
ENEMY_SCREEN_SWEEPER        = $12
ENEMY_SCREEN_SWEEPER_MIRROR = $13
ENEMY_TAKEOFF_GUNNER        = $14
ENEMY_MECH_SNAKE_HEAD       = $15
ENEMY_ORBIT_RING            = $16
ENEMY_SERPENT               = $17
ENEMY_BEAM_STRAFER_SHIP     = $18
ENEMY_LASER_CANNON_SHIP     = $19
ENEMY_BEAM_DROP_GUNNER_SHIP = $1A
ENEMY_LASER_ORB_JUGGLER     = $1B
ENEMY_CLAW_ARM              = $1C
ENEMY_MECH_ARM              = $1D
ENEMY_LANCER                = $1E
ENEMY_SLALOM                = $1F
ENEMY_HARRIER               = $20
ENEMY_REVENGE_SPINNER       = $21
ENEMY_AIMED_SHOOTER         = $22
ENEMY_PULSE_BEAM_SWEEPER    = $23
ENEMY_TURRET2               = $24
ENEMY_DROP_ROCKET           = $25
ENEMY_BATTLESHIP            = $26
ENEMY_FINAL_BOSS            = $27
ENEMY_POD_ESCORT            = $28
ENEMY_HATCH                 = $29
ENEMY_BOSS4_FORM1_CLUSTER_BOMBER = $2A
ENEMY_LASER_TURRET          = $2B
ENEMY_SPIN_GUNNER           = $2C
ENEMY_DIVE_BOMBER           = $2D
ENEMY_DIVE_BOMBER_MIRROR    = $2E
ENEMY_CALTROP_CARRIER       = $2F
ENEMY_MISSILE_BOMB_SEEKER   = $31
ENEMY_DASHER                = $32
ENEMY_HOMING_ORBS           = $33
ENEMY_BOX_BOUNCER           = $34
ENEMY_MISSILE_STRAFER       = $35
ENEMY_TRIPLE_GUNSHIP        = $36
ENEMY_SQUAD_LEADER          = $37
ENEMY_BOUNCE_DIVER          = $38
ENEMY_SERPENT_B             = $39
ENEMY_LASER_WHIPS           = $3A
ENEMY_MECH_BUG_DROPPER      = $3B
ENEMY_SLALOM_TYPE2          = $3C
ENEMY_SIDE_ARCER            = $3D
ENEMY_ARMOURED_NODE         = $3E
ENEMY_HOMING_MISSILE        = $41
ENEMY_ROCKET                = $42
ENEMY_SPREAD_HOMING_SHIPS   = $43
ENEMY_CORE_SHARD            = $44
ENEMY_HEAVY_ORB_BOMB        = $45
ENEMY_HEAVY_BOUNCING_ORB    = $46
ENEMY_THROWN_FLASH          = $47
ENEMY_SPRAY_BOMB            = $48
ENEMY_SPIRAL_ROCKET         = $49
ENEMY_CALTROP               = $4A
ENEMY_DELAYED_ROCKET        = $4B
ENEMY_GRAVITY_WELL          = $4C
ENEMY_REPULSOR_WELL         = $4D
ENEMY_BOSS2_GUNSHIP         = $60
ENEMY_MINI_BOSS5_HATCH      = $61
ENEMY_BOSS1_ARMS            = $62
ENEMY_BOSS3_LASER_WHIP      = $63
ENEMY_MINI_BOSS6_CANNON     = $64
ENEMY_MINI_BOSS7_WARPER     = $65
ENEMY_BOSS4_FORM2_TURRETS   = $66
ENEMY_MINI_BOSS8_BEAMS      = $67
ENEMY_MINI_BOSS10_TENTACLES = $68
ENEMY_MINI_BOSS9_RAMMER     = $69
ENEMY_TBC_BOSS              = $6A
ENEMY_STAFF_ROLL            = $6C
ENEMY_ENDING_BEAM           = $6D
ENEMY_EXPLOSION_SMALL       = $70
ENEMY_EXPLOSION_BIG         = $71
ENEMY_EXPLOSION_BOSS        = $72
ENEMY_EXPLOSION_CHAIN       = $73
ENEMY_EXPLOSION_DEBRIS      = $74
ENEMY_FALLING_WRECK         = $75
ENEMY_TELEPORT_FLASH        = $76
ENEMY_EXPLOSION_LATE        = $77
ENEMY_ITEM_POINTS           = $78
ENEMY_ITEM_OPTION           = $79
ENEMY_ITEM_WEAPON           = $7A
ENEMY_STAGE_BANNER          = $7B
ENEMY_COMPLETE_BANNER       = $7C
ENEMY_ITEM_ONE_UP           = $7D
ENEMY_START_BANNER          = $7E
ENEMY_DEMO_GAME_OVER        = $7F

; Enemy bullet types (bullet_type)
BULLET_BALL                 = $00
BULLET_SPREAD_DART          = $01
BULLET_DART                 = $02
BULLET_WHIP_ARMS            = $03
BULLET_BEAM                 = $04
BULLET_LASER_BEAM_WIDE4     = $05
BULLET_PAIR_BEAM            = $06
BULLET_BEAM_BURST           = $07
BULLET_DEBRIS               = $08
BULLET_FAN_DART             = $09
BULLET_HATCH_BEAM           = $0A
BULLET_GUNSHIP_BLAST        = $0B
BULLET_LASER_BEAM_WIDE      = $0C
BULLET_PULSE_BEAM_BLUE      = $0D
BULLET_PULSE_BEAM_RED       = $0E
BULLET_TWIST_BEAM           = $0F
BULLET_TEXT_GAME_OVER       = $10
BULLET_TEXT_NAXATSOFT       = $11
BULLET_TEXT_COMPLETE        = $12
BULLET_TEXT_TIME_OVER       = $13
BULLET_TEXT_TIME_UP         = $14
BULLET_ENDING_STAR          = $15

; Player shot types (shot_type)
SHOT_SPARK                  = $00
SHOT_VULCAN                 = $01
SHOT_LASER                  = $02
SHOT_HOMING                 = $03
SHOT_BEAM                   = $04
SHOT_FIVE_WAY               = $05
SHOT_OPTION                 = $06
SHOT_DEBRIS                 = $07

; Ship slot types (ship_type)
SHIP_PLAYER                 = $00
SHIP_PLAYER_EXPLODING       = $01
SHIP_OPTION                 = $02
SHIP_CHARGE_GLOW            = $03
SHIP_PLAYER_AUTOPILOT       = $04

; Main weapons, by the letter on the item: V L B F H
WEAPON_VULCAN               = $00
WEAPON_LASER                = $01
WEAPON_BEAM                 = $02
WEAPON_FIVE_WAY             = $03
WEAPON_HOMING               = $04

; Options, by the letter on the item: F B C R S
OPTION_F                    = $00
OPTION_B                    = $01
OPTION_C                    = $02
OPTION_R                    = $03
OPTION_S                    = $04

; Songs, named after the soundtrack titles; jingles after their use
MUSIC_NONE                  = $00
MUSIC_AD_2302               = $01 ; "AD 2302": unused opening demo; only in the sound test
MUSIC_RECCA                 = $02 ; "Recca": title screen, Area 7
MUSIC_JETTER                = $03 ; "Jetter": Stage 1 first half, Area 5
MUSIC_MOM                   = $04 ; "M.O.M.": Stage 1 second half, Area 3, Area 5
MUSIC_HYDE                  = $05 ; "Hyde": Stage 2, Area 6
MUSIC_HEINER                = $06 ; "Heiner": Score and Time Attack, first half
MUSIC_ELM_39                = $07 ; "Elm-39": Stage 3, Stage 4
MUSIC_GELGOOG               = $08 ; "Gelgoog": Score and Time Attack, second half
MUSIC_TERA                  = $09 ; "Tera": Area 2
MUSIC_DEEPSPACE             = $0A ; "Deepspace": Area 4
MUSIC_CRISIS                = $0B ; "Crisis": bosses
MUSIC_BOTSUNE               = $0C ; "Botsune": final boss
MUSIC_DEATH_TROY            = $0D ; "Death-Troy": staff roll
MUSIC_OVER                  = $0E ; "Over": game over, end of a run
MUSIC_DAD                   = $0F ; "D.A.D.": Area 1
MUSIC_LOVIN_YOU             = $10 ; "Lovin' You": sound test screen, picked at random
MUSIC_DREAMIN_YOU           = $11 ; "Dreamin' You": sound test screen, picked at random
MUSIC_BOSS_CLEAR            = $12
MUSIC_INTRO                 = $14
MUSIC_TIME_WARNING          = $24
MUSIC_THROBBIN_YOU          = $28 ; "Throbbin' You": sound test screen, picked at random

; Sound effects: number, plus priority in bits 7-6
SFX_CURSOR                  = $15
SFX_START                   = $16
SFX_VULCAN                  = $17
SFX_LASER                   = $18
SFX_HOMING                  = $19
SFX_BEAM                    = $1A
SFX_FIVE_WAY                = $1B
SFX_UNUSED1                 = $26
SFX_UNUSED2                 = $27
SFX_EXPLOSION_SMALL         = $60
SFX_WRECK_SMALL             = $61
SFX_BOSS_BEAM               = $62
SFX_EXPLOSION_BIG           = $63
SFX_SPEED                   = $96
SFX_BOMB                    = $9C
SFX_ITEM_POINTS             = $9E
SFX_ITEM_WEAPON             = $9F
SFX_ONE_UP                  = $A5
SFX_PAUSE                   = $D3
SFX_SHIP_LOST               = $DD

; end_message
END_GAME_OVER               = $00
END_COMPLETE                = $01
END_TIME_OVER               = $02
END_TIME_UP                 = $03

; fade_state
FADE_IDLE                   = $00
FADE_IN                     = $01
FADE_OUT                    = $02
FADE_PULSE                  = $03

SND_NONE                    = $FF

; Object flags, all four pools
OBJ_ACTIVE                  = $80
OBJ_STILL                   = $20 ; the pool code does not move it
OBJ_COARSE                  = $10 ; moves in whole pixels
OBJ_CHR1                    = 1 << 2 ; sprite CHR slot 0-3
OBJ_CHR2                    = 2 << 2
OBJ_CHR3                    = 3 << 2
OBJ_CHR_MASK                = 3 << 2
OBJ_PAL1                    = 1 ; sprite palette 0-3
OBJ_PAL2                    = 2
OBJ_PAL3                    = 3
OBJ_PAL_MASK                = 3
; bit 6 depends on the pool
ENEMY_SCROLLS               = $40 ; moves with the background
BULLET_PIERCES              = $40 ; is not used up by a hit
SHOT_PIERCES                = $40 ; flies on through an enemy it kills
SHIP_INVINCIBLE             = $40

HP_INVULNERABLE             = $FF

; Where a spawn record puts the enemy
PLACE_TOP                   = 0
PLACE_BOTTOM                = 1
PLACE_LEFT                  = 2
PLACE_RIGHT                 = 3
PLACE_SCRIPT_Y              = 4
PLACE_MAP_EDGE              = 5

; PRG banks
BANK_DEMO                   = 3
BANK_BLAST                  = 4
BANK_SOUND                  = 6
BANK_SCRIPT                 = 8
BANK_OBJECTS                = 10
BANK_BACKGROUND             = 12
BANK_MENUS                  = 13

; MMC3 register numbers
MMC3_PRG_8000               = 6
MMC3_PRG_A000               = 7

; Digit tiles count up from here
DIGIT_0                     = $20

; Area the ship can reach, and where it starts
SHIP_MIN_X                  = 12
SHIP_MAX_X                  = 244
SHIP_MIN_Y                  = 48
SHIP_MAX_Y                  = 199
SHIP_START_X                = 128
SHIP_START_Y                = 176

; Sprite frames that mark a part of a boss (enemy_frame)
FRAME_BOSS1_CORE            = $20
FRAME_BOSS1_FOLDED          = $25 ; arm link pulled in
FRAME_BOSS3_FOLDED          = $10 ; whip link pulled in
FRAME_BOSS3_BODY            = $11
FRAME_BOSS3_ROOT            = $12
FRAME_FINAL_BOSS_OPEN       = $0F ; out of its hatch
FRAME_SERPENT_BODY          = $10
FRAME_CHAIN_LINK            = $10 ; follower of a snake, ring or arm; the hub of others
FRAME_MECH_ARM_BASE         = $20
FRAME_MECH_ARM_ELBOW        = $21

; Boss phases (enemy_anim)
BOSS1_CRUISE                = 1
BOSS1_BEAMS                 = 4
BOSS3_RETRACT               = 1
BOSS3_STAB                  = 2
BOSS3_RETRACT_TO_STAB       = 3

; Slots per object pool
SHIP_SLOTS                  = 4
SHOT_SLOTS                  = 16
ENEMY_SLOTS                 = 32
BULLET_SLOTS                = 32

; Colours
COLOR_BLACK                 = $0F
COLOR_WHITE                 = $30
COLOR_RED                   = $15

; Fades start four brightness steps away
FADE_START                  = $40

; Status bar tiles
TILE_GAUGE_SPEED            = $08
TILE_GAUGE_CHARGE           = $0E
TILE_SHIP                   = $0F
TILE_COLON                  = $18
TILE_TIMES                  = $1B

; Raster effects: entries in the per-line tables, and PPUCTRL below the status bar
LINE_COUNT                  = 32
PPUCTRL_PLAYFIELD           = $A8 ; NMI on, 8x16 sprites, left name table

; Text: end mark, and the 8x16 font (two tiles per character)
TEXT_END                    = $FF
TALL_DIGIT_0                = $C0
TALL_COLON                  = $BA

; warm_boot holds this once the game has run
WARM_BOOT_MARK              = $39

; Sprite y that is below the screen
SPRITE_HIDDEN               = $EF

; Scanline IRQ latch for the end of the play field
IRQ_PLAYFIELD_LINE          = $CF

; Pitch byte of a rest
NOTE_REST                   = $54
