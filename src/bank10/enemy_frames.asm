; Sprite frame lists of the enemies
; bank 10, $80B4-$85EF

; sprite frame list per enemy_type.
Enemy_FramesTable:                      ; $80B4
        .addr Turret_Frames, SweepSpinner_Frames, Rebounder_Frames, ItemCarrier_Frames ; $00
        .addr Rebounder_Frames, SlalomDropper_Frames, DropGunner_Frames, BombSprayer_Frames ; $04
        .addr HeavyRocketer_Frames, DiveSideSweeper_Frames, DiveSideSweeper_Frames, ItemCarrier_Frames ; $08
        .addr ItemCarrier_Frames, Splitter_Frames, DelayedHomingShip_Frames, DelayedHomingShip_Frames ; $0C
        .addr DiveSideSweeper_Frames, Phantom_Frames, Rebounder_Frames, Rebounder_Frames ; $10
        .addr TakeoffGunner_Frames, DelayedHomingShip_Frames, DelayedHomingShip_Frames, DelayedHomingShip_Frames ; $14
        .addr BeamStraferShip_Frames, LaserCannonShip_Frames, BeamDropGunnerShip_Frames, DelayedHomingShip_Frames ; $18
        .addr ClawArm_Frames, MechArm_Frames, Lancer_Frames, Rebounder_Frames ; $1C
        .addr DiveSideSweeper_Frames, RevengeSpinner_Frames, AimedShooter_Frames, PulseBeamSweeper_Frames ; $20
        .addr ItemCarrier_Frames, DropRocket_Frames, Battleship_Frames, FinalBoss_Frames ; $24
        .addr PodEscort_Frames, Hatch_Frames, Boss4Form1ClusterBomber_Frames, LaserTurret_Frames ; $28
        .addr DiveSideSweeper_Frames, DiveBomber_Frames, DiveBomber_Frames, CaltropCarrier_Frames ; $2C
        .addr Enemy30_Frames, MissileBombSeeker_Frames, Dasher_Frames, Dasher_Frames ; $30
        .addr SlalomDropper_Frames, MissileStrafer_Frames, CaltropCarrier_Frames, SquadLeader_Frames ; $34
        .addr Dasher_Frames, DelayedHomingShip_Frames, LaserWhips_Frames, SlalomDropper_Frames ; $38
        .addr SlalomDropper_Frames, Phantom_Frames, ArmouredNode_Frames ; $3C
        .byte $00, $00
        .addr DiveSideSweeper_Frames, DiveSideSweeper_Frames, Rocket_Frames, DiveSideSweeper_Frames ; $40
        .addr CoreShard_Frames, HeavyOrbBomb_Frames, HeavyBouncingOrb_Frames, HeavyBouncingOrb_Frames ; $44
        .addr SprayBomb_Frames, ItemCarrier_Frames, Caltrop_Frames, SprayBomb_Frames ; $48
        .addr GravityWell_Frames, RepulsorWell_Frames ; $4C
        .res 36, $00
        .addr Boss2Gunship_Frames, Boss2Gunship_Frames, Boss1Arms_Frames, Boss3LaserWhip_Frames ; $60
        .addr Boss2Gunship_Frames, Boss2Gunship_Frames, Turret_Frames, Boss2Gunship_Frames ; $64
        .addr DiveSideSweeper_Frames, Boss2Gunship_Frames, Boss2Gunship_Frames ; $68
        .byte $00, $00
        .addr Boss2Gunship_Frames, EndingBeam_Frames ; $6C
        .byte $00, $00, $00, $00
        .addr ExplosionSmall_Frames, CoreShard_Frames, ExplosionBoss_Frames, ExplosionBoss_Frames ; $70
        .addr ExplosionBoss_Frames, ExplosionBoss_Frames, ExplosionBoss_Frames, CoreShard_Frames ; $74
        .addr SlalomDropper_Frames, ItemOption_Frames, ItemWeapon_Frames, StageBanner_Frames ; $78
        .addr CompleteBanner_Frames, ItemOneUp_Frames, StartBanner_Frames, DemoGameOver_Frames ; $7C

