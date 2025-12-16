-- Decisions
-- Author: DJSHenninger
-- DateCreated: 3/1/2015 9:15:39 AM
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
--------------------------------------------------------------------------------------------------------------------------
-- Naderi Silver Coins
--------------------------------------------------------------------------------------------------------------------------
local Decisions_DJSHNaderiSilverCoins = {}
	Decisions_DJSHNaderiSilverCoins.Name = "TXT_KEY_DECISIONS_DJSH_NADERI_SILVER_COINS"
	Decisions_DJSHNaderiSilverCoins.Desc = "TXT_KEY_DECISIONS_DJSH_NADERI_SILVER_COINS_DESC"
	HookDecisionCivilizationIcon(Decisions_DJSHNaderiSilverCoins, "CIVILIZATION_DJSH_AFSHARID")
	Decisions_DJSHNaderiSilverCoins.CanFunc = (
	function(player)
		if player:GetCivilizationType() ~= GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"] then 
		return false, false 
		end
		if load(player, "Decisions_DJSHNaderiSilverCoins") == true then
			Decisions_DJSHNaderiSilverCoins.Desc = Locale.ConvertTextKey("TXT_KEY_DECISIONS_DJSH_NADERI_SILVER_COINS_ENACTED_DESC")
			return false, false, true 
		end

		local cultureCost = math.ceil(150 * iMod)
		local goldTreasury = math.ceil(1000 * iMod)
		Decisions_DJSHNaderiSilverCoins.Desc = Locale.ConvertTextKey("TXT_KEY_DECISIONS_DJSH_NADERI_SILVER_COINS_DESC", goldTreasury, cultureCost)

		if player:GetGold() < goldTreasury 							then return true, false end
		if player:GetJONSCulture() < cultureCost 							then return true, false end
		if player:GetNumResourceAvailable(iMagistrate, false) < 2 	then return true, false end
		if player:GetCurrentEra() < GameInfoTypes["ERA_RENAISSANCE"]	then return true, false end

		return true, true
	end
	)

Decisions_DJSHNaderiSilverCoins.DoFunc = (
	function(player)
		local cultureCost = math.ceil(150 * iMod)
		player:ChangeJONSCulture(-cultureCost)
		player:ChangeNumResourceTotal(iMagistrate, -2)
		player:SetNumFreePolicies(1)
		player:SetNumFreePolicies(0)
		player:SetHasPolicy(GameInfoTypes["POLICY_DJSH_AFSHARID_NADERI_SILVER_COINS"], true)
		for city in player:Cities() do
			city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_NADERI_SILVER_COINS"], 1)
		end
		
		JFD_SendWorldEvent(player:GetID(), Locale.ConvertTextKey("TXT_KEY_WORLD_EVENT_DJSH_NADERI_SILVER_COINS")) 
		save(player, "Decisions_DJSHNaderiSilverCoins", true)
	end
	)
	
Decisions_AddCivilisationSpecific(GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"], "Decisions_DJSHNaderiSilverCoins", Decisions_DJSHNaderiSilverCoins)
--------------------------------------------------------------------------------------------------------------------------
-- Reform the Afsharid Military
--------------------------------------------------------------------------------------------------------------------------
local Decisions_DJSHreformAfsharidMilitary = {}
	Decisions_DJSHreformAfsharidMilitary.Name = "TXT_KEY_DECISIONS_DJSH_REFORM_THE_AFSHARID_MILITARY"
	Decisions_DJSHreformAfsharidMilitary.Desc = "TXT_KEY_DECISIONS_DJSH_REFORM_THE_AFSHARID_MILITARY_DESC"
	HookDecisionCivilizationIcon(Decisions_DJSHreformAfsharidMilitary, "CIVILIZATION_DJSH_AFSHARID")
	Decisions_DJSHreformAfsharidMilitary.CanFunc = (
	function(player)
		if player:GetCivilizationType() ~= GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"] then 
		return false, false 
		end
		if load(player, "Decisions_DJSHreformAfsharidMilitary") == true then
			Decisions_DJSHreformAfsharidMilitary.Desc = Locale.ConvertTextKey("TXT_KEY_DECISIONS_DJSH_REFORM_THE_AFSHARID_MILITARY_ENACTED_DESC")
			return false, false, true 
		end

		local goldCost = math.ceil(500 * iMod)
		Decisions_DJSHreformAfsharidMilitary.Desc = Locale.ConvertTextKey("TXT_KEY_DECISIONS_DJSH_REFORM_THE_AFSHARID_MILITARY_DESC", goldCost)

		if player:GetGold() < goldCost 								then return true, false end
		if player:GetNumResourceAvailable(iMagistrate, false) < 2 	then return true, false end
		if player:GetCurrentEra() < GameInfoTypes["ERA_RENAISSANCE"] 	then return true, false end
		
		return true, true
	end
	)

Decisions_DJSHreformAfsharidMilitary.DoFunc = (
	function(player)
		local goldCost = math.ceil(500 * iMod)
		player:ChangeGold(-goldCost)
		player:ChangeNumResourceTotal(iMagistrate, -2)
		player:SetNumFreePolicies(1)
		player:SetNumFreePolicies(0)
		player:SetHasPolicy(GameInfoTypes["POLICY_DJSH_AFSHARID_REFORM_MILITARY"], true)
		player:GetCapitalCity():SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_REFORM_MILITARY"], 1)
		JFD_SendWorldEvent(player:GetID(), Locale.ConvertTextKey("TXT_KEY_WORLD_EVENT_DJSH_REFORM_THE_AFSHARID_MILITARY")) 
		save(player, "Decisions_DJSHreformAfsharidMilitary", true)
	end
	)
	
Decisions_AddCivilisationSpecific(GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"], "Decisions_DJSHreformAfsharidMilitary", Decisions_DJSHreformAfsharidMilitary)