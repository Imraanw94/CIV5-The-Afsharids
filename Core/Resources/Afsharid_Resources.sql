DROP TABLE IF EXISTS Afsharid_CarpetsTemplate;
CREATE TEMP TABLE Afsharid_CarpetsTemplate AS
SELECT * FROM Resources WHERE Type = 'RESOURCE_SILK';
UPDATE Afsharid_CarpetsTemplate
SET Type = 'RESOURCE_DJSH_CARPETS',
    Description = 'TXT_KEY_RESOURCE_DJSH_CARPETS',
    Civilopedia = 'TXT_KEY_CIV5_RESOURCE_DJSH_CARPETS_TEXT',
    Help = 'TXT_KEY_RESOURCE_DJSH_CARPETS_HELP',
    ResourceClassType = 'RESOURCECLASS_LUXURY';
INSERT INTO Resources SELECT * FROM Afsharid_CarpetsTemplate;
DROP TABLE Afsharid_CarpetsTemplate;

INSERT INTO Resource_Flavors (ResourceType, FlavorType, Flavor)
SELECT 'RESOURCE_DJSH_CARPETS', FlavorType, Flavor
FROM Resource_Flavors WHERE ResourceType = 'RESOURCE_SILK';

INSERT INTO Resource_TerrainBooleans (ResourceType, TerrainType)
SELECT 'RESOURCE_DJSH_CARPETS', TerrainType
FROM Resource_TerrainBooleans WHERE ResourceType = 'RESOURCE_SILK';

INSERT INTO Resource_FeatureBooleans (ResourceType, FeatureType)
SELECT 'RESOURCE_DJSH_CARPETS', FeatureType
FROM Resource_FeatureBooleans WHERE ResourceType = 'RESOURCE_SILK';

INSERT INTO Resource_FeatureTerrainBooleans (ResourceType, TerrainType)
SELECT 'RESOURCE_DJSH_CARPETS', TerrainType
FROM Resource_FeatureTerrainBooleans WHERE ResourceType = 'RESOURCE_SILK';

INSERT INTO Improvement_ResourceTypes (ImprovementType, ResourceType)
SELECT ImprovementType, 'RESOURCE_DJSH_CARPETS'
FROM Improvement_ResourceTypes WHERE ResourceType = 'RESOURCE_SILK';
