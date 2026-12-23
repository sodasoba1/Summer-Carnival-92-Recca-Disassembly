; NES and MMC3 registers

PPUCTRL               = $2000
PPUMASK               = $2001
PPUSTATUS             = $2002
OAMADDR               = $2003
OAMDATA               = $2004
PPUSCROLL             = $2005
PPUADDR               = $2006
PPUDATA               = $2007
OAMDMA                = $4014

APU_4000              = $4000
APU_4001              = $4001
APU_4002              = $4002
APU_4003              = $4003
APU_4004              = $4004
APU_4005              = $4005
APU_4006              = $4006
APU_4007              = $4007
APU_4008              = $4008
APU_4009              = $4009
APU_400A              = $400A
APU_400B              = $400B
APU_400C              = $400C
APU_400D              = $400D
APU_400E              = $400E
APU_400F              = $400F
APU_4010              = $4010
APU_4011              = $4011
APU_4012              = $4012
APU_4013              = $4013
APU_4014              = $4014
APU_4015              = $4015
APU_4016              = $4016
APU_4017              = $4017
MMC3_BANK_SELECT      = $8000
MMC3_BANK_DATA        = $8001
MMC3_MIRRORING        = $A000
MMC3_PRG_RAM_PROTECT  = $A001
MMC3_IRQ_LATCH        = $C000
MMC3_IRQ_RELOAD       = $C001
MMC3_IRQ_DISABLE      = $E000
MMC3_IRQ_ENABLE       = $E001

; Controller bits
PAD_A                 = $80
PAD_B                 = $40
PAD_SELECT            = $20
PAD_START             = $10
PAD_UP                = $08
PAD_DOWN              = $04
PAD_LEFT              = $02
PAD_RIGHT             = $01

; Name tables, 32 tiles per row
NAMETABLE0            = $2000 ; left
NAMETABLE1            = $2400 ; right
ROW_TILES             = 32
