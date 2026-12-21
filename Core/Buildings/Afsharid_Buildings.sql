--==========================================================================================================================
-- Buildings
--==========================================================================================================================
--Dummy Building
INSERT INTO Buildings
(Type, BuildingClass, Description, Cost, PrereqTech, ArtDefineTag, NukeImmune, HurryCostModifier, MinAreaSize,
 ConquestProb, IconAtlas, PortraitIndex, GreatWorkCount, FaithCost, NeverCapture, IsDummy)
VALUES ('BUILDING_DJSH_AFSHARID_DUMMY_1', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_1', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'MC_AFSHARIDS_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_2', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_2', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'MC_AFSHARIDS_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_3', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_3', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'MC_AFSHARIDS_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_4', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_4', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'MC_AFSHARIDS_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_5', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_5', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'MC_AFSHARIDS_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_6', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_6', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'MC_AFSHARIDS_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_7', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_7', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'MC_AFSHARIDS_ATLAS', 0, -1, -1, 1, 1);

--==========================================================================================================================
-- BuildingClasses
--==========================================================================================================================
INSERT INTO BuildingClasses
    (Type, DefaultBuilding, Description)
VALUES ('BUILDINGCLASS_DJSH_AFSHARID_DUMMY_1', 'BUILDING_DJSH_AFSHARID_DUMMY_1',
        'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY'),
       ('BUILDINGCLASS_DJSH_AFSHARID_DUMMY_2', 'BUILDING_DJSH_AFSHARID_DUMMY_2',
        'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY'),
       ('BUILDINGCLASS_DJSH_AFSHARID_DUMMY_3', 'BUILDING_DJSH_AFSHARID_DUMMY_3',
        'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY'),
       ('BUILDINGCLASS_DJSH_AFSHARID_DUMMY_4', 'BUILDING_DJSH_AFSHARID_DUMMY_4',
        'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY'),
       ('BUILDINGCLASS_DJSH_AFSHARID_DUMMY_5', 'BUILDING_DJSH_AFSHARID_DUMMY_5',
        'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY'),
       ('BUILDINGCLASS_DJSH_AFSHARID_DUMMY_6', 'BUILDING_DJSH_AFSHARID_DUMMY_6',
        'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY'),
       ('BUILDINGCLASS_DJSH_AFSHARID_DUMMY_7', 'BUILDING_DJSH_AFSHARID_DUMMY_7',
        'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY');

--==========================================================================================================================
-- Building_ResourceQuantity
--==========================================================================================================================
INSERT INTO Building_ResourceQuantity
    (BuildingType, ResourceType, Quantity)
VALUES ('BUILDING_DJSH_AFSHARID_DUMMY_1', 'RESOURCE_GOLD', 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_2', 'RESOURCE_SILVER', 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_3', 'RESOURCE_COPPER', 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_4', 'RESOURCE_GEMS', 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_5', 'RESOURCE_PEARLS', 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_6', 'RESOURCE_JEWELRY', 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_7', 'RESOURCE_IVORY', 1);

DROP TABLE IF EXISTS Afsharid_WorkshopTemplate;
CREATE TEMP TABLE Afsharid_WorkshopTemplate AS
SELECT * FROM Buildings WHERE Type = 'BUILDING_WORKSHOP';
UPDATE Afsharid_WorkshopTemplate
SET ID = NULL,
    Type = 'BUILDING_DJSH_AFSHARID_KARKHANE',
    BuildingClass = 'BUILDINGCLASS_WORKSHOP',
    Description = 'TXT_KEY_BUILDING_DJSH_AFSHARID_KARKHANE',
    Civilopedia = 'TXT_KEY_BUILDING_DJSH_AFSHARID_KARKHANE_PEDIA',
    Help = 'TXT_KEY_BUILDING_DJSH_AFSHARID_KARKHANE_HELP',
    Strategy = 'TXT_KEY_BUILDING_DJSH_AFSHARID_KARKHANE_STRATEGY',
    IconAtlas = 'DJSH_AFSHARID_SAFAVID_ATLAS',
    PortraitIndex = 3,
    ArtDefineTag = 'ART_DEF_BUILDING_WORKSHOP',
    SpecialistCount = 2;
INSERT INTO Buildings SELECT * FROM Afsharid_WorkshopTemplate;
DROP TABLE Afsharid_WorkshopTemplate;

INSERT INTO Building_YieldChanges (BuildingType, YieldType, Yield)
SELECT 'BUILDING_DJSH_AFSHARID_KARKHANE', YieldType, Yield
FROM Building_YieldChanges WHERE BuildingType = 'BUILDING_WORKSHOP';

INSERT INTO Building_FeatureYieldChanges (BuildingType, FeatureType, YieldType, Yield)
SELECT 'BUILDING_DJSH_AFSHARID_KARKHANE', FeatureType, YieldType, Yield
FROM Building_FeatureYieldChanges WHERE BuildingType = 'BUILDING_WORKSHOP';

INSERT INTO Building_YieldChangesPerPop (BuildingType, YieldType, Yield)
SELECT 'BUILDING_DJSH_AFSHARID_KARKHANE', YieldType, Yield
FROM Building_YieldChangesPerPop WHERE BuildingType = 'BUILDING_WORKSHOP';

INSERT INTO Building_YieldFromInternalTR (BuildingType, YieldType, Yield)
SELECT 'BUILDING_DJSH_AFSHARID_KARKHANE', YieldType, Yield
FROM Building_YieldFromInternalTR WHERE BuildingType = 'BUILDING_WORKSHOP';

INSERT INTO Building_SpecialistYieldChangesLocal (BuildingType, SpecialistType, YieldType, Yield)
VALUES ('BUILDING_DJSH_AFSHARID_KARKHANE', 'SPECIALIST_ENGINEER', 'YIELD_CULTURE', 1);

INSERT INTO Building_ClassesNeededInCity (BuildingType, BuildingClassType)
SELECT 'BUILDING_DJSH_AFSHARID_KARKHANE', BuildingClassType
FROM Building_ClassesNeededInCity WHERE BuildingType = 'BUILDING_WORKSHOP';

INSERT INTO Building_PrereqBuildingClasses (BuildingType, BuildingClassType, NumBuildingNeeded)
SELECT 'BUILDING_DJSH_AFSHARID_KARKHANE', BuildingClassType, NumBuildingNeeded
FROM Building_PrereqBuildingClasses WHERE BuildingType = 'BUILDING_WORKSHOP';

INSERT INTO Building_Flavors (BuildingType, FlavorType, Flavor)
SELECT 'BUILDING_DJSH_AFSHARID_KARKHANE', FlavorType, Flavor
FROM Building_Flavors WHERE BuildingType = 'BUILDING_WORKSHOP';

DELETE FROM Building_Flavors WHERE BuildingType = 'BUILDING_DJSH_AFSHARID_KARKHANE';
INSERT INTO Building_Flavors (BuildingType, FlavorType, Flavor)
VALUES ('BUILDING_DJSH_AFSHARID_KARKHANE', 'FLAVOR_GROWTH', 5),
       ('BUILDING_DJSH_AFSHARID_KARKHANE', 'FLAVOR_EXPANSION', 5),
       ('BUILDING_DJSH_AFSHARID_KARKHANE', 'FLAVOR_PRODUCTION', 30),
       ('BUILDING_DJSH_AFSHARID_KARKHANE', 'FLAVOR_WONDER', 10),
       ('BUILDING_DJSH_AFSHARID_KARKHANE', 'FLAVOR_SPACESHIP', 5),
       ('BUILDING_DJSH_AFSHARID_KARKHANE', 'FLAVOR_GREAT_PEOPLE', 2),
       ('BUILDING_DJSH_AFSHARID_KARKHANE', 'FLAVOR_I_LAND_TRADE_ROUTE', 5),
       ('BUILDING_DJSH_AFSHARID_KARKHANE', 'FLAVOR_I_SEA_TRADE_ROUTE', 5),
       ('BUILDING_DJSH_AFSHARID_KARKHANE', 'FLAVOR_HAPPINESS', 35);

INSERT INTO Building_YieldModifiers (BuildingType, YieldType, Yield)
SELECT 'BUILDING_DJSH_AFSHARID_KARKHANE', YieldType, Yield
FROM Building_YieldModifiers
WHERE BuildingType = 'BUILDING_WORKSHOP' AND YieldType <> 'YIELD_PRODUCTION';

INSERT INTO Building_YieldModifiers (BuildingType, YieldType, Yield)
SELECT 'BUILDING_DJSH_AFSHARID_KARKHANE', 'YIELD_PRODUCTION', COALESCE(SUM(Yield), 0) + 10
FROM Building_YieldModifiers
WHERE BuildingType = 'BUILDING_WORKSHOP' AND YieldType = 'YIELD_PRODUCTION';

INSERT INTO Building_ResourceQuantity (BuildingType, ResourceType, Quantity)
SELECT 'BUILDING_DJSH_AFSHARID_KARKHANE', ResourceType, Quantity
FROM Building_ResourceQuantity WHERE BuildingType = 'BUILDING_WORKSHOP';

INSERT INTO Building_ResourceQuantity (BuildingType, ResourceType, Quantity)
VALUES ('BUILDING_DJSH_AFSHARID_KARKHANE', 'RESOURCE_DJSH_CARPETS', 1);

DROP TABLE IF EXISTS Afsharid_GrandTempleTemplate;
CREATE TEMP TABLE Afsharid_GrandTempleTemplate AS
SELECT * FROM Buildings WHERE Type = 'BUILDING_GRAND_TEMPLE';
UPDATE Afsharid_GrandTempleTemplate
SET ID = NULL,
    Type = 'BUILDING_DJSH_AFSHARID_GRAND_TEMPLE',
    BuildingClass = 'BUILDINGCLASS_GRAND_TEMPLE',
    Description = 'TXT_KEY_BUILDING_DJSH_AFSHARID_GRAND_TEMPLE',
    Civilopedia = 'TXT_KEY_BUILDING_DJSH_AFSHARID_GRAND_TEMPLE_PEDIA',
    Help = 'TXT_KEY_BUILDING_DJSH_AFSHARID_GRAND_TEMPLE_HELP';
INSERT INTO Buildings SELECT * FROM Afsharid_GrandTempleTemplate;
DROP TABLE Afsharid_GrandTempleTemplate;

INSERT INTO Building_YieldChanges (BuildingType, YieldType, Yield)
SELECT 'BUILDING_DJSH_AFSHARID_GRAND_TEMPLE', YieldType, Yield
FROM Building_YieldChanges WHERE BuildingType = 'BUILDING_GRAND_TEMPLE';

INSERT INTO Building_BuildingClassYieldChanges (BuildingType, BuildingClassType, YieldType, YieldChange)
SELECT 'BUILDING_DJSH_AFSHARID_GRAND_TEMPLE', BuildingClassType, YieldType, YieldChange
FROM Building_BuildingClassYieldChanges WHERE BuildingType = 'BUILDING_GRAND_TEMPLE';

INSERT INTO Building_ClassesNeededInCity (BuildingType, BuildingClassType)
SELECT 'BUILDING_DJSH_AFSHARID_GRAND_TEMPLE', BuildingClassType
FROM Building_ClassesNeededInCity WHERE BuildingType = 'BUILDING_GRAND_TEMPLE';

INSERT INTO Building_PrereqBuildingClasses (BuildingType, BuildingClassType, NumBuildingNeeded)
SELECT 'BUILDING_DJSH_AFSHARID_GRAND_TEMPLE', BuildingClassType, NumBuildingNeeded
FROM Building_PrereqBuildingClasses WHERE BuildingType = 'BUILDING_GRAND_TEMPLE';

INSERT INTO Building_Flavors (BuildingType, FlavorType, Flavor)
SELECT 'BUILDING_DJSH_AFSHARID_GRAND_TEMPLE', FlavorType, Flavor
FROM Building_Flavors WHERE BuildingType = 'BUILDING_GRAND_TEMPLE';
