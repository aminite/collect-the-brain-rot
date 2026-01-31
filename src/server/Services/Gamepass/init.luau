local module = {}
local CoreService = require(script.Parent.Parent.Core)
local Gamepasses = require(game.ReplicatedStorage.Shared.Gamepasses)
local GamepassService = game:GetService("GamePassService")
local MarketplaceService = game:GetService("MarketplaceService")
local PlayersDoubleMoney = {}
local Players = game:GetService("Players")
local Base

function module:Init()
    Base = CoreService:GetService("Base")
    print("[Gamepass] Loaded")
end

function module:loadPlayerLockedSlots(player)
    local hasGamepass = GamepassService:PlayerHasPass(player, Gamepasses["+3Slots"])
    if hasGamepass then
        local PlayerBase = workspace.Bases:FindFirstChild(tostring(player.UserId))
        if PlayerBase then
            for i, slot in ipairs(PlayerBase.LockedSlots:GetChildren()) do
                slot.Parent = PlayerBase.Slots
                slot.Color = Color3.fromRGB(0, 255, 0) -- Change color to indicate unlocked
            end
        end
    end
end

Players.PlayerRemoving:Connect(function(player)
    PlayersDoubleMoney[player] = nil
end)

Players.PlayerAdded:Connect(function(player)
    local hasGamepass = GamepassService:PlayerHasPass(player, Gamepasses["2x$"])
    if hasGamepass then
        PlayersDoubleMoney[player] = true
    end
end)

MarketplaceService.ProcessReceipt = function(receiptInfo)
	local player = Players:GetPlayerByUserId(receiptInfo.PlayerId)
	if not player then
		-- Player left, Roblox will retry later
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	if receiptInfo.ProductId == Gamepasses["SpecialPack"] then
        Base:givePlayerMachine(player, "Dragon Cannelloni", true)
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end

	return Enum.ProductPurchaseDecision.NotProcessedYet
end

function module:playerHasDoubleMoney(player)
    return PlayersDoubleMoney[player] == true
end

return module