; Sprite frames: enemy type $01.
SweepSpinner_Frames:                    ; $81B4
        .addr Sprite_SweepSpinner_0, Sprite_SweepSpinner_1, Sprite_SweepSpinner_2, Sprite_SweepSpinner_3
        .addr Sprite_SweepSpinner_4, Sprite_SweepSpinner_5, Sprite_SweepSpinner_6, Sprite_SweepSpinner_7
        .addr Sprite_SweepSpinner_8, Sprite_SweepSpinner_9, Sprite_SweepSpinner_10
        .addr Sprite_SweepSpinner_11
        .addr Sprite_SweepSpinner_12, Sprite_SweepSpinner_13

; Sprite frames: enemy type $29.
Hatch_Frames:                           ; $81D0
        .addr Sprite_Hatch_0

; Sprite frames: enemy type $22.
AimedShooter_Frames:                    ; $81D2
        .addr Sprite_Rebounder_0, Sprite_Rebounder_1, Sprite_Rebounder_2, Sprite_Rebounder_3
        .addr Sprite_Rebounder_4, Sprite_Rebounder_5, Sprite_Rebounder_6, Sprite_ItemCarrier_17
        .addr Sprite_DelayedHomingShip_12, Sprite_Rebounder_7, Sprite_Rebounder_8, Sprite_Rebounder_9
        .addr Sprite_Rebounder_10, Sprite_Rebounder_11

; Sprite frames: enemy type $05, $34, $3B, $3C, $78.
SlalomDropper_Frames:                   ; $81EE
        .addr Sprite_SweepSpinner_0, Sprite_SweepSpinner_1, Sprite_SweepSpinner_2, Sprite_SweepSpinner_3
        .addr Sprite_SweepSpinner_4, Sprite_SweepSpinner_5, Sprite_SweepSpinner_6, Sprite_SweepSpinner_9
        .addr Sprite_SweepSpinner_10, Sprite_SweepSpinner_11, Sprite_SweepSpinner_12
        .addr Sprite_SweepSpinner_13

; Sprite frames: enemy type $02, $04, $12, $13, $1F.
Rebounder_Frames:                       ; $8206
        .addr Sprite_Rebounder_0, Sprite_Rebounder_1, Sprite_Rebounder_2, Sprite_Rebounder_3
        .addr Sprite_Rebounder_4, Sprite_Rebounder_5, Sprite_Rebounder_6, Sprite_Rebounder_7
        .addr Sprite_Rebounder_8, Sprite_Rebounder_9, Sprite_Rebounder_10, Sprite_Rebounder_11

; Sprite frames: enemy type $2D, $2E.
DiveBomber_Frames:                      ; $821E
        .addr Sprite_SweepSpinner_5, Sprite_SweepSpinner_6, Sprite_SweepSpinner_7, Sprite_Rebounder_5
        .addr Sprite_Rebounder_6, Sprite_ItemCarrier_17

; Sprite frames: enemy type $21.
RevengeSpinner_Frames:                  ; $822A
        .addr Sprite_SweepSpinner_0, Sprite_SweepSpinner_1, Sprite_SweepSpinner_2, Sprite_SweepSpinner_3
        .addr Sprite_SweepSpinner_4, Sprite_SweepSpinner_11, Sprite_SweepSpinner_12
        .addr Sprite_SweepSpinner_13

; Sprite frames: enemy type $06.
DropGunner_Frames:                      ; $823A
        .addr Sprite_DropGunner_0, Sprite_DropGunner_1, Sprite_DropGunner_2, Sprite_DropGunner_3
        .addr Sprite_DropGunner_4, Sprite_DropGunner_5, Sprite_DropGunner_6

