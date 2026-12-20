--==========================================================================================================================
-- ICON ATLASES
--==========================================================================================================================	
-- IconTextureAtlases
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO IconTextureAtlases
    (Atlas, IconSize, Filename, IconsPerRow, IconsPerColumn)
VALUES ('MC_AFSHARIDS_ATLAS', 256, 'MC_AFSHARIDS_256.dds', 2, 2),
       ('MC_AFSHARIDS_ATLAS', 128, 'MC_AFSHARIDS_128.dds', 2, 2),
       ('MC_AFSHARIDS_ATLAS', 80, 'MC_AFSHARIDS_80.dds', 2, 2),
       ('MC_AFSHARIDS_ATLAS', 64, 'MC_AFSHARIDS_64.dds', 2, 2),
       ('MC_AFSHARIDS_ATLAS', 48, 'MC_AFSHARIDS_48.dds', 2, 2),
       ('MC_AFSHARIDS_ATLAS', 45, 'MC_AFSHARIDS_45.dds', 2, 2),
       ('MC_AFSHARIDS_ATLAS', 32, 'MC_AFSHARIDS_32.dds', 2, 2),
       ('MC_AFSHARIDS_ALPHA_ATLAS', 256, 'MC_AFSHARIDS_ALPHA_256.dds', 1, 1),
       ('MC_AFSHARIDS_ALPHA_ATLAS', 128, 'MC_AFSHARIDS_ALPHA_128.dds', 1, 1),
       ('MC_AFSHARIDS_ALPHA_ATLAS', 64, 'MC_AFSHARIDS_ALPHA_64.dds', 1, 1),
       ('MC_AFSHARIDS_ALPHA_ATLAS', 48, 'MC_AFSHARIDS_ALPHA_48.dds', 1, 1),
       ('MC_AFSHARIDS_ALPHA_ATLAS', 32, 'MC_AFSHARIDS_ALPHA_32.dds', 1, 1),
       ('MC_AFSHARIDS_ALPHA_ATLAS', 24, 'MC_AFSHARIDS_ALPHA_24.dds', 1, 1),
       ('MC_AFSHARID_SAVARAN_FLAG', 32, 'MC_SavaranUnitFlag_32.dds', 1, 1),
       ('MC_AFSHARID_JAZAYERCHI_FLAG', 32, 'JazayerchiUnitFlag_32.dds', 1, 1),
       ('DJSH_AFSHARID_SAFAVID_ATLAS', 256, 'DJSHAfsharid_SafavidAtlas256.dds', 3, 2),
       ('DJSH_AFSHARID_SAFAVID_ATLAS', 128, 'DJSHAfsharid_SafavidAtlas128.dds', 3, 2),
       ('DJSH_AFSHARID_SAFAVID_ATLAS', 80, 'DJSHAfsharid_SafavidAtlas80.dds', 3, 2),
       ('DJSH_AFSHARID_SAFAVID_ATLAS', 64, 'DJSHAfsharid_SafavidAtlas64.dds', 3, 2),
       ('DJSH_AFSHARID_SAFAVID_ATLAS', 48, 'DJSHAfsharid_SafavidAtlas48.dds', 3, 2),
       ('DJSH_AFSHARID_SAFAVID_ATLAS', 45, 'DJSHAfsharid_SafavidAtlas45.dds', 3, 2),
       ('DJSH_AFSHARID_SAFAVID_ATLAS', 32, 'DJSHAfsharid_SafavidAtlas32.dds', 3, 2),
       ('DJSH_AFSHARID_SAFAVID_ATLAS', 24, 'DJSHAfsharid_SafavidAtlas24.dds', 3, 2),
       ('DJSH_AFSHARID_SAFFRON_ATLAS', 256, 'DJSHAfsharid_Saffron_256.dds', 1, 1),
       ('DJSH_AFSHARID_SAFFRON_ATLAS', 128, 'DJSHAfsharid_Saffron_128.dds', 1, 1),
       ('DJSH_AFSHARID_SAFFRON_ATLAS', 80, 'DJSHAfsharid_Saffron_80.dds', 1, 1),
       ('DJSH_AFSHARID_SAFFRON_ATLAS', 64, 'DJSHAfsharid_Saffron_64.dds', 1, 1),
       ('DJSH_AFSHARID_SAFFRON_ATLAS', 48, 'DJSHAfsharid_Saffron_48.dds', 1, 1),
       ('DJSH_AFSHARID_SAFFRON_ATLAS', 45, 'DJSHAfsharid_Saffron_45.dds', 1, 1),
       ('DJSH_AFSHARID_SAFFRON_ATLAS', 32, 'DJSHAfsharid_Saffron_32.dds', 1, 1),
       ('DJSH_AFSHARID_SAFFRON_ATLAS', 24, 'DJSHAfsharid_Saffron_24.dds', 1, 1);

INSERT INTO IconFontTextures (IconFontTexture, IconFontTextureFile)
VALUES ('ICON_FONT_TEXTURE_DJSH_CARPETS', 'DJSHAfsharid_CarpetsFont'),
       ('ICON_FONT_TEXTURE_DJSH_SAFFRON', 'DJSHAfsharid_SaffronFont');

INSERT INTO IconFontMapping (IconName, IconFontTexture, IconMapping)
VALUES ('ICON_RES_DJSH_CARPETS', 'ICON_FONT_TEXTURE_DJSH_CARPETS', 1),
       ('ICON_RES_DJSH_SAFFRON', 'ICON_FONT_TEXTURE_DJSH_SAFFRON', 1);
--==========================================================================================================================	
--==========================================================================================================================	
