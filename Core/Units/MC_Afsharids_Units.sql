-- The temporary full-row copies keep all fields added by the active Vox Populi schema in sync.
DROP TABLE IF EXISTS Afsharid_TercioTemplate;
CREATE TEMP TABLE Afsharid_TercioTemplate AS
SELECT * FROM Units WHERE Type = 'UNIT_SPANISH_TERCIO';
UPDATE Afsharid_TercioTemplate
SET ID = NULL,
    Type = 'UNIT_DJSH_JAZAYERCHI',
    Class = 'UNITCLASS_TERCIO',
    Combat = Combat + 2,
    Description = 'TXT_KEY_UNIT_DJSH_JAZAYERCHI',
    Help = 'TXT_KEY_UNIT_HELP_DJSH_JAZAYERCHI',
    Strategy = 'TXT_KEY_UNIT_DJSH_JAZAYERCHI_STRATEGY',
    Civilopedia = 'TXT_KEY_CIVILOPEDIA_UNITS_RENAISSANCE_DJSH_JAZAYERCHI_TEXT',
    UnitArtInfo = 'ART_DEF_UNIT_DJSH_JAZAYERCHI',
    UnitFlagAtlas = 'MC_AFSHARID_JAZAYERCHI_FLAG',
    UnitFlagIconOffset = 0,
    IconAtlas = 'MC_AFSHARIDS_ATLAS',
    PortraitIndex = 2;
INSERT INTO Units SELECT * FROM Afsharid_TercioTemplate;
DROP TABLE Afsharid_TercioTemplate;

DROP TABLE IF EXISTS Afsharid_LancerTemplate;
CREATE TEMP TABLE Afsharid_LancerTemplate AS
SELECT * FROM Units WHERE Type = 'UNIT_LANCER';
UPDATE Afsharid_LancerTemplate
SET ID = NULL,
    Type = 'UNIT_MC_AFSHARID_SAVARAN',
    Class = 'UNITCLASS_LANCER',
    Cost = CAST(Cost * 0.9 AS INTEGER),
    ExtraMaintenanceCost = ExtraMaintenanceCost + 1,
    Combat = Combat + 2,
    Description = 'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN',
    Civilopedia = 'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN_PEDIA',
    Help = 'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN_HELP',
    Strategy = 'TXT_KEY_UNIT_MC_AFSHARID_SAVARAN_STRATEGY',
    UnitArtInfo = 'ART_DEF_UNIT_MC_AFSHARID_SAVARAN',
    UnitFlagIconOffset = 0,
    UnitFlagAtlas = 'MC_AFSHARID_SAVARAN_FLAG',
    PortraitIndex = 3,
    IconAtlas = 'MC_AFSHARIDS_ATLAS';
INSERT INTO Units SELECT * FROM Afsharid_LancerTemplate;
DROP TABLE Afsharid_LancerTemplate;

INSERT INTO Unit_AITypes (UnitType, UnitAIType)
SELECT 'UNIT_DJSH_JAZAYERCHI', UnitAIType
FROM Unit_AITypes WHERE UnitType = 'UNIT_SPANISH_TERCIO';

INSERT INTO Unit_AITypes (UnitType, UnitAIType)
SELECT 'UNIT_MC_AFSHARID_SAVARAN', UnitAIType
FROM Unit_AITypes WHERE UnitType = 'UNIT_LANCER';

INSERT INTO Unit_ClassUpgrades (UnitType, UnitClassType)
SELECT 'UNIT_DJSH_JAZAYERCHI', UnitClassType
FROM Unit_ClassUpgrades WHERE UnitType = 'UNIT_SPANISH_TERCIO';

INSERT INTO Unit_ClassUpgrades (UnitType, UnitClassType)
SELECT 'UNIT_MC_AFSHARID_SAVARAN', UnitClassType
FROM Unit_ClassUpgrades WHERE UnitType = 'UNIT_LANCER';

INSERT INTO Unit_ResourceQuantityRequirements (UnitType, ResourceType, Cost)
SELECT 'UNIT_MC_AFSHARID_SAVARAN', ResourceType, Cost
FROM Unit_ResourceQuantityRequirements WHERE UnitType = 'UNIT_LANCER';

INSERT INTO Unit_Flavors (UnitType, FlavorType, Flavor)
SELECT 'UNIT_DJSH_JAZAYERCHI', FlavorType, Flavor
FROM Unit_Flavors WHERE UnitType = 'UNIT_SPANISH_TERCIO';

INSERT INTO Unit_Flavors (UnitType, FlavorType, Flavor)
SELECT 'UNIT_MC_AFSHARID_SAVARAN', FlavorType, Flavor
FROM Unit_Flavors WHERE UnitType = 'UNIT_LANCER';

INSERT INTO Unit_FreePromotions (UnitType, PromotionType)
SELECT 'UNIT_DJSH_JAZAYERCHI', PromotionType
FROM Unit_FreePromotions
WHERE UnitType = 'UNIT_SPANISH_TERCIO'
  AND PromotionType IN ('PROMOTION_FIELD_WORKS_0', 'PROMOTION_FORMATION_1');

INSERT INTO Unit_FreePromotions (UnitType, PromotionType)
VALUES ('UNIT_DJSH_JAZAYERCHI', 'PROMOTION_MC_JAZAYERCHI_MIXED_ARMS'),
       ('UNIT_MC_AFSHARID_SAVARAN', 'PROMOTION_NO_DEFENSIVE_BONUSES'),
       ('UNIT_MC_AFSHARID_SAVARAN', 'PROMOTION_CAN_MOVE_AFTER_ATTACKING'),
       ('UNIT_MC_AFSHARID_SAVARAN', 'PROMOTION_SMALL_CITY_PENALTY'),
       ('UNIT_MC_AFSHARID_SAVARAN', 'PROMOTION_RAIDER');

INSERT INTO UnitGameplay2DScripts (UnitType, SelectionSound, FirstSelectionSound)
SELECT 'UNIT_DJSH_JAZAYERCHI', SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE UnitType = 'UNIT_SPANISH_TERCIO';

INSERT INTO UnitGameplay2DScripts (UnitType, SelectionSound, FirstSelectionSound)
SELECT 'UNIT_MC_AFSHARID_SAVARAN', SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE UnitType = 'UNIT_LANCER';
