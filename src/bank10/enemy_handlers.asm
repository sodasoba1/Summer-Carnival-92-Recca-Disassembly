; Update handler per enemy type
; bank 10, $85F0-$86EF

; handler per enemy_type.
Enemy_UpdateTable:                      ; $85F0
        .addr Turret_Update, SweepSpinner_Update, Rebounder_Update, ItemCarrier_Update ; $00
        .addr SpiralShooter_Update, SlalomDropper_Update, DropGunner_Update, BombSprayer_Update ; $04
        .addr HeavyRocketer_Update, DiveSideSweeper_Update, DiveSideSweeper_Update, SideTurnerL_Update ; $08
        .addr SideTurnerL_Update, Splitter_Update, DelayedHomingShip_Update, DelayedHomingShip_Update ; $0C
        .addr ParkedFighter_Update, Phantom_Update, ScreenSweeper_Update, ScreenSweeperMirror_Update ; $10
        .addr TakeoffGunner_Update, MechSnakeHead_Update, OrbitRing_Update, Serpent_Update ; $14
        .addr BeamStraferShip_Update, LaserCannonShip_Update, BeamDropGunnerShip_Update, LaserOrbJuggler_Update ; $18
        .addr ClawArm_Update, MechArm_Update, Lancer_Update, Slalom_Update ; $1C
        .addr Harrier_Update, RevengeSpinner_Update, AimedShooter_Update, PulseBeamSweeper_Update ; $20
        .addr Turret2_Update, DropRocket_Update, Battleship_Update, FinalBoss_Update ; $24
        .addr PodEscort_Update, Hatch_Update, Boss4Form1ClusterBomber_Update, LaserTurret_Update ; $28
        .addr SpinGunner_Update, DiveBomber_Update, DiveBomber_Update, CaltropCarrier_Update ; $2C
        .addr Enemy30_Update, MissileBombSeeker_Update, Dasher_Update, HomingOrbs_Update ; $30
        .addr BoxBouncer_Update, MissileStrafer_Update, TripleGunship_Update, SquadLeader_Update ; $34
        .addr BounceDiver_Update, SerpentB_Update, LaserWhips_Update, Rebounder_Update ; $38
        .addr SlalomDropper_Update, SideArcer_Update, ArmouredNode_Update, Object_NoUpdate ; $3C
        .addr Object_NoUpdate, HomingMissile_Update, Object_NoUpdate, SpreadHomingShips_Update ; $40
        .addr Object_NoUpdate, Object_NoUpdate, HeavyBouncingOrb_Update, ThrownFlash_Update ; $44
        .addr Object_NoUpdate, Object_NoUpdate, Caltrop_Update, DelayedRocket_Update ; $48
        .addr GravityWell_Update, RepulsorWell_Update, Object_NoUpdate, Object_NoUpdate ; $4C
        .addr Object_NoUpdate, Object_NoUpdate, Object_NoUpdate, Object_NoUpdate ; $50
        .addr Object_NoUpdate, Object_NoUpdate, Object_NoUpdate, Object_NoUpdate ; $54
        .addr Object_NoUpdate, Object_NoUpdate, Object_NoUpdate, Object_NoUpdate ; $58
        .addr Object_NoUpdate, Object_NoUpdate, Object_NoUpdate, Object_NoUpdate ; $5C
        .addr Boss2Gunship_Update, MiniBoss5Hatch_Update, Boss1Arms_Update, Boss3LaserWhip_Update ; $60
        .addr MiniBoss6Cannon_Update, MiniBoss7Warper_Update, Boss4Form2Turrets_Update, MiniBoss8Beams_Update ; $64
        .addr MiniBoss10Tentacles_Update, MiniBoss9Rammer_Update, TbcBoss_Update, Object_NoUpdate ; $68
        .addr StaffRoll_Update, EndingBeam_Update, Object_NoUpdate, Object_NoUpdate ; $6C
        .addr ExplosionSmall_Update, ExplosionBig_Update, ExplosionBoss_Update, ExplosionChain_Update ; $70
        .addr ExplosionDebris_Update, FallingWreck_Update, TeleportFlash_Update, ExplosionLate_Update ; $74
        .addr ItemPoints_Update, ItemOption_Update, ItemOption_Update, StageBanner_Update ; $78
        .addr StageBanner_Update, ItemOneUp_Update, StageBanner_Update, Object_NoUpdate ; $7C
