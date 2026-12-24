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
local promotionJazayerchihaSecondBonusID = GameInfoTypes.PROMOTION_MC_JAZAYERCHI_BONUS_2
local buildingGrandTempleID = GameInfoTypes.BUILDING_DJSH_AFSHARID_GRAND_TEMPLE
--------------------------------------------------------------
-- Afsharid Production from Kills (mostly from JFD's Iceland)
--------------------------------------------------------------
function DJSH_AfsharidProductionKills(killerID, killedID, killedUnitType)
	local player = Players[killerID]
	if (player:GetCivilizationType() == GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"] and player:IsAlive()) then
		local unitCombatClass = GameInfo.Units[killedUnitType].CombatClass
		if (unitCombatClass == "UNITCOMBAT_GUN" or unitCombatClass == "UNITCOMBAT_MOUNTED" or unitCombatClass == "UNITCOMBAT_SIEGE" or unitCombatClass == "UNITCOMBAT_ARCHER" or unitCombatClass == "UNITCOMBAT_ARMOR" or unitCombatClass == "UNITCOMBAT_RECON" or unitCombatClass == "UNITCOMBAT_MELEE") then	
			local speed = GameInfo.GameSpeeds[Game.GetGameSpeedType()]
			local reward = math.floor(GameInfo.Units[killedUnitType].Combat * speed.InstantYieldPercent / 100)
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
-- Jazayerchi combined-arms bonus
--------------------------------------------------------------
local function DJSH_IsMounted(unit)
	local info = GameInfo.Units[unit:GetUnitType()]
	return unit:GetUnitCombatType() == unitcombatMountedID or
		(info and (info.IsMounted == true or info.IsMounted == 1))
end

local function DJSH_AreFriendly(jazayerchiOwner, mountedOwner)
	if not jazayerchiOwner or not mountedOwner or not jazayerchiOwner:IsAlive() or not mountedOwner:IsAlive() then return false end
	if jazayerchiOwner:IsBarbarian() or mountedOwner:IsBarbarian() then return false end
	local jazayerchiTeamID = jazayerchiOwner:GetTeam()
	local mountedTeamID = mountedOwner:GetTeam()
	local jazayerchiTeam = Teams[jazayerchiTeamID]
	if jazayerchiTeam:IsAtWar(mountedTeamID) then return false end
	if jazayerchiTeamID == mountedTeamID then return true end
	if mountedOwner:IsMinorCiv() then return mountedOwner:IsFriends(jazayerchiOwner:GetID()) end
	if jazayerchiOwner:IsMinorCiv() then return jazayerchiOwner:IsFriends(mountedOwner:GetID()) end
	return jazayerchiOwner:IsDoF(mountedOwner:GetID()) or
		jazayerchiTeam:IsDefensivePact(mountedTeamID) or jazayerchiTeam:IsVassal(mountedTeamID) or
		Teams[mountedTeamID]:IsVassal(jazayerchiTeamID)
end

function DJ_Afsharids_OnPlayerDoTurn(playerID)
	local player = Players[playerID]
	if not player or not player:IsAlive() or player:IsBarbarian() then return end
	for unit in player:Units() do
		local isJazayerchi = unit:GetUnitType() == unitJazayerchihaID
		if isJazayerchi or DJSH_IsMounted(unit) then
			local adjacentCount = 0
			for otherUnit in C15_NearbyUnitIterator(unit:GetPlot(), false) do
				local other = Players[otherUnit:GetOwner()]
				if isJazayerchi and DJSH_IsMounted(otherUnit) and DJSH_AreFriendly(player, other) then
					adjacentCount = adjacentCount + 1
				elseif not isJazayerchi and otherUnit:GetUnitType() == unitJazayerchihaID and DJSH_AreFriendly(other, player) then
					adjacentCount = 1
				end
				if adjacentCount >= (isJazayerchi and 2 or 1) then
					break
				end
			end
			unit:SetHasPromotion(promotionJazayerchihaBonusID, adjacentCount >= 1)
			unit:SetHasPromotion(promotionJazayerchihaSecondBonusID, isJazayerchi and adjacentCount >= 2)
		end
	end
end

GameEvents.PlayerDoTurn.Add(DJ_Afsharids_OnPlayerDoTurn)
--------------------------------------------------------------
-- Afsharid Random Luxury on City capture 
-------------------------------------------------------------- 

-- Keep this order stable so the synchronized random choice uses the same pool on every client.
local preciousLuxuryTypes = {
	"RESOURCE_GOLD", "RESOURCE_SILVER", "RESOURCE_GEMS", "RESOURCE_COPPER",
	"RESOURCE_PEARLS", "RESOURCE_JEWELRY", "RESOURCE_IVORY", "RESOURCE_MARBLE",
	"RESOURCE_PORCELAIN", "RESOURCE_SILK"
}

function DJSH_AfsharidRandomLuxury(oldOwnerID, isCapital, iX, iY, newOwnerID, iPop, bConquest)
	if not bConquest or oldOwnerID == nil or newOwnerID == nil or oldOwnerID == newOwnerID then return end

	local player = Players[newOwnerID]
	if not player or not player:IsAlive() or player:GetCivilizationType() ~= civilisationAfsharidID then return end

	local plot = Map.GetPlot(iX, iY)
	local city = plot and plot:GetPlotCity()
	if not city then
		print("Afsharid conquest reward: captured city not found")
		return
	end

	local preciousIDs, available, preferred = {}, {}, {}
	for _, resourceType in ipairs(preciousLuxuryTypes) do
		local id = GameInfoTypes[resourceType]
		if id then preciousIDs[id] = true end
	end

	-- Capture has already changed ownership, so transferred working plots only approximate
	-- the defeated player's former resources and can include previously owned plots.
	for i = 0, Map.GetNumPlots() - 1 do
		local resourcePlot = Map.GetPlotByIndex(i)
		local id = resourcePlot:GetResourceType()
		if preciousIDs[id] then
			available[id] = true
			local owner = resourcePlot:GetOwner()
			if owner == oldOwnerID then
				preferred[id] = true
			elseif owner == newOwnerID then
				local workingCity = resourcePlot:GetWorkingCity()
				if workingCity and workingCity:GetOwner() == newOwnerID and workingCity:GetID() == city:GetID() then
					preferred[id] = true
				end
			end
		end
	end

	-- Include resources supplied to living civilizations and city-states, not just map tiles.
	for i = 0, GameDefines.MAX_CIV_PLAYERS - 1 do
		local other = Players[i]
		if other and other:IsAlive() then
			for id in pairs(preciousIDs) do
				if other:GetNumResourceTotal(id, true) > 0 then
					available[id] = true
					if i == oldOwnerID then preferred[id] = true end
				end
			end
		end
	end

	-- Also consider resource-producing buildings that survived in the captured city.
	for row in GameInfo.Building_ResourceQuantity() do
		local id = GameInfoTypes[row.ResourceType]
		local buildingID = GameInfoTypes[row.BuildingType]
		if preciousIDs[id] and buildingID and row.Quantity > 0 and city:GetNumBuilding(buildingID) > 0 then
			available[id] = true
			preferred[id] = true
		end
	end

	-- Prefer the defeated player's candidates; otherwise use all available precious luxuries.
	local pool, fallback = {}, {}
	for _, resourceType in ipairs(preciousLuxuryTypes) do
		local id = GameInfoTypes[resourceType]
		if id and available[id] then
			fallback[#fallback + 1] = id
			if preferred[id] then pool[#pool + 1] = id end
		end
	end
	if #pool == 0 then pool = fallback end
	-- Jewelry is the fallback even when it has no existing source in the world.
	local resourceID = #pool > 0 and pool[Game.Rand(#pool, "Afsharid precious luxury") + 1]
		or GameInfoTypes.RESOURCE_JEWELRY
	if not resourceID then
		print("Afsharid conquest reward: Jewelry resource is missing")
		return
	end

	local resource = GameInfo.Resources[resourceID]
	if not resource then
		print("Afsharid conquest reward: selected resource is missing")
		return
	end
	-- Grant directly to the player, so losing or razing the captured city does not remove it.
	player:ChangeNumResourceTotal(resourceID, 1)
	if player:IsHuman() then
		Events.GameplayAlertMessage(Locale.ConvertTextKey(
			"TXT_KEY_DJSH_AFSHARID_LUXURY_CAPTURE_ALERT",
			resource.IconString, Locale.ConvertTextKey(resource.Description)))
	end
end

if isDJSHAfsharidCivActive then
	GameEvents.CityCaptureComplete.Add(DJSH_AfsharidRandomLuxury)
end

-- The Grand Temple reward is separate from the luxury roll and scales with captured population.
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