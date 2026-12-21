--==========================================================================================================================	
-- Civilizations
--==========================================================================================================================				
INSERT INTO Civilizations
(Type, Description, ShortDescription, Adjective, Civilopedia, CivilopediaTag, DefaultPlayerColor, ArtDefineTag, ArtStyleType,
 ArtStyleSuffix, ArtStylePrefix, IconAtlas, PortraitIndex, AlphaIconAtlas, SoundtrackTag, MapImage, DawnOfManQuote, DawnOfManImage)
SELECT 'CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CIV_DJSH_AFSHARID_DESC', 'TXT_KEY_CIV_DJSH_AFSHARID_SHORT_DESC',
       'TXT_KEY_CIV_DJSH_AFSHARID_ADJECTIVE', 'TXT_KEY_CIV5_DJSH_AFSHARID_TEXT_1', 'TXT_KEY_CIV5_DJSH_AFSHARID',
       'PLAYERCOLOR_DJSH_AFSHARID', ArtDefineTag, ArtStyleType, ArtStyleSuffix, ArtStylePrefix, 'MC_AFSHARIDS_ATLAS', 0,
       'MC_AFSHARIDS_ALPHA_ATLAS', 'Persia', 'MapAfsharid512.dds', 'TXT_KEY_CIV5_DAWN_DJSH_NADER_SHAH_TEXT',
       'Afsharid_DOM.dds'
FROM Civilizations
WHERE (Type = 'CIVILIZATION_PERSIA');

--==========================================================================================================================	
-- Civilization_Leaders
--==========================================================================================================================		
INSERT INTO Civilization_Leaders
    (CivilizationType, LeaderheadType)
VALUES ('CIVILIZATION_DJSH_AFSHARID', 'LEADER_DJSH_NADER_SHAH');

--==========================================================================================================================	
-- Civilization_FreeBuildingClasses
--==========================================================================================================================		
INSERT INTO Civilization_FreeBuildingClasses
    (CivilizationType, BuildingClassType)
VALUES ('CIVILIZATION_DJSH_AFSHARID', 'BUILDINGCLASS_PALACE');

--==========================================================================================================================	
-- Civilization_FreeTechs
--==========================================================================================================================		
INSERT INTO Civilization_FreeTechs
    (CivilizationType, TechType)
VALUES ('CIVILIZATION_DJSH_AFSHARID', 'TECH_AGRICULTURE');

--==========================================================================================================================	
-- Civilization_FreeUnits
--==========================================================================================================================		
INSERT INTO Civilization_FreeUnits
    (CivilizationType, UnitClassType, Count, UnitAIType)
VALUES ('CIVILIZATION_DJSH_AFSHARID', 'UNITCLASS_SETTLER', 1, 'UNITAI_SETTLE');

--==========================================================================================================================	
-- Civilization_UnitClassOverrides
--==========================================================================================================================		
INSERT INTO Civilization_UnitClassOverrides
    (CivilizationType, UnitClassType, UnitType)
VALUES ('CIVILIZATION_DJSH_AFSHARID', 'UNITCLASS_TERCIO', 'UNIT_DJSH_JAZAYERCHI'),
       ('CIVILIZATION_DJSH_AFSHARID', 'UNITCLASS_LANCER', 'UNIT_MC_AFSHARID_SAVARAN');

INSERT INTO Civilization_BuildingClassOverrides
    (CivilizationType, BuildingClassType, BuildingType)
VALUES ('CIVILIZATION_DJSH_AFSHARID', 'BUILDINGCLASS_WORKSHOP', 'BUILDING_DJSH_AFSHARID_KARKHANE'),
       ('CIVILIZATION_DJSH_AFSHARID', 'BUILDINGCLASS_GRAND_TEMPLE', 'BUILDING_DJSH_AFSHARID_GRAND_TEMPLE');

--==========================================================================================================================	
-- Civilization_Religions
--==========================================================================================================================		
INSERT INTO Civilization_Religions
    (CivilizationType, ReligionType)
SELECT 'CIVILIZATION_DJSH_AFSHARID', ReligionType
FROM Civilization_Religions
WHERE (CivilizationType = 'CIVILIZATION_OTTOMAN');

--==========================================================================================================================
-- Civilization_Religions
--==========================================================================================================================
INSERT INTO Civilization_Start_Region_Priority
    (CivilizationType, RegionType)
VALUES ('CIVILIZATION_DJSH_AFSHARID', 'REGION_DESERT');

--==========================================================================================================================	
-- Colors
--==========================================================================================================================			
INSERT INTO Colors
    (Type, Red, Green, Blue, Alpha)
VALUES ('COLOR_PLAYER_DJSH_AFSHARID_ICON', 0.805, 0.328, 0.121, 1),
       ('COLOR_PLAYER_DJSH_AFSHARID_BACKGROUND', 0.883, 0.762, 0.465, 1);

--==========================================================================================================================	
-- PlayerColors
--==========================================================================================================================				
INSERT INTO PlayerColors
(Type, PrimaryColor,
 SecondaryColor, TextColor)
VALUES ('PLAYERCOLOR_DJSH_AFSHARID', 'COLOR_PLAYER_DJSH_AFSHARID_ICON',
        'COLOR_PLAYER_DJSH_AFSHARID_BACKGROUND', 'COLOR_PLAYER_WHITE_TEXT');

--==========================================================================================================================	
-- Civilization_CityNames
--==========================================================================================================================			
INSERT INTO Civilization_CityNames
    (CivilizationType, CityName)
VALUES ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_1'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_2'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_3'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_4'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_5'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_6'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_7'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_8'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_9'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_10'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_11'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_12'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_13'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_14'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_15'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_16'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_17'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_18'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_19'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_20'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_21'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_22'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_23'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_24'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_25'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_CITY_NAME_DJSH_AFSHARID_26');

--==========================================================================================================================	
-- Civilization_SpyNames
--==========================================================================================================================		
INSERT INTO Civilization_SpyNames
    (CivilizationType, SpyName)
VALUES ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_SPY_NAME_DJSH_AFSHARID_0'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_SPY_NAME_DJSH_AFSHARID_1'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_SPY_NAME_DJSH_AFSHARID_2'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_SPY_NAME_DJSH_AFSHARID_3'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_SPY_NAME_DJSH_AFSHARID_4'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_SPY_NAME_DJSH_AFSHARID_5'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_SPY_NAME_DJSH_AFSHARID_6'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_SPY_NAME_DJSH_AFSHARID_7'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_SPY_NAME_DJSH_AFSHARID_8'),
       ('CIVILIZATION_DJSH_AFSHARID', 'TXT_KEY_SPY_NAME_DJSH_AFSHARID_9');
--==========================================================================================================================	
--==========================================================================================================================	
