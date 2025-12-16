-- Lua Script1
-- Author: Gebruiker
-- DateCreated: 3/1/2015 9:13:53 PM
--------------------------------------------------------------
-- JFD_GetRandom
--------------------------------------------------------------------------------------------------------------------------
function JFD_GetRandom(lower, upper)
    return Game.Rand((upper + 1) - lower, "") + lower
end
------------------------------------------------------------------------------------------------------------------------
-- JFD_SendWorldEvent
------------------------------------------------------------------------------------------------------------------------
function JFD_SendWorldEvent(playerID, description)
	local player = Players[playerID]
	local playerTeam = Teams[player:GetTeam()]
	local activePlayer = Players[Game.GetActivePlayer()]
	if not (player:IsHuman()) and playerTeam:IsHasMet(activePlayer:GetTeam()) then
		Players[Game.GetActivePlayer()]:AddNotification(NotificationTypes["NOTIFICATION_DIPLOMACY_DECLARATION"], description, "[COLOR_POSITIVE_TEXT]World Events[ENDCOLOR]", -1, -1)
	end
end 
--=======================================================================================================================
-- Civ Specific Events
--=======================================================================================================================
--------------------------------------------------------------------------------------------------------------------------
--  Shahsevan's Support
--------------------------------------------------------------------------------------------------------------------------
local Event_DJSHShahsevanSupport = {}
	Event_DJSHShahsevanSupport.Name = "TXT_KEY_EVENT_DJSH_SHAHSEVAN_SUPPORT"
	Event_DJSHShahsevanSupport.Desc = "TXT_KEY_EVENT_DJSH_SHAHSEVAN_SUPPORT_DESC"
	Event_DJSHShahsevanSupport.Weight = 10
	Event_DJSHShahsevanSupport.CanFunc = (
		function(player)			
			if load(player, "Event_DJSHShahsevanSupport") == true then return false end
			if player:GetCivilizationType() ~= GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"] 	then return false end
			if player:GetCurrentEra() ~= GameInfoTypes["ERA_RENAISSANCE"]	then return false end
			return true
		end
		)
	Event_DJSHShahsevanSupport.Outcomes = {}
	--=========================================================
	-- Outcome 1
	--=========================================================
	Event_DJSHShahsevanSupport.Outcomes[1] = {}
	Event_DJSHShahsevanSupport.Outcomes[1].Name = "TXT_KEY_EVENT_DJSH_SHAHSEVAN_SUPPORT_OUTCOME_1"
	Event_DJSHShahsevanSupport.Outcomes[1].Desc = "TXT_KEY_EVENT_DJSH_SHAHSEVAN_SUPPORT_OUTCOME_RESULT_1"
	Event_DJSHShahsevanSupport.Outcomes[1].CanFunc = (
		function(player)		
			Event_DJSHShahsevanSupport.Outcomes[1].Desc = Locale.ConvertTextKey("TXT_KEY_EVENT_DJSH_SHAHSEVAN_SUPPORT_OUTCOME_RESULT_1")
			return true
		end
		)
	Event_DJSHShahsevanSupport.Outcomes[1].DoFunc = (
		function(player) 
			local playerID = player:GetID()
			local capitalX = player:GetCapitalCity():GetX()
			local capitalY = player:GetCapitalCity():GetY()
			local plotX = capitalX + JFD_GetRandom(1,3)
			local plotY = capitalY + JFD_GetRandom(1,3)
			player:InitUnit(GameInfoTypes["UNIT_DJSH_SHAHSEVAN_LANCER"], capitalX, capitalY)
			player:InitUnit(GameInfoTypes["UNIT_DJSH_SHAHSEVAN_LANCER"], capitalX, capitalY)

			JFD_SendNotification(playerID, "NOTIFICATION_GENERIC", Locale.ConvertTextKey("TXT_KEY_DJSH_SHAHSEVAN_SUPPORT_OUTCOME_RESULT_1_NOTIFICATION"), Locale.ConvertTextKey("TXT_KEY_EVENT_DJSH_SHAHSEVAN_SUPPORT"))
			JFD_SendWorldEvent(playerID, Locale.ConvertTextKey("TXT_KEY_WORLD_EVENT_DJSH_SHAHSEVAN_SUPPORT")) 
			save(player, "Event_DJSHShahsevanSupport", true)
		end)