; Sprite frames: enemy type $08.
HeavyRocketer_Frames:                   ; $8248
        .addr Sprite_HeavyRocketer_0, Sprite_HeavyRocketer_1, Sprite_HeavyRocketer_2
        .addr Sprite_HeavyRocketer_3
        .addr Sprite_HeavyRocketer_4

; Sprite frames: enemy type $35.
MissileStrafer_Frames:                  ; $8252
        .addr Sprite_MissileStrafer_0, Sprite_MissileStrafer_1, Sprite_BombSprayer_7, Sprite_BombSprayer_8
        .addr Sprite_BombSprayer_9, Sprite_Boss4Form1ClusterBomber_3, Sprite_BombSprayer_11

; Sprite frames: enemy type $0D.
Splitter_Frames:                        ; $8260
        .addr Sprite_Rebounder_0, Sprite_Rebounder_1, Sprite_Rebounder_2, Sprite_Rebounder_3
        .addr Sprite_Rebounder_4, Sprite_Rebounder_9, Sprite_Rebounder_10, Sprite_Rebounder_11
        .addr Sprite_Splitter_8, Sprite_Splitter_9, Sprite_Splitter_10, Sprite_Splitter_11

; Sprite frames: enemy type $11, $3D.
Phantom_Frames:                         ; $8278
        .addr Sprite_Rebounder_4, Sprite_Rebounder_5, Sprite_Rebounder_6, Sprite_ItemCarrier_17

; Sprite frames: enemy type $3E.
ArmouredNode_Frames:                    ; $8280
        .addr Sprite_ItemCarrier_17

; Sprite frames: enemy type $14.
TakeoffGunner_Frames:                   ; $8282
        .addr Sprite_TakeoffGunner_0, Sprite_TakeoffGunner_1, Sprite_TakeoffGunner_2
        .addr Sprite_ItemCarrier_17
        .addr Sprite_SweepSpinner_7, Sprite_SweepSpinner_6, Sprite_TakeoffGunner_6
        .addr Sprite_TakeoffGunner_7
        .addr Sprite_TakeoffGunner_8

; Sprite frames: enemy type $07.
BombSprayer_Frames:                     ; $8294
        .addr Sprite_BombSprayer_0, Sprite_BombSprayer_1, Sprite_BombSprayer_2, Sprite_BombSprayer_3
        .addr Sprite_BombSprayer_4, Sprite_BombSprayer_5, Sprite_BombSprayer_6, Sprite_BombSprayer_7
        .addr Sprite_BombSprayer_8, Sprite_BombSprayer_9, Sprite_BombSprayer_10, Sprite_BombSprayer_11
        .addr Sprite_BombSprayer_12

; Sprite frames: enemy type $18.
BeamStraferShip_Frames:                 ; $82AE
        .addr Sprite_HeavyRocketer_0, Sprite_TakeoffGunner_7, Sprite_BeamStraferShip_2
        .addr Sprite_BeamStraferShip_3
        .addr Sprite_BeamStraferShip_4, Sprite_BeamStraferShip_5

; Sprite frames: enemy type $19.
LaserCannonShip_Frames:                 ; $82BA
        .addr Sprite_HeavyRocketer_0, Sprite_LaserCannonShip_1, Sprite_LaserCannonShip_2
        .addr Sprite_LaserCannonShip_3
        .addr Sprite_LaserCannonShip_4

; Sprite frames: enemy type $1A.
BeamDropGunnerShip_Frames:              ; $82C4
        .addr Sprite_BeamDropGunnerShip_0, Sprite_BeamDropGunnerShip_1, Sprite_BeamDropGunnerShip_2
        .addr Sprite_BeamDropGunnerShip_3
        .addr Sprite_BeamDropGunnerShip_4, Sprite_BeamDropGunnerShip_5, Sprite_BeamDropGunnerShip_6

