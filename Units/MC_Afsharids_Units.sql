--==========================================================================================================================
-- Units
--==========================================================================================================================

INSERT INTO Units
(Type, Class, Cost, Range, PrereqTech, Combat, RangedCombat, Moves, FaithCost, RequiresFaithPurchaseEnabled,
 CombatClass, MilitarySupport, MilitaryProduction, Domain, Pillage, IgnoreBuildingDefense, ObsoleteTech,
 GoodyHutUpgradeUnitClass, XPValueAttack, XPValueDefense, Conscription, DefaultUnitAI,
 Description, Civilopedia, Help,
 Strategy, AdvancedStartCost, UnitArtInfo, UnitFlagIconOffset,
 UnitFlagAtlas, PortraitIndex, IconAtlas)
SELECT 'UNIT_DJSH_JAZAYERCHI', Class, Cost + 15, Range, PrereqTech, Combat + 2, RangedCombat, Moves, FaithCost, RequiresFaithPurchaseEnabled,
       CombatClass, MilitarySupport, MilitaryProduction, 'DOMAIN_LAND', Pillage, IgnoreBuildingDefense, ObsoleteTech,
       GoodyHutUpgradeUnitClass, XPValueAttack, XPValueDefense, Conscription, DefaultUnitAI,
       'TXT_KEY_UNIT_DJSH_JAZAYERCHI', 'TXT_KEY_CIVILOPEDIA_UNITS_RENAISSANCE_DJSH_JAZAYERCHI_TEXT', 'TXT_KEY_UNIT_HELP_DJSH_JAZAYERCHI',
       'TXT_KEY_UNIT_DJSH_JAZAYERCHI_STRATEGY', AdvancedStartCost, 'ART_DEF_UNIT_DJSH_JAZAYERCHI', 0,
       'ALPHA_DJSH_JAZAYERCHI', 2, 'MC_AFSHARIDS_ATLAS'
FROM Units
WHERE (Type = 'UNIT_SPANISH_TERCIO');

INSERT INTO Units
(Type, Class, Cost, Range, PrereqTech, Combat, RangedCombat, Moves, FaithCost, RequiresFaithPurchaseEnabled,
 CombatClass, MilitarySupport, MilitaryProduction, Domain, Pillage, IgnoreBuildingDefense, ObsoleteTech,
 GoodyHutUpgradeUnitClass, XPValueAttack, XPValueDefense, Conscription, DefaultUnitAI, Description, Civilopedia, Help,
 Strategy, AdvancedStartCost, UnitArtInfo, UnitFlagIconOffset, UnitFlagAtlas, PortraitIndex, IconAtlas)
SELECT 'UNIT_MC_AFSHARID_SAVARAN'),
       Class,
       Cost,
       Range,
       PrereqTech,
       Combat,
       RangedCombat,
       Moves,
       FaithCost,
       RequiresFaithPurchaseEnabled,
       CombatClass,
       MilitarySupport,
       MilitaryProduction, 'DOMAIN_LAND', Pillage, IgnoreBuildingDefense, ObsoleteTech, GoodyHutUpgradeUnitClass, XPValueAttack, XPValueDefense, Conscription,
       DefaultUnitAI, 'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN'), 'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN_PEDIA'), 'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN_HELP'),
       'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN_STRATEGY'), AdvancedStartCost, 'ART_DEF_UNIT_MC_AFSHARID_SAVARAN'), 0, 'MC_AFSHARID_SAVARAN_FLAG'),
       3, 'MC_AFSHARIDS_ATLAS')
FROM Units
WHERE (Type = 'UNIT_LANCER');

--==========================================================================================================================
-- Unit_AITypes
--==========================================================================================================================
INSERT INTO Unit_AITypes
			(UnitType, 							UnitAIType)
SELECT		'UNIT_DJSH_JAZAYERCHI', 	UnitAIType
FROM Unit_AITypes WHERE (UnitType = 'UNIT_SPANISH_TERCIO');

INSERT INTO Unit_AITypes
			(UnitType, 						UnitAIType)
SELECT		'UNIT_MC_AFSHARID_SAVARAN', UnitAIType
FROM Unit_AITypes WHERE (UnitType = 'UNIT_LANCER');

--==========================================================================================================================
-- Unit_ClassUpgrades
--==========================================================================================================================
INSERT INTO Unit_ClassUpgrades
			(UnitType, 							UnitClassType)
SELECT		('UNIT_DJSH_JAZAYERCHI'), 	UnitClassType
FROM Unit_ClassUpgrades WHERE (UnitType = 'UNIT_SPANISH_TERCIO');

INSERT INTO Unit_ClassUpgrades
			(UnitType, 						UnitClassType)
SELECT		('UNIT_MC_AFSHARID_SAVARAN'), 	UnitClassType
FROM Unit_ClassUpgrades WHERE (UnitType = 'UNIT_LANCER');
--==========================================================================================================================
-- Unit_Flavors
--==========================================================================================================================
INSERT INTO Unit_Flavors
			(UnitType,							FlavorType, Flavor)
SELECT		('UNIT_DJSH_JAZAYERCHI'), 	FlavorType, Flavor
FROM Unit_Flavors WHERE (UnitType = 'UNIT_SPANISH_TERCIO');

INSERT INTO Unit_Flavors
			(UnitType,						FlavorType, Flavor)
SELECT		('UNIT_MC_AFSHARID_SAVARAN'), 	FlavorType, Flavor
FROM Unit_Flavors WHERE (UnitType = 'UNIT_LANCER');

--==========================================================================================================================
-- Unit_FreePromotions
--==========================================================================================================================
INSERT INTO Unit_FreePromotions
    (UnitType, PromotionType)
VALUES ('UNIT_MC_AFSHARID_SAVARAN', 'PROMOTION_NO_DEFENSIVE_BONUSES'),
       ('UNIT_MC_AFSHARID_SAVARAN', 'PROMOTION_CAN_MOVE_AFTER_ATTACKING'),
       ('UNIT_MC_AFSHARID_SAVARAN', 'PROMOTION_SMALL_CITY_PENALTY'),
       ('UNIT_MC_AFSHARID_SAVARAN', 'PROMOTION_MC_AFSHARID_FLANKING');

--==========================================================================================================================
-- UnitGameplay2DScripts
--==========================================================================================================================
INSERT INTO UnitGameplay2DScripts
(UnitType, 										SelectionSound, FirstSelectionSound)
SELECT		('UNIT_DJSH_JAZAYERCHI'), 	SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE (UnitType = 'UNIT_SPANISH_TERCIO');

INSERT INTO UnitGameplay2DScripts
(UnitType, 									SelectionSound, FirstSelectionSound)
SELECT		('UNIT_MC_AFSHARID_SAVARAN'), 	SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE (UnitType = 'UNIT_LANCER');
--==========================================================================================================================
--==========================================================================================================================
