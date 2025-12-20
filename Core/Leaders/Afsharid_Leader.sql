--==========================================================================================================================	
-- Leaders
--==========================================================================================================================				
INSERT INTO Leaders
			(Type, 						Description, 							Civilopedia, 					CivilopediaTag, 				ArtDefineTag, 					VictoryCompetitiveness, WonderCompetitiveness, 	MinorCivCompetitiveness, 	Boldness, 	DiploBalance, 	WarmongerHate, 	DenounceWillingness, 	DoFWillingness, Loyalty, 	Neediness, 	Forgiveness, 	Chattiness, Meanness, 	IconAtlas, 			PortraitIndex)
VALUES		('LEADER_MC_NADER_SHAH',	'TXT_KEY_LEADER_MC_NADER_SHAH_DESC',	'TXT_KEY_LEADER_MC_NADER_SHAH',	'TXT_KEY_LEADER_MC_NADER_SHAH',	'Afsharid_Scene.xml',	7,						4,						4,							8,			7,				4,				4,						6,				5,			2,			7,				4,			4,			'MC_AFSHARIDS_ATLAS',	1);

--==========================================================================================================================	
-- Diplomacy_Responses
--==========================================================================================================================				
INSERT INTO Diplomacy_Responses
			(LeaderType,				ResponseType,				Response)
VALUES		('LEADER_MC_NADER_SHAH',	'RESPONSE_FIRST_GREETING',	'TXT_KEY_LEADER_MC_NADER_SHAH_FIRSTGREETING_%'),
			('LEADER_MC_NADER_SHAH',	'RESPONSE_DEFEATED',		'TXT_KEY_LEADER_MC_NADER_SHAH_DEFEATED_%'),
			('LEADER_MC_NADER_SHAH',	'RESPONSE_ATTACKED',		'TXT_KEY_LEADER_MC_NADER_SHAH_ATTACKED_%'),
			('LEADER_MC_NADER_SHAH',	'RESPONSE_DOW_GENERIC',		'TXT_KEY_LEADER_MC_NADER_SHAH_DOW_%');
			
--==========================================================================================================================	
-- Traits
--==========================================================================================================================				
INSERT INTO Traits
			(Type,							Description,						ShortDescription)
VALUES		('TRAIT_MC_SWORD_OF_PERSIA',	'TXT_KEY_TRAIT_MC_SWORD_OF_PERSIA',	'TXT_KEY_TRAIT_MC_SWORD_OF_PERSIA_SHORT');

--==========================================================================================================================	
-- Leader_Traits
--==========================================================================================================================				
INSERT INTO Leader_Traits
			(LeaderType,				TraitType)
VALUES		('LEADER_MC_NADER_SHAH',	'TRAIT_MC_SWORD_OF_PERSIA');

--==========================================================================================================================	
-- Leader_MajorCivApproachBiases
--==========================================================================================================================				
INSERT INTO Leader_MajorCivApproachBiases 
			(LeaderType, 				MajorCivApproachType, 				Bias)
VALUES		('LEADER_MC_NADER_SHAH', 	'MAJOR_CIV_APPROACH_WAR', 			7),
			('LEADER_MC_NADER_SHAH', 	'MAJOR_CIV_APPROACH_HOSTILE', 		4),
			('LEADER_MC_NADER_SHAH', 	'MAJOR_CIV_APPROACH_DECEPTIVE', 	5),
			('LEADER_MC_NADER_SHAH', 	'MAJOR_CIV_APPROACH_GUARDED', 		6),
			('LEADER_MC_NADER_SHAH', 	'MAJOR_CIV_APPROACH_AFRAID', 		2),
			('LEADER_MC_NADER_SHAH', 	'MAJOR_CIV_APPROACH_FRIENDLY', 		4),
			('LEADER_MC_NADER_SHAH', 	'MAJOR_CIV_APPROACH_NEUTRAL', 		5);

--==========================================================================================================================	
-- Leader_MajorCivApproachBiases
--==========================================================================================================================							
INSERT INTO Leader_MinorCivApproachBiases 
			(LeaderType, 				MinorCivApproachType, 				Bias)
VALUES		('LEADER_MC_NADER_SHAH', 	'MINOR_CIV_APPROACH_IGNORE', 		6),
			('LEADER_MC_NADER_SHAH', 	'MINOR_CIV_APPROACH_FRIENDLY', 		5),
			('LEADER_MC_NADER_SHAH', 	'MINOR_CIV_APPROACH_PROTECTIVE', 	4),
			('LEADER_MC_NADER_SHAH', 	'MINOR_CIV_APPROACH_CONQUEST', 		5),
			('LEADER_MC_NADER_SHAH', 	'MINOR_CIV_APPROACH_BULLY', 		3);

--==========================================================================================================================	
-- Leader_Flavors
--==========================================================================================================================	
INSERT INTO Leader_Flavors 
			(LeaderType, 				FlavorType, 						Flavor)
VALUES		('LEADER_MC_NADER_SHAH', 	'FLAVOR_OFFENSE', 					9),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_DEFENSE', 					7),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_CITY_DEFENSE', 				5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_MILITARY_TRAINING', 		8),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_RECON', 					6),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_RANGED', 					5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_MOBILE', 					7),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_NAVAL', 					6),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_NAVAL_RECON', 				3),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_NAVAL_GROWTH', 				4),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_NAVAL_TILE_IMPROVEMENT', 	4),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_AIR', 						7),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_EXPANSION', 				9),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_GROWTH', 					6),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_TILE_IMPROVEMENT', 			8),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_INFRASTRUCTURE', 			8),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_PRODUCTION', 				7),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_GOLD', 						7),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_SCIENCE', 					8),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_CULTURE', 					5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_HAPPINESS', 				5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_GREAT_PEOPLE', 				5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_WONDER', 					4),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_RELIGION', 					4),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_DIPLOMACY', 				5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_SPACESHIP', 				5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_WATER_CONNECTION', 			5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_NUKE', 						5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_USE_NUKE', 					3),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_ESPIONAGE', 				5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_AIRLIFT', 					5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_I_TRADE_DESTINATION', 		6),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_I_TRADE_ORIGIN', 			6),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_I_SEA_TRADE_ROUTE', 		5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_I_LAND_TRADE_ROUTE', 		5),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_ARCHAEOLOGY', 				6),
			('LEADER_MC_NADER_SHAH', 	'FLAVOR_AIR_CARRIER', 				6);
--==========================================================================================================================