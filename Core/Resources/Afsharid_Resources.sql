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
    ResourceUsage = 2,
    Happiness = 4,
    IsMonopoly = 1,
    MonopolyHappiness = 6,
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