; Sprite frames: enemy type $1C.
ClawArm_Frames:                         ; $82D2
        .addr Sprite_SweepSpinner_0, Sprite_SweepSpinner_1, Sprite_SweepSpinner_2, Sprite_SweepSpinner_3
        .addr Sprite_SweepSpinner_4, Sprite_DiveSideSweeper_5, Sprite_DiveSideSweeper_6
        .addr Sprite_DiveSideSweeper_7
        .addr Sprite_DiveSideSweeper_8, Sprite_DiveSideSweeper_9, Sprite_DiveSideSweeper_10
        .addr Sprite_DiveSideSweeper_11
        .addr Sprite_SweepSpinner_10, Sprite_SweepSpinner_11, Sprite_SweepSpinner_12
        .addr Sprite_SweepSpinner_13
        .addr Sprite_ClawArm_16, Sprite_None

; Sprite frames: enemy type $03, $0B, $0C, $24, $49.
ItemCarrier_Frames:                     ; $82F6
        .addr Sprite_Rebounder_0, Sprite_Rebounder_1, Sprite_Rebounder_2, Sprite_Rebounder_3
        .addr Sprite_Rebounder_4, Sprite_ItemCarrier_5, Sprite_ItemCarrier_6, Sprite_ItemCarrier_7
        .addr Sprite_ItemCarrier_8, Sprite_ItemCarrier_9, Sprite_ItemCarrier_10, Sprite_ItemCarrier_11
        .addr Sprite_Rebounder_8, Sprite_Rebounder_9, Sprite_Rebounder_10, Sprite_Rebounder_11
        .addr Sprite_SweepSpinner_7, Sprite_ItemCarrier_17

; Sprite frames: enemy type $4A.
Caltrop_Frames:                         ; $831A
        .addr Sprite_Caltrop_0, Sprite_Hatch_0

; Sprite frames: enemy type $1D.
MechArm_Frames:                         ; $831E
        .addr Sprite_MechArm_0, Sprite_SweepSpinner_1, Sprite_SweepSpinner_2, Sprite_SweepSpinner_3
        .addr Sprite_SweepSpinner_4, Sprite_SweepSpinner_5, Sprite_SweepSpinner_6, Sprite_SweepSpinner_7
        .addr Sprite_Rebounder_5, Sprite_DelayedHomingShip_6, Sprite_DelayedHomingShip_7
        .addr Sprite_DelayedHomingShip_8
        .addr Sprite_MechArm_12, Sprite_DiveSideSweeper_5, Sprite_DiveSideSweeper_6
        .addr Sprite_DiveSideSweeper_7
        .addr Sprite_Rebounder_0, Sprite_Rebounder_1, Sprite_Rebounder_2, Sprite_Rebounder_3
        .addr Sprite_Rebounder_4, Sprite_ItemCarrier_5, Sprite_ItemCarrier_6, Sprite_ItemCarrier_7
        .addr Sprite_ItemCarrier_8, Sprite_ItemCarrier_9, Sprite_ItemCarrier_10, Sprite_ItemCarrier_11
        .addr Sprite_Rebounder_8, Sprite_Rebounder_9, Sprite_Rebounder_10, Sprite_Rebounder_11
        .addr Sprite_ItemCarrier_17, Sprite_Rebounder_6

; Sprite frames: enemy type $1E.
Lancer_Frames:                          ; $8362
        .addr Sprite_Lancer_0, Sprite_Lancer_1, Sprite_Lancer_2, Sprite_Lancer_3
        .addr Sprite_Lancer_4, Sprite_Splitter_8, Sprite_Lancer_6, Sprite_Lancer_7
        .addr Sprite_Lancer_8, Sprite_Lancer_9, Sprite_Lancer_10

; Sprite frames: enemy type $32, $33, $38.
Dasher_Frames:                          ; $8378
        .addr Sprite_SweepSpinner_4, Sprite_SweepSpinner_5, Sprite_SweepSpinner_6, Sprite_SweepSpinner_7

