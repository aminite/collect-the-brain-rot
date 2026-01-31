local module = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local BuyMachineEvent = game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("ShopPanel"):WaitForChild("BuyMachine")
local CoreService = require(script.Parent.Parent.Core)
local MachinesConfig = require(ReplicatedStorage.Shared.Machines)
local Base
local DataStore

function module:Init()
    DataStore = CoreService:GetService("DataStore")
    Base = CoreService:GetService("Base")    
end

BuyMachineEvent.OnServerEvent:Connect(function(player, machineName)
    if DataStore:getPlayerPoints(player) < MachinesConfig[machineName].Price then
        CoreService.notifEvent:FireClient(player, "Not enough points", "red")
        return
    end
    if Base:givePlayerMachine(player, machineName) then 
        DataStore:setPlayerPoints(player, DataStore:getPlayerPoints(player) -MachinesConfig[machineName]["Price"])
        CoreService.notifEvent:FireClient(player, "Machine purchased!", "green")
    end
end)

function module:onPlayerAdded(player)
    player.CharacterAdded:Connect(function(character)
        local Humanoid = character:WaitForChild("Humanoid")
        Humanoid.WalkSpeed = 20
    end)    
end

return module