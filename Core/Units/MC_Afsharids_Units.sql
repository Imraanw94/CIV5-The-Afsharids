--==========================================================================================================================
-- Units
--==========================================================================================================================

INSERT INTO Units
(Type, Class, CombatClass, Cost, PrereqTech, Combat, RangedCombat, Range, FaithCost, RequiresFaithPurchaseEnabled,
 Moves, PurchaseOnly, PurchaseCooldown, GlobalFaithPurchaseCooldown, MoveAfterPurchase, CivilianAttackPriority, Special,
 Domain, DefaultUnitAI, Description, Help, Strategy, Civilopedia, ShowInPedia, Pillage, OneShotTourism,
 OneShotTourismPercentOthers, AdvancedStartCost, WorkRate, MilitarySupport, MilitaryProduction, IgnoreBuildingDefense,
 Mechanized, CombatLimit, GoldenAgeTurns, XPValueAttack, XPValueDefense, Conscription, MoveRate, UnitArtInfo,
 UnitFlagAtlas, UnitFlagIconOffset, IconAtlas, PortraitIndex)
SELECT 'UNIT_DJSH_JAZAYERCHI', Class, 'UNITCOMBAT_MELEE', Cost, PrereqTech, Combat+2, RangedCombat, Range, FaithCost, RequiresFaithPurchaseEnabled,
       Moves, PurchaseOnly, PurchaseCooldown, GlobalFaithPurchaseCooldown, MoveAfterPurchase, CivilianAttackPriority, Special, 'DOMAIN_LAND', DefaultUnitAI,
       'TXT_KEY_UNIT_DJSH_JAZAYERCHI', 'TXT_KEY_UNIT_HELP_DJSH_JAZAYERCHI', 'TXT_KEY_UNIT_DJSH_JAZAYERCHI_STRATEGY',
       'TXT_KEY_CIVILOPEDIA_UNITS_RENAISSANCE_DJSH_JAZAYERCHI_TEXT', ShowInPedia, Pillage, OneShotTourism, OneShotTourismPercentOthers, AdvancedStartCost, WorkRate,
       MilitarySupport, MilitaryProduction, IgnoreBuildingDefense, Mechanized, CombatLimit, GoldenAgeTurns, XPValueAttack, XPValueDefense, Conscription, MoveRate,
       'ART_DEF_UNIT_DJSH_JAZAYERCHI', 'MC_AFSHARID_JAZAYERCHIHA_FLAG', 0, 'MC_AFSHARIDS_ATLAS', 5
FROM Units
WHERE (Type = 'UNIT_SPANISH_TERCIO');

INSERT INTO Units
(Type, Class, Cost, Range, PrereqTech, Combat, RangedCombat, Moves, FaithCost, RequiresFaithPurchaseEnabled,
 PurchaseOnly, PurchaseCooldown, GlobalFaithPurchaseCooldown, MoveAfterPurchase, CivilianAttackPriority, Special,
 CombatClass, MilitarySupport, MilitaryProduction, Domain, Pillage, IgnoreBuildingDefense, Mechanized, CombatLimit, GoldenAgeTurns,
 XPValueAttack, XPValueDefense, Conscription, MoveRate, DefaultUnitAI, Description, Civilopedia, ShowInPedia, Pillage, OneShotTourism, Help,
 OneShotTourismPercentOthers, WorkRate, Strategy, AdvancedStartCost, UnitArtInfo, UnitFlagIconOffset, UnitFlagAtlas, PortraitIndex, IconAtlas)
SELECT 'UNIT_MC_AFSHARID_SAVARAN', Class, Cost+15, Range, PrereqTech, Combat+2, RangedCombat, Moves, FaithCost, RequiresFaithPurchaseEnabled,
       PurchaseOnly, PurchaseCooldown, GlobalFaithPurchaseCooldown, MoveAfterPurchase, CivilianAttackPriority, Special, CombatClass, MilitarySupport, MilitaryProduction,
       'DOMAIN_LAND', Pillage, IgnoreBuildingDefense, Mechanized, CombatLimit, GoldenAgeTurns, XPValueAttack, XPValueDefense, Conscription, MoveRate, DefaultUnitAI,
       'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN', 'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN_PEDIA', ShowInPedia,  Pillage, OneShotTourism,
       'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN_HELP', OneShotTourismPercentOthers, WorkRate, 'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN_STRATEGY', AdvancedStartCost,
       'ART_DEF_UNIT_MC_AFSHARID_SAVARAN', 0, 'MC_AFSHARID_SAVARAN_FLAG', 3, 'MC_AFSHARIDS_ATLAS'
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
SELECT		'UNIT_DJSH_JAZAYERCHI', 	UnitClassType
FROM Unit_ClassUpgrades WHERE (UnitType = 'UNIT_SPANISH_TERCIO');

INSERT INTO Unit_ClassUpgrades
			(UnitType, 						UnitClassType)
SELECT		'UNIT_MC_AFSHARID_SAVARAN', 	UnitClassType
FROM Unit_ClassUpgrades WHERE (UnitType = 'UNIT_LANCER');
--==========================================================================================================================
-- Unit_Flavors
--==========================================================================================================================
INSERT INTO Unit_Flavors
			(UnitType,							FlavorType, Flavor)
SELECT		'UNIT_DJSH_JAZAYERCHI', 	FlavorType, Flavor
FROM Unit_Flavors WHERE (UnitType = 'UNIT_SPANISH_TERCIO');

INSERT INTO Unit_Flavors
			(UnitType,						FlavorType, Flavor)
SELECT		'UNIT_MC_AFSHARID_SAVARAN', 	FlavorType, Flavor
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
SELECT		'UNIT_DJSH_JAZAYERCHI', 	SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE (UnitType = 'UNIT_SPANISH_TERCIO');

INSERT INTO UnitGameplay2DScripts
(UnitType, 									SelectionSound, FirstSelectionSound)
SELECT		'UNIT_MC_AFSHARID_SAVARAN', 	SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE (UnitType = 'UNIT_LANCER');
--==========================================================================================================================
--==========================================================================================================================