; Sprite frames: enemy type $23.
PulseBeamSweeper_Frames:                ; $8380
        .addr Sprite_TakeoffGunner_8, Sprite_PulseBeamSweeper_1, Sprite_PulseBeamSweeper_2
        .addr Sprite_PulseBeamSweeper_3
        .addr Sprite_PulseBeamSweeper_4, Sprite_PulseBeamSweeper_5, Sprite_PulseBeamSweeper_6

; Sprite frames: enemy type $25.
DropRocket_Frames:                      ; $838E
        .addr Sprite_DropRocket_0, Sprite_DropRocket_1

; Sprite frames: enemy type $26.
Battleship_Frames:                      ; $8392
        .addr Sprite_Battleship_0, Sprite_Battleship_1, Sprite_Battleship_2, Sprite_Battleship_3
        .addr Sprite_Battleship_4, Sprite_Battleship_5

; Sprite frames: enemy type $27.
FinalBoss_Frames:                       ; $839E
        .addr Sprite_None, Sprite_SweepSpinner_0, Sprite_Lancer_0, Sprite_TakeoffGunner_2
        .addr Sprite_BombSprayer_0, Sprite_Rebounder_1, Sprite_SweepSpinner_2, Sprite_Rebounder_2
        .addr Sprite_TakeoffGunner_6, Sprite_FinalBoss_9, Sprite_HeavyRocketer_0, Sprite_FinalBoss_11
        .addr Sprite_FinalBoss_12, Sprite_FinalBoss_13, Sprite_FinalBoss_14, Sprite_FinalBoss_15

; Sprite frames: enemy type $28.
PodEscort_Frames:                       ; $83BE
        .addr Sprite_TakeoffGunner_8, Sprite_TakeoffGunner_7, Sprite_TakeoffGunner_6, Sprite_PodEscort_3
        .addr Sprite_TakeoffGunner_2, Sprite_TakeoffGunner_2

; Sprite frames: enemy type $2F, $36.
CaltropCarrier_Frames:                  ; $83CA
        .addr Sprite_CaltropCarrier_0, Sprite_CaltropCarrier_1, Sprite_CaltropCarrier_2
        .addr Sprite_CaltropCarrier_3

; Sprite frames: enemy type $2A.
Boss4Form1ClusterBomber_Frames:         ; $83D2
        .addr Sprite_BombSprayer_5, Sprite_BombSprayer_6, Sprite_Boss4Form1ClusterBomber_2
        .addr Sprite_Boss4Form1ClusterBomber_3
        .addr Sprite_Boss4Form1ClusterBomber_4, Sprite_None

; Sprite frames: enemy type $0E, $0F, $15, $16, $17, $1B, $39.
DelayedHomingShip_Frames:               ; $83DE
        .addr Sprite_SweepSpinner_5, Sprite_SweepSpinner_6, Sprite_SweepSpinner_7, Sprite_Rebounder_5
        .addr Sprite_Rebounder_6, Sprite_DelayedHomingShip_5, Sprite_DelayedHomingShip_6
        .addr Sprite_DelayedHomingShip_7
        .addr Sprite_DelayedHomingShip_8, Sprite_DelayedHomingShip_9, Sprite_DelayedHomingShip_10
        .addr Sprite_DelayedHomingShip_11
        .addr Sprite_DelayedHomingShip_12, Sprite_Rebounder_7, Sprite_DelayedHomingShip_14
        .addr Sprite_SweepSpinner_8
        .addr Sprite_ItemCarrier_17

; Sprite frames: enemy type $30.
Enemy30_Frames:                         ; $8400
        .addr Sprite_None

; Sprite frames: enemy type $31.
MissileBombSeeker_Frames:               ; $8402
        .addr Sprite_MissileBombSeeker_0, Sprite_MissileBombSeeker_1, Sprite_MissileBombSeeker_2
        .addr Sprite_MissileBombSeeker_3
        .addr Sprite_MissileBombSeeker_4, Sprite_MissileBombSeeker_5, Sprite_MissileBombSeeker_6
        .addr Sprite_MissileBombSeeker_7

