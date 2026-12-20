DROP TABLE IF EXISTS Afsharid_CarpetsTemplate;
CREATE TEMP TABLE Afsharid_CarpetsTemplate AS
SELECT * FROM Resources WHERE Type = 'RESOURCE_SILK';
UPDATE Afsharid_CarpetsTemplate
SET ID = NULL,
    Type = 'RESOURCE_DJSH_CARPETS',
    Description = 'TXT_KEY_RESOURCE_DJSH_CARPETS',
    Civilopedia = 'TXT_KEY_CIV5_RESOURCE_DJSH_CARPETS_TEXT',
    Help = 'TXT_KEY_RESOURCE_DJSH_CARPETS_HELP',
    ResourceClassType = 'RESOURCECLASS_LUXURY',
    Happiness = 4,
    TechCityTrade = 'TECH_AGRICULTURE',
    ArtDefineTag = 'ART_DEF_RESOURCE_SUGAR',
    AltArtDefineTag = 'ART_DEF_RESOURCE_SUGAR',
    AIObjective = 3,
    PlacementOrder = 4,
    ConstAppearance = 50,
    MinAreaSize = 3,
    MaxLatitude = 0,
    RandApp1 = 25,
    RandApp2 = 25,
    Player = 67,
    IconAtlas = 'DJSH_AFSHARID_SAFAVID_ATLAS',
    PortraitIndex = 2,
    IconString = '[ICON_RES_DJSH_CARPETS]';
INSERT INTO Resources SELECT * FROM Afsharid_CarpetsTemplate;
DROP TABLE Afsharid_CarpetsTemplate;

INSERT INTO Resource_Flavors (ResourceType, FlavorType, Flavor)
VALUES ('RESOURCE_DJSH_CARPETS', 'FLAVOR_HAPPINESS', 15);

DROP TABLE IF EXISTS Afsharid_SaffronTemplate;
CREATE TEMP TABLE Afsharid_SaffronTemplate AS
SELECT * FROM Resources
WHERE Type = 'RESOURCE_SILK'
  AND NOT EXISTS (SELECT 1 FROM Resources WHERE Type = 'RESOURCE_JFD_SAFFRON');
UPDATE Afsharid_SaffronTemplate
SET ID = NULL,
    Type = 'RESOURCE_DJSH_SAFFRON',
    Description = 'TXT_KEY_RESOURCE_DJSH_SAFFRON',
    Civilopedia = 'TXT_KEY_CIV5_RESOURCE_DJSH_SAFFRON_TEXT',
    Help = 'TXT_KEY_RESOURCE_DJSH_SAFFRON_HELP',
    TechReveal = NULL,
    TechCityTrade = NULL,
    TechImproveable = NULL,
    ConstAppearance = 0,
    RandApp1 = 0,
    RandApp2 = 0,
    RandApp3 = 0,
    RandApp4 = 0,
    Player = 0,
    IconAtlas = 'DJSH_AFSHARID_SAFFRON_ATLAS',
    PortraitIndex = 0,
    IconString = '[ICON_RES_DJSH_SAFFRON]';
INSERT INTO Resources SELECT * FROM Afsharid_SaffronTemplate;
DROP TABLE Afsharid_SaffronTemplate;
