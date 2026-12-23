; Bank entry points; handlers and sprite frames of the ships and shots
; bank 10, $8000-$80B3

; entry: Ships_Update
Ships_UpdateEntry:                      ; $8000
        JMP Ships_Update

; entry: Shots_Update
Shots_UpdateEntry:                      ; $8003
        JMP Shots_Update

; entry: Enemies_Update
Enemies_UpdateEntry:                    ; $8006
        JMP Enemies_Update

; entry: Bullets_Update
Bullets_UpdateEntry:                    ; $8009
        JMP Bullets_Update

; sprite frame lists per ship_type, low bytes then high bytes.
Ship_FramesTable:                       ; $800C
        .lobytes ShipPlayer_Frames, ExplosionSmall_Frames, ShipOption_Frames, ShipChargeGlow_Frames
        .lobytes ShipPlayer_Frames

Ship_FramesTableHi:                     ; $8011
        .hibytes ShipPlayer_Frames, ExplosionSmall_Frames, ShipOption_Frames, ShipChargeGlow_Frames
        .hibytes ShipPlayer_Frames

; handlers per ship_type, low bytes then high bytes.
Ship_UpdateTable:                       ; $8016
        .lobytes Ship_UpdatePlayer, Ship_UpdateExploding, Ship_UpdateOption, Ship_UpdateCharge
        .lobytes Ship_UpdateAutopilot

Ship_UpdateTableHi:                     ; $801B
        .hibytes Ship_UpdatePlayer, Ship_UpdateExploding, Ship_UpdateOption, Ship_UpdateCharge
        .hibytes Ship_UpdateAutopilot

; Sprite frames: ship type $00, $04.
ShipPlayer_Frames:                      ; $8020
        .addr Sprite_ShipPlayer_0, Sprite_DelayedHomingShip_12, Sprite_DelayedHomingShip_12
        .addr Sprite_DelayedHomingShip_12
        .addr Sprite_DelayedHomingShip_12, Sprite_ShipPlayer_5, Sprite_Rebounder_6, Sprite_Rebounder_6
        .addr Sprite_Rebounder_6, Sprite_Rebounder_6, Sprite_ItemCarrier_17

; Sprite frames: ship type $02.
ShipOption_Frames:                      ; $8036
        .addr Sprite_ShipOption_0, Sprite_ShipOption_1, Sprite_ItemCarrier_6, Sprite_ItemCarrier_5
        .addr Sprite_Rebounder_4, Sprite_Rebounder_3, Sprite_Rebounder_2, Sprite_TakeoffGunner_2
        .addr Sprite_Lancer_0, Sprite_ShipOption_9, Sprite_Rebounder_10, Sprite_Rebounder_9
        .addr Sprite_Rebounder_8, Sprite_ItemCarrier_11, Sprite_ItemCarrier_10, Sprite_ShipOption_15

; Sprite frames: ship type $03.
ShipChargeGlow_Frames:                  ; $8056
        .addr Sprite_None, Sprite_MechArm_0, Sprite_MechArm_0, Sprite_LaserWhips_8
        .addr Sprite_LaserWhips_8, Sprite_HeavyBouncingOrb_1, Sprite_HeavyBouncingOrb_0
        .addr Sprite_HeavyOrbBomb_0
        .addr Sprite_GravityWell_3

; frame lists per shot_type, low then high.
Shot_FramesTable:                       ; $8068
        .lobytes ShotSpark_Frames, ShotVulcan_Frames, ShotLaser_Frames, ExplosionSmall_Frames
        .lobytes ShotBeam_Frames, ShotFiveWay_Frames, ShotOption_Frames, CoreShard_Frames

Shot_FramesTableHi:                     ; $8070
        .hibytes ShotSpark_Frames, ShotVulcan_Frames, ShotLaser_Frames, ExplosionSmall_Frames
        .hibytes ShotBeam_Frames, ShotFiveWay_Frames, ShotOption_Frames, CoreShard_Frames

; handlers per shot_type, low then high.
Shot_UpdateTable:                       ; $8078
        .lobytes ShotSpark_Update, Shot_QueueProbe, ShotLaser_Update, ShotHoming_Update
        .lobytes Shot_QueueProbe, Shot_QueueProbe, Shot_QueueProbe, ShotDebris_Update

Shot_UpdateTableHi:                     ; $8080
        .hibytes ShotSpark_Update, Shot_QueueProbe, ShotLaser_Update, ShotHoming_Update
        .hibytes Shot_QueueProbe, Shot_QueueProbe, Shot_QueueProbe, ShotDebris_Update

; Sprite frames: shot type $00.
ShotSpark_Frames:                       ; $8088
        .addr Sprite_BombSprayer_3, Sprite_ShotSpark_1, Sprite_BulletLaserBeamWide4_3
        .addr Sprite_ShotSpark_1

; Sprite frames: shot type $01.
ShotVulcan_Frames:                      ; $8090
        .addr Sprite_BulletTextGameOver_7, Sprite_ShotVulcan_1, Sprite_Lancer_4, Sprite_Rebounder_7
        .addr Sprite_Rebounder_5

; Sprite frames: shot type $02.
ShotLaser_Frames:                       ; $809A
        .addr Sprite_BulletWhipArms_0, Sprite_BulletWhipArms_0, Sprite_LaserWhips_5
        .addr Sprite_LaserWhips_11
        .addr Sprite_BulletWhipArms_0

; Sprite frames: shot type $04.
ShotBeam_Frames:                        ; $80A4
        .addr Sprite_ShotBeam_0

; Sprite frames: shot type $05.
ShotFiveWay_Frames:                     ; $80A6
        .addr Sprite_BulletTextComplete_1, Sprite_ShotFiveWay_1, Sprite_Rebounder_6
        .addr Sprite_DelayedHomingShip_12
        .addr Sprite_ShotFiveWay_4, Sprite_ShotFiveWay_5

; Sprite frames: shot type $06.
ShotOption_Frames:                      ; $80B2
        .addr Sprite_ShotOption_0