; Sprite frames: enemy type $37.
SquadLeader_Frames:                     ; $8412
        .addr Sprite_HeavyRocketer_0, Sprite_SquadLeader_1, Sprite_SquadLeader_2, Sprite_SquadLeader_3
        .addr Sprite_SquadLeader_4, Sprite_SquadLeader_5, Sprite_SquadLeader_6, Sprite_SquadLeader_7
        .addr Sprite_SquadLeader_8, Sprite_SquadLeader_9, Sprite_SquadLeader_10, Sprite_SquadLeader_11

; Sprite frames: enemy type $3A.
LaserWhips_Frames:                      ; $842A
        .addr Sprite_MechArm_0, Sprite_LaserWhips_1, Sprite_LaserWhips_2, Sprite_LaserWhips_3
        .addr Sprite_LaserWhips_4, Sprite_LaserWhips_5, Sprite_LaserWhips_6, Sprite_LaserWhips_7
        .addr Sprite_LaserWhips_8, Sprite_LaserWhips_9, Sprite_LaserWhips_10, Sprite_LaserWhips_11
        .addr Sprite_LaserWhips_12, Sprite_LaserWhips_13, Sprite_LaserWhips_14, Sprite_LaserWhips_15
        .addr Sprite_BombSprayer_9, Sprite_Boss4Form1ClusterBomber_3, Sprite_LaserWhips_18
        .addr Sprite_LaserWhips_19
        .addr Sprite_LaserWhips_20, Sprite_None, Sprite_None

; Sprite frames: enemy type $42.
Rocket_Frames:                          ; $8458
        .addr Sprite_Rocket_0

; Sprite frames: enemy type $45.
HeavyOrbBomb_Frames:                    ; $845A
        .addr Sprite_HeavyOrbBomb_0

; Sprite frames: enemy type $46, $47.
HeavyBouncingOrb_Frames:                ; $845C
        .addr Sprite_HeavyBouncingOrb_0, Sprite_HeavyBouncingOrb_1, Sprite_HeavyBouncingOrb_1
        .addr Sprite_LaserWhips_8
        .addr Sprite_LaserWhips_8, Sprite_MechArm_0, Sprite_MechArm_0, Sprite_None

; Sprite frames: enemy type $48, $4B.
SprayBomb_Frames:                       ; $846C
        .addr Sprite_Splitter_11, Sprite_Hatch_0

; Sprite frames: enemy type $4C.
GravityWell_Frames:                     ; $8470
        .addr Sprite_GravityWell_0, Sprite_GravityWell_1, Sprite_HeavyOrbBomb_0, Sprite_GravityWell_3

; Sprite frames: enemy type $4D.
RepulsorWell_Frames:                    ; $8478
        .addr Sprite_GravityWell_3, Sprite_HeavyOrbBomb_0, Sprite_GravityWell_1, Sprite_GravityWell_0

; Sprite frames: enemy type $60, $61, $64, $65, $67, $69, $6A, $6C.
Boss2Gunship_Frames:                    ; $8480
        .addr Sprite_None, Sprite_None, Sprite_None, Sprite_None

; Sprite frames: enemy type $6D.
EndingBeam_Frames:                      ; $8488
        .addr Sprite_BombSprayer_9

