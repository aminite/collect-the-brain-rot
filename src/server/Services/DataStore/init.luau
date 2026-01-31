local DataStoreService = game:GetService("DataStoreService")
local PlayerDataStore = DataStoreService:GetDataStore("PlayerDataStore")
local Players = game:GetService("Players")
local module = {}
local CoreService = require(script.Parent.Parent.Core)
local Base
module.PlayerCache = {}

function module:Init()
    Base = CoreService:GetService("Base")
    CoreService:GetService("Leaderstats"):registerLeaderstat("Cash", "IntValue")
end

function module:setPlayerPoints(player, amount)
    if not module.PlayerCache[player.UserId] then return end
    module.PlayerCache[player.UserId].Points = amount
    CoreService:GetService("Leaderstats"):setPlayerStatValue(player, "Cash", amount)
end

function module:givePlayerPoints(player, amount)
    if not module.PlayerCache[player.UserId] then return end
    module.PlayerCache[player.UserId].Points = module.PlayerCache[player.UserId].Points + amount
    CoreService:GetService("Leaderstats"):setPlayerStatValue(player, "Cash", module.PlayerCache[player.UserId].Points)
end

function module:getPlayerPoints(player)
    if not module.PlayerCache[player.UserId] then return end
    return module.PlayerCache[player.UserId].Points
end

function module:addMachineToCache(player, name)
    if not module.PlayerCache[player.UserId] then return end
    table.insert(module.PlayerCache[player.UserId].Machines, name)
end

function module:removeMachineFromCache(player, index)
    if not module.PlayerCache[player.UserId] then return end
    print(index)
    print(module.PlayerCache[player.UserId].Machines)
    table.remove(module.PlayerCache[player.UserId].Machines, index)
end

Players.PlayerAdded:Connect(function(player)
    CoreService:GetService("Util"):onPlayerAdded(player)
    CoreService:GetService("Base"):onPlayerAdded(player)
    CoreService:GetService("Leaderstats"):onPlayerAdded(player)

    local success, data = pcall(function()
        return PlayerDataStore:GetAsync(player.UserId)
    end)
    if success and data then
        module.PlayerCache[player.UserId] =  data
    else
        module.PlayerCache[player.UserId] =  {
            Points = 0,
            Machines = {}
        }
    end
    CoreService:GetService("Leaderstats"):setPlayerStatValue(player, "Cash", module.PlayerCache[player.UserId].Points)
    for i, machine in ipairs( module.PlayerCache[player.UserId].Machines) do
        Base:addMachineToPlayerBase(player, machine)
    end
end)

local function savePlayerData(player)
    local data = module.PlayerCache[player.UserId]
    if not data then return end

    local success, err = pcall(function()
        print("Saving")
        PlayerDataStore:SetAsync(player.UserId, data)
    end)

    if success then
        module.PlayerCache[player.UserId] = nil
    else
        warn("Failed to save player data for "..player.Name..": "..err)
    end
end


Players.PlayerRemoving:Connect(function(player)
    savePlayerData(player)
end)

game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        savePlayerData(player)
    end
end)

return module