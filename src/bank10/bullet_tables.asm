; Handlers and sprite frames of the enemy bullets
; bank 10, $86F0-$87EE

; sprite frame list per bullet_type, low bytes.
Bullet_FramesTableLo:                   ; $86F0
        .lobytes BulletBall_Frames, BulletSpreadDart_Frames, BulletDart_Frames, BulletWhipArms_Frames
        .lobytes BulletBeam_Frames, BulletLaserBeamWide4_Frames, BulletPairBeam_Frames
        .lobytes Boss3LaserWhip_Frames
        .lobytes ExplosionSmall_Frames, BulletDart_Frames, BulletPairBeam_Frames, ExplosionSmall_Frames
        .lobytes BulletLaserBeamWide_Frames, BulletPulseBeamBlue_Frames, BulletPulseBeamRed_Frames
        .lobytes BulletTwistBeam_Frames
        .lobytes BulletTextGameOver_Frames, BulletTextNaxatsoft_Frames, BulletTextComplete_Frames, BulletTextTimeOver_Frames
        .lobytes BulletTextTimeUp_Frames, BulletEndingStar_Frames

; high bytes.
Bullet_FramesTableHi:                   ; $8706
        .hibytes BulletBall_Frames, BulletSpreadDart_Frames, BulletDart_Frames, BulletWhipArms_Frames
        .hibytes BulletBeam_Frames, BulletLaserBeamWide4_Frames, BulletPairBeam_Frames
        .hibytes Boss3LaserWhip_Frames
        .hibytes ExplosionSmall_Frames, BulletDart_Frames, BulletPairBeam_Frames, ExplosionSmall_Frames
        .hibytes BulletLaserBeamWide_Frames, BulletPulseBeamBlue_Frames, BulletPulseBeamRed_Frames
        .hibytes BulletTwistBeam_Frames
        .hibytes BulletTextGameOver_Frames, BulletTextNaxatsoft_Frames, BulletTextComplete_Frames, BulletTextTimeOver_Frames
        .hibytes BulletTextTimeUp_Frames, BulletEndingStar_Frames

; Sprite frames: bullet type $00.
BulletBall_Frames:                      ; $871C
        .addr Sprite_Caltrop_0, Sprite_BulletBall_1, Sprite_BulletBall_2, Sprite_BulletBall_3

; Sprite frames: bullet type $01.
BulletSpreadDart_Frames:                ; $8724
        .addr Sprite_Splitter_11, Sprite_Hatch_0, Sprite_BulletSpreadDart_2, Sprite_BulletSpreadDart_3

; Sprite frames: bullet type $02, $09.
BulletDart_Frames:                      ; $872C
        .addr Sprite_Hatch_0

; Sprite frames: bullet type $04.
BulletBeam_Frames:                      ; $872E
        .addr Sprite_BulletBeam_0

; Sprite frames: bullet type $05.
BulletLaserBeamWide4_Frames:            ; $8730
        .addr Sprite_Lancer_0, Sprite_BulletLaserBeamWide4_1, Sprite_BombSprayer_3
        .addr Sprite_BulletLaserBeamWide4_3
        .addr Sprite_BulletLaserBeamWide4_4, Sprite_BulletLaserBeamWide4_5
        .addr Sprite_BulletLaserBeamWide4_6, Sprite_BulletLaserBeamWide4_7
        .addr Sprite_BulletLaserBeamWide4_8, Sprite_BulletLaserBeamWide4_9
        .addr Sprite_BulletLaserBeamWide4_10, Sprite_BulletLaserBeamWide4_11

; Sprite frames: bullet type $06, $0A.
BulletPairBeam_Frames:                  ; $8748
        .addr Sprite_BulletPairBeam_0

; Sprite frames: bullet type $0C.
BulletLaserBeamWide_Frames:             ; $874A
        .addr Sprite_BulletLaserBeamWide_0

; Sprite frames: bullet type $0D.
BulletPulseBeamBlue_Frames:             ; $874C
        .addr Sprite_BulletPulseBeamBlue_0

; Sprite frames: bullet type $0E.
BulletPulseBeamRed_Frames:              ; $874E
        .addr Sprite_BulletPulseBeamRed_0

; Sprite frames: bullet type $0F.
BulletTwistBeam_Frames:                 ; $8750
        .addr Sprite_BulletTwistBeam_0

