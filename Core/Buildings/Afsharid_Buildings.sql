--==========================================================================================================================
-- Buildings
--==========================================================================================================================
--Dummy Building
INSERT INTO Buildings
(Type, BuildingClass, Description, Cost, PrereqTech, ArtDefineTag, NukeImmune, HurryCostModifier, MinAreaSize,
 ConquestProb, IconAtlas, PortraitIndex, GreatWorkCount, FaithCost, NeverCapture, IsDummy)
VALUES ('BUILDING_DJSH_AFSHARID_DUMMY_1', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_1', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'CIV_DJSH_AFSHARID_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_2', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_2', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'CIV_DJSH_AFSHARID_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_3', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_3', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'CIV_DJSH_AFSHARID_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_4', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_4', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'CIV_DJSH_AFSHARID_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_5', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_5', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'CIV_DJSH_AFSHARID_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_6', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_6', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'CIV_DJSH_AFSHARID_ATLAS', 0, -1, -1, 1, 1),
       ('BUILDING_DJSH_AFSHARID_DUMMY_7', 'BUILDINGCLASS_DJSH_AFSHARID_DUMMY_7', 'TXT_KEY_BUILDING_DJSH_AFSHARID_DUMMY',
        -1, null, 'ART_DEF_BUILDING_FORGE', 1, -1, -1, 100,
        'CIV_DJSH_AFSHARID_ATLAS', 0, -1, -1, 1, 1);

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
