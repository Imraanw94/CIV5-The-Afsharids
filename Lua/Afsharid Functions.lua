-- Afsharid Functions
-- Author: DJSHenninger
-- DateCreated: 3/2/2015 7:36:12 PM
--------------------------------------------------------------
-- Included Files
--------------------------------------------------------------
include("C15_IteratorPack_v4.lua")
--------------------------------------------------------------
-- Globals
--------------------------------------------------------------
function JFD_GetRandom(lower, upper)
    return Game.Rand((upper + 1) - lower, "") + lower
end

function JFD_IsCivilisationActive(civilisationAfsharidID)
	for iSlot = 0, GameDefines.MAX_MAJOR_CIVS-1, 1 do
		local slotStatus = PreGame.GetSlotStatus(iSlot)
		if (slotStatus == SlotStatus["SS_TAKEN"] or slotStatus == SlotStatus["SS_COMPUTER"]) then
			if PreGame.GetCivilization(iSlot) == civilisationAfsharidID then
				return true
			end
		end
	end

	return false
end

local civilisationAfsharidID = GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"]
local isDJSHAfsharidCivActive = JFD_IsCivilisationActive(civilisationAfsharidID)
--------------------------------------------------------------
-- Localized Variables
--------------------------------------------------------------
local unitJazayerchihaID = GameInfoTypes.UNIT_DJSH_JAZAYERCHI
local unitcombatMountedID = GameInfoTypes.UNITCOMBAT_MOUNTED
local promotionJazayerchihaBonusID = GameInfoTypes.PROMOTION_MC_JAZAYERCHI_BONUS
local buildingGrandTempleID = GameInfoTypes.BUILDING_DJSH_AFSHARID_GRAND_TEMPLE
--------------------------------------------------------------
-- Afsharid Production from Kills (mostly from JFD's Iceland)
--------------------------------------------------------------
function DJSH_AfsharidProductionKills(killerID, killedID, killedUnitType)
	local player = Players[killerID]
	if (player:GetCivilizationType() == GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"] and player:IsAlive()) then
		local unitCombatClass = GameInfo.Units[killedUnitType].CombatClass
		if (unitCombatClass == "UNITCOMBAT_GUN" or unitCombatClass == "UNITCOMBAT_MOUNTED" or unitCombatClass == "UNITCOMBAT_SIEGE" or unitCombatClass == "UNITCOMBAT_ARCHER" or unitCombatClass == "UNITCOMBAT_ARMOR" or unitCombatClass == "UNITCOMBAT_RECON" or unitCombatClass == "UNITCOMBAT_MELEE") then	
			local reward = math.floor(GameInfo.Units[killedUnitType].Combat * 1)
			for city in player:Cities() do
				city:ChangeProduction(reward)
			end

			if player:IsHuman() then
				Events.GameplayAlertMessage(Locale.ConvertTextKey("+{1_Num} [ICON_PRODUCTION] [COLOR_POSITIVE_TEXT]Production[ENDCOLOR] in all cities from defeating an enemy unit in battle", reward))
			end
		end
	end
end

if isDJSHAfsharidCivActive then
	GameEvents.UnitKilledInCombat.Add(DJSH_AfsharidProductionKills)
end
--------------------------------------------------------------
-- Jazayerchi Flanking Bonus
--------------------------------------------------------------
--------------------------------------------------------------
-- DJ_Afsharids_OnPlayerDoTurn
--------------------------------------------------------------
function DJ_Afsharids_OnPlayerDoTurn(playerID)
	local player = Players[playerID]
	if not player or not player:IsAlive() then return end
	if player:IsBarbarian() or player:IsMinorCiv() then return end
	local playerTeamID = player:GetTeam()
	local playerTeam = Teams[playerTeamID]
	for unit in player:Units() do
		if unit:GetUnitType() == unitJazayerchihaID then
			local hasPromotion = false
			local unitPlot = unit:GetPlot()
			for loopUnit in C15_NearbyUnitIterator(unitPlot, false) do
				local unitInfo = GameInfo.Units[loopUnit:GetUnitType()]
				if loopUnit:GetUnitCombatType() == unitcombatMountedID or
					(unitInfo and (unitInfo.IsMounted == true or unitInfo.IsMounted == 1)) then
					local otherID = loopUnit:GetOwner()
					local other = Players[otherID]
					if other and other:IsAlive() then
						local otherTeamID = other:GetTeam()
						if not playerTeam:IsAtWar(otherTeamID) and
							(otherTeamID == playerTeamID or
							 (other:IsMinorCiv() and other:IsFriends(playerID)) or
							 (not other:IsMinorCiv() and not other:IsBarbarian() and
							  (player:IsDoF(otherID) or playerTeam:IsDefensivePact(otherTeamID) or
							   playerTeam:IsVassal(otherTeamID) or Teams[otherTeamID]:IsVassal(playerTeamID)))) then
							hasPromotion = true
							break
						end
					end
				end
			end
			unit:SetHasPromotion(promotionJazayerchihaBonusID, hasPromotion)
		end
	end
end

GameEvents.PlayerDoTurn.Add(DJ_Afsharids_OnPlayerDoTurn)
--------------------------------------------------------------
-- Afsharid Random Luxury on City capture 
-------------------------------------------------------------- 

function DJSH_AfsharidRandomLuxury(oldOwnerID, isCapital, iX, iY, newOwnerID, iPop, bConquest)
	local player = Players[newOwnerID]
	local city = Map.GetPlot(iX, iY):GetPlotCity()
	local iPreviousOwner = city:GetPreviousOwner()
	if player:GetCivilizationType() == GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"] then
		if oldOwnerID ~= newOwnerID then
			if oldOwnerID == iPreviousOwner then
				if JFD_GetRandom(1,100) <= 50 then
					local random = Map.Rand(8, "Random Afsharid Luxuries Lua")
					if random == 0 then
						if (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"]) < 1) then
							city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"], 1)
							if player:IsHuman() then
								Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_GOLD] [COLOR_POSITIVE_TEXT]Gold[ENDCOLOR] in the City! It is now ours!"))
							end
						end
					elseif random == 1 then
						if (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"]) < 1) then
							city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"], 1)
							if player:IsHuman() then
								Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_SILVER] [COLOR_POSITIVE_TEXT]Silver[ENDCOLOR] in the City! It is now ours!"))
							end
						end
					elseif random == 2 then
						if (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"]) < 1) then
							city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"], 1)
							if player:IsHuman() then
								Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_COPPER] [COLOR_POSITIVE_TEXT]Copper[ENDCOLOR] in the City! It is now ours!"))
							end
						end
					elseif random == 3 then
						if (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"]) < 1) then
							city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"], 1)
							if player:IsHuman() then
								Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_GEMS] [COLOR_POSITIVE_TEXT]Gems[ENDCOLOR] in the City! It is now ours!"))
							end
						end
					elseif random == 4 then
						if (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"]) < 1) then
							city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"], 1)
							if player:IsHuman() then
								Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_PEARLS] [COLOR_POSITIVE_TEXT]Pearls[ENDCOLOR] in the City! It is now ours!"))
							end
						end
					elseif random == 5 then
						if (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"]) < 1) then
							city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"], 1)
							if player:IsHuman() then
								Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_JEWELRY] [COLOR_POSITIVE_TEXT]Jewelry[ENDCOLOR] in the City! It is now ours!"))
							end
						end
					elseif random == 6 then
						if (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"]) < 1) then
							city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"], 1)
							if player:IsHuman() then
								Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_IVORY] [COLOR_POSITIVE_TEXT]Ivory[ENDCOLOR] in the City! It is now ours!"))
							end
						end
					end
				else
					if player:IsHuman() then
						Events.GameplayAlertMessage(Locale.ConvertTextKey("The City we captured from our enemies did not contain any notable riches!"))
					end
				end
			end
		end
	end
end

if isDJSHAfsharidCivActive then
	GameEvents.CityCaptureComplete.Add(DJSH_AfsharidRandomLuxury)
end

function DJSH_AfsharidGrandTempleCapture(iOldOwner, bIsCapital, iPlotX, iPlotY, iNewOwner, iOldPop, bConquest)
	if not bConquest or not iNewOwner then return end

	local player = Players[iNewOwner]
	if not player or not player:IsAlive() then return end
	if player:GetCivilizationType() ~= civilisationAfsharidID then return end
	if not buildingGrandTempleID or player:CountNumBuildings(buildingGrandTempleID) < 1 then return end

	local population = math.max(iOldPop or 1, 1)
	local gold = 100 + 25 * population
	local culture = 50 + 15 * population
	player:ChangeGold(gold)
	player:ChangeJONSCulture(culture)

	if player:IsHuman() then
		Events.GameplayAlertMessage(Locale.ConvertTextKey(
			'TXT_KEY_DJSH_AFSHARID_GRAND_TEMPLE_CAPTURE_ALERT', gold, culture))
	end
end

if isDJSHAfsharidCivActive then
	GameEvents.CityCaptureComplete.Add(DJSH_AfsharidGrandTempleCapture)
end