Events_AddCivilisationSpecific(GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"], "Event_DJSHShahsevanSupport", Event_DJSHShahsevanSupport, true)
--------------------------------------------------------------------------------------------------------------------------
--  Expressions of the chief Mullah
--------------------------------------------------------------------------------------------------------------------------
local Event_DJSHexpressionsMullah = {}
	Event_DJSHexpressionsMullah.Name = "TXT_KEY_EVENT_DJSH_EXPRESSIONS_MULLAH"
	Event_DJSHexpressionsMullah.Desc = "TXT_KEY_EVENT_DJSH_EXPRESSIONS_MULLAH_DESC"
	Event_DJSHexpressionsMullah.Weight = 10
	Event_DJSHexpressionsMullah.CanFunc = (
		function(player)			
			if player:GetCivilizationType() ~= GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"] then return false end
			if player:GetCurrentEra() ~= GameInfoTypes["ERA_RENAISSANCE"] 	then return false end
			return true
		end
		)
	Event_DJSHexpressionsMullah.Outcomes = {}
	--=========================================================
	-- Outcome 1
	--=========================================================
	Event_DJSHexpressionsMullah.Outcomes[1] = {}
	Event_DJSHexpressionsMullah.Outcomes[1].Name = "TXT_KEY_EVENT_DJSH_EXPRESSIONS_MULLAH_OUTCOME_1"
	Event_DJSHexpressionsMullah.Outcomes[1].Desc = "TXT_KEY_EVENT_DJSH_EXPRESSIONS_MULLAH_OUTCOME_RESULT_1"
	Event_DJSHexpressionsMullah.Outcomes[1].CanFunc = (
		function(player)			
			local goldCost = math.ceil(50 * iMod)
			local productionReward = math.ceil(player:GetNumCities() * 15 * iMod)
			if player:GetGold() < goldCost then return false end

			Event_DJSHexpressionsMullah.Outcomes[1].Desc = Locale.ConvertTextKey("TXT_KEY_EVENT_DJSH_EXPRESSIONS_MULLAH_OUTCOME_RESULT_1", goldCost, productionReward)
			return true
		end
		)
	Event_DJSHexpressionsMullah.Outcomes[1].DoFunc = (
		function(player) 
			local playerID = player:GetID()
			local goldCost = math.ceil(50 * iMod)
			local productionReward = math.ceil(player:GetNumCities() * 15 * iMod)
			player:ChangeGold(-goldCost)
			player:GetCapitalCity():ChangeProduction(productionReward)
			JFD_SendNotification(playerID, "NOTIFICATION_GENERIC", Locale.ConvertTextKey("TXT_KEY_DJSH_EXPRESSIONS_MULLAH_OUTCOME_RESULT_1_NOTIFICATION"), Locale.ConvertTextKey(Event_DJSHexpressionsMullah.Name))
			JFD_SendWorldEvent(playerID, Locale.ConvertTextKey("TXT_KEY_WORLD_EVENT_DJSH_EXPRESSIONS_MULLAH")) 
		end)
	--=========================================================
	-- Outcome 2
	--=========================================================
	Event_DJSHexpressionsMullah.Outcomes[2] = {}
	Event_DJSHexpressionsMullah.Outcomes[2].Name = "TXT_KEY_EVENT_DJSH_EXPRESSIONS_MULLAH_OUTCOME_2"
	Event_DJSHexpressionsMullah.Outcomes[2].Desc = "TXT_KEY_EVENT_DJSH_EXPRESSIONS_MULLAH_OUTCOME_RESULT_2"
	Event_DJSHexpressionsMullah.Outcomes[2].CanFunc = (
		function(player)			
			local faithCost = math.ceil(30 * iMod)
			local productionReward = math.ceil(player:GetNumCities() * 15 * iMod)
			if player:GetFaith() < faithCost then return false end
			
			Event_DJSHexpressionsMullah.Outcomes[2].Desc = Locale.ConvertTextKey("TXT_KEY_EVENT_DJSH_EXPRESSIONS_MULLAH_OUTCOME_RESULT_2", faithCost, productionReward)
			return true
		end
		)
	Event_DJSHexpressionsMullah.Outcomes[2].DoFunc = (
		function(player) 
			local playerID = player:GetID()
			local faithCost = math.ceil(30 * iMod)
			local productionReward = math.ceil(player:GetNumCities() * 15 * iMod)
			player:ChangeFaith(-faithCost)
			player:GetCapitalCity():ChangeProduction(productionReward)
			JFD_SendNotification(playerID, "NOTIFICATION_GENERIC", Locale.ConvertTextKey("TXT_KEY_DJSH_EXPRESSIONS_MULLAH_OUTCOME_RESULT_2_NOTIFICATION"), Locale.ConvertTextKey(Event_DJSHexpressionsMullah.Name))
			JFD_SendWorldEvent(playerID, Locale.ConvertTextKey("TXT_KEY_WORLD_EVENT_DJSH_EXPRESSIONS_MULLAH")) 
		end)
	
Events_AddCivilisationSpecific(GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"], "Event_DJSHexpressionsMullah", Event_DJSHexpressionsMullah)