; Sprite frames: enemy type $62.
Boss1Arms_Frames:                       ; $848A
        .addr Sprite_MechArm_0, Sprite_SweepSpinner_1, Sprite_SweepSpinner_2, Sprite_SweepSpinner_3
        .addr Sprite_SweepSpinner_4, Sprite_SweepSpinner_5, Sprite_SweepSpinner_6, Sprite_SweepSpinner_7
        .addr Sprite_Rebounder_5, Sprite_DelayedHomingShip_6, Sprite_DelayedHomingShip_7
        .addr Sprite_DelayedHomingShip_8
        .addr Sprite_MechArm_12, Sprite_DiveSideSweeper_5, Sprite_DiveSideSweeper_6
        .addr Sprite_DiveSideSweeper_7
        .addr Sprite_Turret_0, Sprite_Turret_1, Sprite_Turret_2, Sprite_Turret_3
        .addr Sprite_Turret_4, Sprite_Turret_5, Sprite_Turret_6, Sprite_Turret_7
        .addr Sprite_Turret_8, Sprite_Turret_9, Sprite_Turret_10, Sprite_Turret_11
        .addr Sprite_Turret_12, Sprite_Turret_13, Sprite_Turret_14, Sprite_Turret_15
        .addr Sprite_None, Sprite_None, Sprite_None, Sprite_None
        .addr Sprite_None, Sprite_None

; Sprite frames: enemy type $00, $66.
Turret_Frames:                          ; $84D6
        .addr Sprite_Turret_0, Sprite_Turret_1, Sprite_Turret_2, Sprite_Turret_3
        .addr Sprite_Turret_4, Sprite_Turret_5, Sprite_Turret_6, Sprite_Turret_7
        .addr Sprite_Turret_8, Sprite_Turret_9, Sprite_Turret_10, Sprite_Turret_11
        .addr Sprite_Turret_12, Sprite_Turret_13, Sprite_Turret_14, Sprite_Turret_15
        .addr Sprite_None, Sprite_None

; Sprite frames: enemy type $2B.
LaserTurret_Frames:                     ; $84FA
        .addr Sprite_DiveSideSweeper_16, Sprite_DiveSideSweeper_17, Sprite_DiveSideSweeper_18
        .addr Sprite_DiveSideSweeper_19
        .addr Sprite_Turret_4, Sprite_DiveSideSweeper_21, Sprite_DiveSideSweeper_22
        .addr Sprite_DiveSideSweeper_23
        .addr Sprite_DiveSideSweeper_24, Sprite_DiveSideSweeper_25, Sprite_DiveSideSweeper_26
        .addr Sprite_DiveSideSweeper_27
        .addr Sprite_Turret_12, Sprite_DiveSideSweeper_29, Sprite_DiveSideSweeper_30
        .addr Sprite_DiveSideSweeper_31

; Sprite frames: enemy type $63.
Boss3LaserWhip_Frames:                  ; $851A
        .addr Sprite_MechArm_0, Sprite_LaserWhips_1, Sprite_LaserWhips_2, Sprite_LaserWhips_3
        .addr Sprite_LaserWhips_4, Sprite_LaserWhips_5, Sprite_LaserWhips_6, Sprite_LaserWhips_7
        .addr Sprite_LaserWhips_8, Sprite_LaserWhips_9, Sprite_LaserWhips_10, Sprite_LaserWhips_11
        .addr Sprite_LaserWhips_12, Sprite_LaserWhips_13, Sprite_LaserWhips_14, Sprite_LaserWhips_15
        .addr Sprite_None, Sprite_None, Sprite_None

; Sprite frames: bullet type $03.
BulletWhipArms_Frames:                  ; $8540
        .addr Sprite_BulletWhipArms_0, Sprite_LaserWhips_1, Sprite_LaserWhips_2, Sprite_LaserWhips_3
        .addr Sprite_LaserWhips_5, Sprite_LaserWhips_5, Sprite_LaserWhips_6, Sprite_LaserWhips_7
        .addr Sprite_BulletWhipArms_8, Sprite_LaserWhips_9, Sprite_LaserWhips_10, Sprite_LaserWhips_11
        .addr Sprite_LaserWhips_11, Sprite_LaserWhips_13, Sprite_LaserWhips_14, Sprite_LaserWhips_15

