-- Afsharid Functions
-- Author: DJSHenninger
-- DateCreated: 3/2/2015 7:36:12 PM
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
--------------------------------------------------------------------------------------------------------------------------
-- JFD_IsUsingExCE
--------------------------------------------------------------------------------------------------------------------------
function JFD_IsUsingExCE()
	local eXCEID = "6676902b-b907-45f1-8db5-32dcb2135eee"
	local isUsingExCE = false
	
	for _, mod in pairs(Modding.GetActivatedMods()) do
	  if (mod.ID == eXCEID) then
	    isUsingExCE = true
	    break
	  end
	end

	return isUsingExCE
end
--------------------------------------------------------------
-- Afsharid Production from Kills (mostly from JFD's Iceland)
--------------------------------------------------------------
function DJSH_AfsharidProductionKills(killerID, killedID, killedUnitType)
	local player = Players[killerID]
	if (player:GetCivilizationType() == GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"] and player:IsAlive()) then
		local unitCombatClass = GameInfo.Units[killedUnitType].CombatClass
		if (unitCombatClass == "UNITCOMBAT_GUN" or unitCombatClass == "UNITCOMBAT_MOUNTED" or unitCombatClass == "UNITCOMBAT_SIEGE" or unitCombatClass == "UNITCOMBAT_ARCHER" or unitCombatClass == "UNITCOMBAT_ARMOR" or unitCombatClass == "UNITCOMBAT_RECON" or unitCombatClass == "UNITCOMBAT_MELEE") then	
			local reward = math.floor(GameInfo.Units[killedUnitType].Combat * 0.50)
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
function DJSH_JazayerchiFlanking(playerID)
	local player = Players[playerID]
	local jazayerchiNearby = false
	local jazayerchiPromotionID = GameInfoTypes["PROMOTION_DJSH_AFSHARID_JAZAYERCHI_2"]
	for unit in player:Units() do
		if unit:GetUnitCombatType() == GameInfoTypes["UNITCOMBAT_MOUNTED"] and not unit:IsEmbarked() then
			for jazayerchi in player:Units() do
				if jazayerchi:IsHasPromotion(GameInfoTypes["PROMOTION_DJSH_AFSHARID_JAZAYERCHI"]) then
					if Map.PlotDistance(unit:GetX(), unit:GetY(), jazayerchi:GetX(), jazayerchi:GetY()) < 3 then
						jazayerchiNearby = true
					end
				end
			end

			if jazayerchiNearby then
				if not unit:IsHasPromotion(jazayerchiPromotionID) then
					unit:SetHasPromotion(jazayerchiPromotionID, true)
				end
			else
				if unit:IsHasPromotion(jazayerchiPromotionID) then
					unit:SetHasPromotion(jazayerchiPromotionID, false)
				end
			end
		else
			if unit:IsHasPromotion(jazayerchiPromotionID) then
				unit:SetHasPromotion(jazayerchiPromotionID, false)
			end
		end
	end
end

if isDJSHAfsharidCivActive then
	GameEvents.UnitSetXY.Add(DJSH_JazayerchiFlanking) 
end
--------------------------------------------------------------
-- Afsharid Random Luxury on City capture 
-------------------------------------------------------------- 
local isUsingExCE = JFD_IsUsingExCE()

function DJSH_AfsharidRandomLuxury(oldOwnerID, isCapital, iX, iY, newOwnerID, iPop, bConquest)
	local player = Players[newOwnerID]
	local city = Map.GetPlot(iX, iY):GetPlotCity()
	local iPreviousOwner = city:GetPreviousOwner()
	if player:GetCivilizationType() == GameInfoTypes["CIVILIZATION_DJSH_AFSHARID"] then
		if oldOwnerID ~= newOwnerID then
			if oldOwnerID == iPreviousOwner then
				if JFD_GetRandom(1,100) <= 33 then
					local random = Map.Rand(11, "Random Afsharid Luxuries Lua")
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
					elseif random == 7 then
						if (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"]) < 1) then
							if isUsingExCE then
								city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"], 1)
								if player:IsHuman() then
									Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_JFD_SAFFRON] [COLOR_POSITIVE_TEXT]Saffron[ENDCOLOR] in the City! It is now ours!"))
								end
							else
								city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"], 1)
								if player:IsHuman() then
									Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_SAFFRON] [COLOR_POSITIVE_TEXT]Saffron[ENDCOLOR] in the City! It is now ours!"))
								end
							end
						end
					elseif random == 8 then
						if (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"]) < 1) then
							if isUsingExCE then
								city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"], 1)
								if player:IsHuman() then
									Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_JFD_SAFFRON] [COLOR_POSITIVE_TEXT]Saffron[ENDCOLOR] in the City! It is now ours!"))
								end
							else
								city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"], 1)
								if player:IsHuman() then
									Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_SAFFRON] [COLOR_POSITIVE_TEXT]Saffron[ENDCOLOR] in the City! It is now ours!"))
								end
							end
						end
					elseif random == 9 then
						if (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"]) < 1) then
							if isUsingExCE then
								city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"], 1)
								if player:IsHuman() then
									Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_JFD_SAFFRON] [COLOR_POSITIVE_TEXT]Saffron[ENDCOLOR] in the City! It is now ours!"))
								end
							else
								city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"], 1)
								if player:IsHuman() then
									Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_SAFFRON] [COLOR_POSITIVE_TEXT]Saffron[ENDCOLOR] in the City! It is now ours!"))
								end
							end
						end
					elseif random == 10 then
						if (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_1"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_2"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_3"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_4"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_5"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_6"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_7"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"]) < 1) and (city:GetNumBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"]) < 1) then
							if isUsingExCE then
								city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_9"], 1)
								if player:IsHuman() then
									Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_JFD_SAFFRON] [COLOR_POSITIVE_TEXT]Saffron[ENDCOLOR] in the City! It is now ours!"))
								end
							else
								city:SetNumRealBuilding(GameInfoTypes["BUILDING_DJSH_AFSHARID_DUMMY_8"], 1)
								if player:IsHuman() then
									Events.GameplayAlertMessage(Locale.ConvertTextKey("The enemy hid some [ICON_RES_SAFFRON] [COLOR_POSITIVE_TEXT]Saffron[ENDCOLOR] in the City! It is now ours!"))
								end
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
--------------------------------------------------------------
-- Toopchi "no set up" stay on upgrade
-------------------------------------------------------------- 
function DJSH_ToopchiUpgrade(playerID)
	local player = Players[playerID]
	for unit in player:Units() do
		if unit:IsHasPromotion(GameInfoTypes["PROMOTION_DJSH_AFSHARID_TOOPCHI"]) then
			unit:SetHasPromotion(GameInfoTypes["PROMOTION_MUST_SET_UP"], false)
		end
	end
end

if isDJSHAfsharidCivActive then
	GameEvents.PlayerDoTurn.Add(DJSH_ToopchiUpgrade) 
end 