local module = {}
local CoreService = require(script.Parent.Parent.Core)
local BaseService
local MachinesConfig = require(game:GetService("ReplicatedStorage").Shared.Machines)


function module:Init()
    BaseService = CoreService:GetService("Base")
    task.spawn(function()
        while true do
            local availableSpawns = {}
            for i, spawn in ipairs(game.Workspace.CollectiblesSpawnPoints:GetChildren()) do
                if spawn.isTaken.Value == false then
                    table.insert(availableSpawns, spawn)
                end
            end
            if #availableSpawns > 0 then
                local spawn = availableSpawns[math.random(1, #availableSpawns)]
                local machineName = BaseService.Util:getRandomMachine()
                local collectible = MachinesConfig[machineName].model:Clone()
                if not collectible then return end
                collectible.Parent = game.Workspace.Collectibles
                collectible:PivotTo(spawn:GetPivot())
                spawn.isTaken.Value = true

                local proximity = Instance.new("ProximityPrompt")
                proximity.ActionText = "Click To Collect"
                proximity.HoldDuration = 1
                proximity.RequiresLineOfSight = false
                proximity.Parent = collectible
                proximity.Triggered:Connect(function(player)  
                    if BaseService:givePlayerMachine(player, machineName) then
                        spawn.isTaken.Value = false
                        collectible:Destroy()
                    end
                end)
            end
            task.wait(10)
        end
    end)
end


return module