; Sprite frames: enemy type $09, $0A, $10, $20, $2C, $40, $41, $43, $68.
DiveSideSweeper_Frames:                 ; $8560
        .addr Sprite_SweepSpinner_0, Sprite_SweepSpinner_1, Sprite_SweepSpinner_2, Sprite_SweepSpinner_3
        .addr Sprite_SweepSpinner_4, Sprite_DiveSideSweeper_5, Sprite_DiveSideSweeper_6
        .addr Sprite_DiveSideSweeper_7
        .addr Sprite_DiveSideSweeper_8, Sprite_DiveSideSweeper_9, Sprite_DiveSideSweeper_10
        .addr Sprite_DiveSideSweeper_11
        .addr Sprite_SweepSpinner_10, Sprite_SweepSpinner_11, Sprite_SweepSpinner_12
        .addr Sprite_SweepSpinner_13
        .addr Sprite_DiveSideSweeper_16, Sprite_DiveSideSweeper_17, Sprite_DiveSideSweeper_18
        .addr Sprite_DiveSideSweeper_19
        .addr Sprite_Turret_4, Sprite_DiveSideSweeper_21, Sprite_DiveSideSweeper_22
        .addr Sprite_DiveSideSweeper_23
        .addr Sprite_DiveSideSweeper_24, Sprite_DiveSideSweeper_25, Sprite_DiveSideSweeper_26
        .addr Sprite_DiveSideSweeper_27
        .addr Sprite_Turret_12, Sprite_DiveSideSweeper_29, Sprite_DiveSideSweeper_30
        .addr Sprite_DiveSideSweeper_31
        .addr Sprite_None, Sprite_SweepSpinner_7, Sprite_SweepSpinner_7, Sprite_ItemCarrier_17

; Sprite frames: enemy type $70.
ExplosionSmall_Frames:                  ; $85A8
        .addr Sprite_MechArm_0, Sprite_LaserWhips_8, Sprite_HeavyBouncingOrb_1
        .addr Sprite_HeavyBouncingOrb_0

; Sprite frames: enemy type $44, $71, $77.
CoreShard_Frames:                       ; $85B0
        .addr Sprite_LaserWhips_8, Sprite_HeavyBouncingOrb_0, Sprite_HeavyOrbBomb_0
        .addr Sprite_GravityWell_3

; Sprite frames: enemy type $72, $73, $74, $75, $76.
ExplosionBoss_Frames:                   ; $85B8
        .addr Sprite_None

; Sprite frames: enemy type $7D.
ItemOneUp_Frames:                       ; $85BA
        .addr Sprite_Rebounder_1

; Sprite frames: enemy type $79.
ItemOption_Frames:                      ; $85BC
        .addr Sprite_ItemOption_F, Sprite_ItemOption_B, Sprite_ItemOption_C, Sprite_ItemOption_R
        .addr Sprite_ItemOption_S

; Sprite frames: enemy type $7A.
ItemWeapon_Frames:                      ; $85C6
        .addr Sprite_ItemWeapon_V, Sprite_ItemWeapon_L, Sprite_ItemWeapon_B, Sprite_ItemWeapon_F
        .addr Sprite_ItemWeapon_H

; Sprite frames: enemy type $7B.
StageBanner_Frames:                     ; $85D0
        .addr Sprite_TextStage1, Sprite_TextStage2, Sprite_TextStage3, Sprite_TextStage4
        .addr Sprite_TextStage5, Sprite_TextArea1, Sprite_TextArea2, Sprite_TextArea3
        .addr Sprite_TextArea4, Sprite_TextArea5, Sprite_TextArea6, Sprite_TextArea7

; Sprite frames: enemy type $7C.
CompleteBanner_Frames:                  ; $85E8
        .addr Sprite_TextComplete

; Sprite frames: enemy type $7E.
StartBanner_Frames:                     ; $85EA
        .addr Sprite_TextStart

; Sprite frames: enemy type $7F.
DemoGameOver_Frames:                    ; $85EC
        .addr Sprite_TextGame, Sprite_None