; Sprite frames: bullet type $10.
BulletTextGameOver_Frames:              ; $8752
        .addr Sprite_Lancer_0, Sprite_BulletTextGameOver_1, Sprite_Splitter_8, Sprite_BulletTextGameOver_3
        .addr Sprite_None, Sprite_None, Sprite_MechArm_0, Sprite_BulletTextGameOver_7
        .addr Sprite_BulletTextGameOver_3, Sprite_TakeoffGunner_2

; Sprite frames: bullet type $11.
BulletTextNaxatsoft_Frames:             ; $8766
        .addr Sprite_None, Sprite_BulletTextNaxatsoft_1, Sprite_BulletTextGameOver_3, Sprite_Splitter_10
        .addr Sprite_Splitter_11, Sprite_Rocket_0, Sprite_BulletTextNaxatsoft_6, Sprite_Caltrop_0
        .addr Sprite_Hatch_0, Sprite_None

; Sprite frames: bullet type $12.
BulletTextComplete_Frames:              ; $877A
        .addr Sprite_None, Sprite_BulletTextComplete_1, Sprite_MechArm_0, Sprite_Splitter_8
        .addr Sprite_Caltrop_0, Sprite_Lancer_4, Sprite_BulletTextGameOver_3, Sprite_TakeoffGunner_0
        .addr Sprite_BulletTextGameOver_3, Sprite_None

; Sprite frames: bullet type $13.
BulletTextTimeOver_Frames:              ; $878E
        .addr Sprite_TakeoffGunner_0, Sprite_Lancer_2, Sprite_Splitter_8, Sprite_BulletTextGameOver_3
        .addr Sprite_None, Sprite_None, Sprite_MechArm_0, Sprite_BulletTextGameOver_7
        .addr Sprite_BulletTextGameOver_3, Sprite_TakeoffGunner_2

; Sprite frames: bullet type $14.
BulletTextTimeUp_Frames:                ; $87A2
        .addr Sprite_None, Sprite_TakeoffGunner_0, Sprite_Lancer_2, Sprite_Splitter_8
        .addr Sprite_BulletTextGameOver_3, Sprite_None, Sprite_None, Sprite_BulletWhipArms_0
        .addr Sprite_Caltrop_0, Sprite_None

; Sprite frames: bullet type $15.
BulletEndingStar_Frames:                ; $87B6
        .addr Sprite_MechArm_0, Sprite_BombSprayer_0, Sprite_BulletEndingStar_2
        .addr Sprite_BulletEndingStar_3

; handler per bullet_type, low bytes.
Bullet_UpdateTableLo:                   ; $87BE
        .lobytes BulletBall_Update, Object_NoUpdate, Object_NoUpdate, BulletWhipArms_Update
        .lobytes Object_NoUpdate, BulletLaserBeamWide4_Update, Object_NoUpdate, BulletBeamBurst_Update
        .lobytes BulletDebris_Update, Object_NoUpdate, Object_NoUpdate, BulletBall_Update
        .lobytes Object_NoUpdate, Object_NoUpdate, Object_NoUpdate, Object_NoUpdate
        .lobytes BulletTextGameOver_Update, BulletTextGameOver_Update, BulletTextGameOver_Update, BulletTextGameOver_Update
        .lobytes BulletTextGameOver_Update, Object_NoUpdate

; high bytes.
Bullet_UpdateTableHi:                   ; $87D4
        .hibytes BulletBall_Update, Object_NoUpdate, Object_NoUpdate, BulletWhipArms_Update
        .hibytes Object_NoUpdate, BulletLaserBeamWide4_Update, Object_NoUpdate, BulletBeamBurst_Update
        .hibytes BulletDebris_Update, Object_NoUpdate, Object_NoUpdate, BulletBall_Update
        .hibytes Object_NoUpdate, Object_NoUpdate, Object_NoUpdate, Object_NoUpdate
        .hibytes BulletTextGameOver_Update, BulletTextGameOver_Update, BulletTextGameOver_Update, BulletTextGameOver_Update
        .hibytes BulletTextGameOver_Update, Object_NoUpdate

Sprite_None:                            ; $87EA
        .byte $80

Sprite_MechArm_0:                       ; $87EB
        .byte $00, $01

Sprite_BombSprayer_0:                   ; $87ED
        .byte $00, $03
