------------------------------------------------------------------------------------------------------------------------
-- UnitPromotions
------------------------------------------------------------------------------------------------------------------------	
INSERT INTO UnitPromotions 
		(Type, 								AttackMod,  DefenseMod,		LostWithUpgrade,	FlankAttackModifier,	MovesChange,	Description, 								Help, 												Sound, 				CannotBeChosen, PortraitIndex, 	IconAtlas, 			 PediaType, 			PediaEntry)
VALUES	('PROMOTION_MC_AFSHARID_FLANKING',	0,			0,				0,					20,						0,				'TXT_KEY_PROMOTION_MC_AFSHARID_FLANKING',	'TXT_KEY_PROMOTION_MC_AFSHARID_FLANKING_HELP', 		'AS2D_IF_LEVELUP', 	1, 				59, 			'ABILITY_ATLAS', 	 'PEDIA_ATTRIBUTES',	'TXT_KEY_PROMOTION_MC_AFSHARID_FLANKING'),
		('PROMOTION_MC_JAZAYERCHIHA_BONUS',	10,			10,				0,					0,						1,				'TXT_KEY_PROMOTION_MC_JAZAYERCHIHA_BONUS',	'TXT_KEY_PROMOTION_MC_JAZAYERCHIHA_BONUS_HELP', 	'AS2D_IF_LEVELUP', 	1, 				59, 			'ABILITY_ATLAS', 	 'PEDIA_ATTRIBUTES',	'TXT_KEY_PROMOTION_MC_JAZAYERCHIHA_BONUS'),
		('PROMOTION_MC_AFSHARID_MOVES',		0,			0,				0,					0,						1,				'TXT_KEY_PROMOTION_MC_AFSHARID_MOVES',		'TXT_KEY_PROMOTION_MC_AFSHARID_MOVES_HELP', 		'AS2D_IF_LEVELUP', 	1, 				59, 			'ABILITY_ATLAS', 	 'PEDIA_ATTRIBUTES',	'TXT_KEY_PROMOTION_MC_AFSHARID_MOVES');
