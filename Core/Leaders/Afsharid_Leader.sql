--==========================================================================================================================	
-- Leaders
--==========================================================================================================================				
INSERT INTO Leaders
(Type, Description, Civilopedia, CivilopediaTag, ArtDefineTag, VictoryCompetitiveness, WonderCompetitiveness,
 MinorCivCompetitiveness, Boldness, DiploBalance, WarmongerHate, DenounceWillingness, DoFWillingness, Loyalty,
 Neediness, Forgiveness, Chattiness, Meanness, IconAtlas, PortraitIndex)
VALUES ('LEADER_DJSH_NADER_SHAH', 'TXT_KEY_LEADER_DJSH_NADER_SHAH',
        'TXT_KEY_CIVILOPEDIA_LEADERS_DJSH_NADER_SHAH_TEXT_1',
        'TXT_KEY_CIVILOPEDIA_LEADERS_DJSH_NADER_SHAH', 'Afsharid_Scene.xml', 8,
        4, 3, 8, 5, 2, 4,
        5, 5, 5, 3, 4, 6,
        'CIV_DJSH_AFSHARID_ATLAS', 1);

--==========================================================================================================================	
-- Diplomacy_Responses
--==========================================================================================================================				
INSERT INTO Diplomacy_Responses
    (LeaderType, ResponseType, Response)
VALUES ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_FIRST_GREETING', 'TXT_KEY_LEADER_DJSH_NADER_SHAH_FIRST_GREETING%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_DEFEATED', 'TXT_KEY_LEADER_DJSH_NADER_SHAH_DEFEATED%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_LUXURY_TRADE', 'TXT_KEY_LEADER_DJSH_NADER_SHAH_LUXURY_TRADE%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_AGGRESSIVE_MILITARY_WARNING',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_AGGRESSIVE_MILITARY_WARNING%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_AGGRESSIVE_MILITARY_WARNING_BAD',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_AGGRESSIVE_MILITARY_WARNING_BAD%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_AGGRESSIVE_MILITARY_WARNING_GOOD',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_AGGRESSIVE_MILITARY_WARNING_GOOD%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_ATTACKED_BETRAYED', 'TXT_KEY_LEADER_DJSH_NADER_SHAH_ATTACKED_BETRAYED%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_ATTACKED_HOSTILE', 'TXT_KEY_LEADER_DJSH_NADER_SHAH_ATTACKED_HOSTILE%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_ATTACKED_EXCITED', 'TXT_KEY_LEADER_DJSH_NADER_SHAH_ATTACKED_EXCITED%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_ATTACKED_STRONG_EXCITED',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_ATTACKED_STRONG_EXCITED%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_ATTACKED_STRONG_HOSTILE',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_ATTACKED_STRONG_HOSTILE%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_ATTACKED_WEAK_EXCITED',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_ATTACKED_WEAK_EXCITED%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_ATTACKED_WEAK_HOSTILE',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_ATTACKED_WEAK_HOSTILE%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_COOP_WAR_REQUEST', 'TXT_KEY_LEADER_DJSH_NADER_SHAH_COOP_WAR_REQUEST%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_GREETING_HOSTILE_HELLO',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_GREETING_HOSTILE_HELLO%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_GREETING_NEUTRAL_HELLO',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_GREETING_NEUTRAL_HELLO%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_GREETING_POLITE_HELLO',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_GREETING_POLITE_HELLO%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_GREETING_REPEAT', 'TXT_KEY_LEADER_DJSH_NADER_SHAH_GREETING_REPEAT%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_GREETING_REPEAT_TOO_MUCH',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_GREETING_REPEAT_TOO_MUCH%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_GREETING_HOSTILE_REPEAT',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_GREETING_HOSTILE_REPEAT%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_REPEAT_NO', 'TXT_KEY_LEADER_DJSH_NADER_SHAH_REPEAT_NO%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_REPEAT_TRADE', 'TXT_KEY_LEADER_DJSH_NADER_SHAH_REPEAT_TRADE%'),
       ('LEADER_DJSH_NADER_SHAH', 'RESPONSE_REPEAT_TRADE_TOO_MUCH',
        'TXT_KEY_LEADER_DJSH_NADER_SHAH_REPEAT_TRADE_TOO_MUCH%');

