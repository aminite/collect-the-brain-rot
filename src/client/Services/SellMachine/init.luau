local ReplicatedStorage = game:GetService("ReplicatedStorage")
local module = {}
local CreateProximityPromptEvent = ReplicatedStorage.Events.SellMachine.CreateProximityPrompt
local SellMachineEvent = ReplicatedStorage.Events.SellMachine.SellMachine
local MachinesConfig = require(ReplicatedStorage.Shared.Machines)

CreateProximityPromptEvent.onClientEvent:Connect(function(machineInstance, index)
    local proximityPrompt = Instance.new("ProximityPrompt")
    proximityPrompt.ActionText = "Sell For: $"..tostring(math.round(MachinesConfig[machineInstance.Name]["Price"]/10))
    proximityPrompt.Parent = machineInstance
    proximityPrompt.ObjectText = machineInstance.Name
    proximityPrompt.HoldDuration = 2

    proximityPrompt.Triggered:Connect(function(player)
        SellMachineEvent:FireServer(machineInstance, index)
    end)
end)

return module