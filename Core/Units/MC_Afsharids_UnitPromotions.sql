------------------------------------------------------------------------------------------------------------------------
-- UnitPromotions
------------------------------------------------------------------------------------------------------------------------	
INSERT INTO UnitPromotions
(Type, AttackMod, DefenseMod, LostWithUpgrade, FlankAttackModifier, MovesChange, Description, Help, Sound,
 CannotBeChosen, PortraitIndex, IconAtlas, PediaType, PediaEntry)
VALUES ('PROMOTION_MC_JAZAYERCHI_MIXED_ARMS', 0, 0, 1, 0, 0,
        'TXT_KEY_PROMOTION_MC_JAZAYERCHI_MIXED_ARMS', 'TXT_KEY_PROMOTION_MC_JAZAYERCHI_MIXED_ARMS_HELP', 'AS2D_IF_LEVELUP', 1,
        59, 'ABILITY_ATLAS', 'PEDIA_ATTRIBUTES', 'TXT_KEY_PROMOTION_MC_JAZAYERCHI_MIXED_ARMS'),
       ('PROMOTION_MC_JAZAYERCHI_BONUS', 20, 20, 1, 0, 1,
        'TXT_KEY_PROMOTION_MC_JAZAYERCHI_BONUS', 'TXT_KEY_PROMOTION_MC_JAZAYERCHI_BONUS_HELP', 'AS2D_IF_LEVELUP', 1,
        59, 'ABILITY_ATLAS', 'PEDIA_ATTRIBUTES', 'TXT_KEY_PROMOTION_MC_JAZAYERCHI_BONUS'),
       ('PROMOTION_MC_JAZAYERCHI_BONUS_2', 20, 20, 1, 0, 1,
        'TXT_KEY_PROMOTION_MC_JAZAYERCHI_BONUS_2', 'TXT_KEY_PROMOTION_MC_JAZAYERCHI_BONUS_HELP', 'AS2D_IF_LEVELUP', 1,
        59, 'ABILITY_ATLAS', 'PEDIA_ATTRIBUTES', 'TXT_KEY_PROMOTION_MC_JAZAYERCHI_BONUS_2');