--==========================================================================================================================	
-- Traits
--==========================================================================================================================				
INSERT INTO Traits
    (Type, Description, ShortDescription)
VALUES ('TRAIT_DJSH_AFSHARID', 'TXT_KEY_TRAIT_DJSH_AFSHARID', 'TXT_KEY_TRAIT_DJSH_AFSHARID_SHORT');

--==========================================================================================================================	
-- Leader_Traits
--==========================================================================================================================				
INSERT INTO Leader_Traits
    (LeaderType, TraitType)
VALUES ('LEADER_DJSH_NADER_SHAH', 'TRAIT_DJSH_AFSHARID');

--==========================================================================================================================	
-- Leader_MajorCivApproachBiases
--==========================================================================================================================				
INSERT INTO Leader_MajorCivApproachBiases
    (LeaderType, MajorCivApproachType, Bias)
VALUES ('LEADER_DJSH_NADER_SHAH', 'MAJOR_CIV_APPROACH_WAR', 7),
       ('LEADER_DJSH_NADER_SHAH', 'MAJOR_CIV_APPROACH_HOSTILE', 5),
       ('LEADER_DJSH_NADER_SHAH', 'MAJOR_CIV_APPROACH_DECEPTIVE', 5),
       ('LEADER_DJSH_NADER_SHAH', 'MAJOR_CIV_APPROACH_GUARDED', 4),
       ('LEADER_DJSH_NADER_SHAH', 'MAJOR_CIV_APPROACH_AFRAID', 1),
       ('LEADER_DJSH_NADER_SHAH', 'MAJOR_CIV_APPROACH_FRIENDLY', 4),
       ('LEADER_DJSH_NADER_SHAH', 'MAJOR_CIV_APPROACH_NEUTRAL', 5);

--==========================================================================================================================	
-- Leader_MajorCivApproachBiases
--==========================================================================================================================							
INSERT INTO Leader_MinorCivApproachBiases
    (LeaderType, MinorCivApproachType, Bias)
VALUES ('LEADER_DJSH_NADER_SHAH', 'MINOR_CIV_APPROACH_IGNORE', 5),
       ('LEADER_DJSH_NADER_SHAH', 'MINOR_CIV_APPROACH_FRIENDLY', 4),
       ('LEADER_DJSH_NADER_SHAH', 'MINOR_CIV_APPROACH_PROTECTIVE', 3),
       ('LEADER_DJSH_NADER_SHAH', 'MINOR_CIV_APPROACH_CONQUEST', 6),
       ('LEADER_DJSH_NADER_SHAH', 'MINOR_CIV_APPROACH_BULLY', 6);

--==========================================================================================================================	
-- Leader_Flavors
--==========================================================================================================================	
INSERT INTO Leader_Flavors
    (LeaderType, FlavorType, Flavor)
VALUES ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_OFFENSE', 8),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_DEFENSE', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_CITY_DEFENSE', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_MILITARY_TRAINING', 8),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_RECON', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_RANGED', 6),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_MOBILE', 7),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_NAVAL', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_NAVAL_RECON', 4),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_NAVAL_GROWTH', 4),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_NAVAL_TILE_IMPROVEMENT', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_AIR', 3),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_EXPANSION', 7),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_GROWTH', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_TILE_IMPROVEMENT', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_INFRASTRUCTURE', 6),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_PRODUCTION', 7),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_GOLD', 8),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_SCIENCE', 6),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_CULTURE', 4),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_HAPPINESS', 6),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_GREAT_PEOPLE', 6),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_WONDER', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_RELIGION', 6),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_DIPLOMACY', 6),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_SPACESHIP', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_WATER_CONNECTION', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_NUKE', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_USE_NUKE', 3),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_ESPIONAGE', 6),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_AIRLIFT', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_I_TRADE_DESTINATION', 6),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_I_TRADE_ORIGIN', 6),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_I_SEA_TRADE_ROUTE', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_I_LAND_TRADE_ROUTE', 5),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_ARCHAEOLOGY', 6),
       ('LEADER_DJSH_NADER_SHAH', 'FLAVOR_AIR_CARRIER', 6);
--==========================================================================================================================