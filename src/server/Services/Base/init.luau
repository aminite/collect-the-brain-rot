local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local module = {}
local CoreService = require(script.Parent.Parent.Core)
local DataStore
local MachinesConfig = require(ReplicatedStorage.Shared.Machines)
local RarityColorsConfig = require(ReplicatedStorage.Shared.RarityColors)
local CreateProximityPromptEvent = ReplicatedStorage.Events.SellMachine.CreateProximityPrompt
local SellMachineEvent = ReplicatedStorage.Events.SellMachine.SellMachine
local Gamepass
module.Util = require(script.util)
module.PlayersThreads = {}

function module:Init()
    Gamepass = CoreService:GetService("Gamepass")
    DataStore = CoreService:GetService("DataStore")
    print("[Base] Loaded")
end

function module:addMachineToPlayerBase(player, type, forceBuy)
    local slot = module:getPlayerClearBaseSlot(player)
    if not slot then
        CoreService.notifEvent:FireClient(player, "No Free Slot Found To Store Your "..type.." Please clear a slot and reconnect", "red")
        if forceBuy then
            DataStore:addMachineToCache(player, type)
        end
        return false 
    end

    local Machine = ReplicatedStorage.Machines:FindFirstChild(type)
    if not Machine then return false end
    local MachineClone = Machine:Clone()

    MachineClone.Parent = module:getPlayerBase(player).Machines
    MachineClone:PivotTo(slot:GetPivot())
    slot.isTaken.Value = true

    local MachineBillboard = ReplicatedStorage.Billboards.MachineStats:Clone()
    MachineBillboard.Parent = MachineClone
    MachineBillboard.Adornee = MachineClone

    MachineBillboard.ExtentsOffsetWorldSpace = Vector3.new(0, MachinesConfig[type]["BillBoardYOffset"], 0)

    MachineBillboard.Machine.Text = type
    MachineBillboard.Machine.TextColor3 = MachinesConfig[type]["Color"]

    MachineBillboard.Currency.Text = "$"..MachinesConfig[type]["GeneratedCurrency"].." / 5s"

    MachineBillboard.Rarity.Text = MachinesConfig[type]["Rarity"]
    MachineBillboard.Rarity.TextColor3 = RarityColorsConfig[MachinesConfig[type]["Rarity"]]

    CreateProximityPromptEvent:FireClient(player, MachineClone, slot.Name)
    return true
end


function module:getPlayerBase(player)
    return game.Workspace.Bases:FindFirstChild(tostring(player.UserId))
end

SellMachineEvent.OnServerEvent:Connect(function(player, machineInstance, slotIndex)
    if not machineInstance or not machineInstance.Parent then return end
    local base = module:getPlayerBase(player)
    if machineInstance.Parent.Parent ~= base then return end
    local slot = base.Slots:FindFirstChild(tostring(slotIndex))
    if slot and slot.isTaken.Value == true then
        base.Slots[slotIndex].isTaken.Value = false
    else
        return
    end

    local machineType = machineInstance.Name
    local sellPrice = math.round(MachinesConfig[machineType]["Price"]/10)
    DataStore:givePlayerPoints(player, sellPrice)
    machineInstance:Destroy()
    DataStore:removeMachineFromCache(player, slotIndex)
    CoreService.notifEvent:FireClient(player, "Sold "..machineType.." for $"..sellPrice, "green")
end)

function module:givePlayerMachine(player, type, forceBuy)
    local success = module:addMachineToPlayerBase(player, type, forceBuy)
    if success then
        DataStore:addMachineToCache(player, type)
        return true
    end
    return false
end






function module:getPlayerClearBaseSlot(player)
    local base = module:getPlayerBase(player)
    if not base then return end
    for i=1, #base.Slots:GetChildren() do
        if base.Slots[tostring(i)].isTaken.Value == false then
            return base.Slots[tostring(i)]
        end
    end
    return false
end

function module:onPlayerAdded(player)
    for i , base in ipairs(workspace.Bases:getChildren()) do
        if base.Name == "clear" then
            base.Name = tostring(player.UserId)
            player.characterAdded:Connect(function(character)
                character:PivotTo(base.SpawnLocation:GetPivot())
            end)
            Gamepass:loadPlayerLockedSlots(player)
            base.BillBoardContainer.BillboardGui.Enabled = true
            base.BillBoardContainer.BillboardGui.TextLabel.Text = player.Name.."'s Base"
            module.PlayersThreads[player.UserId] = task.spawn(function()
                while task.wait(5) do
                    for _, machine in ipairs(base.Machines:GetChildren()) do
                        local config = MachinesConfig[machine.Name]
                        if config then
                            if Gamepass:playerHasDoubleMoney(player) then
                                DataStore:givePlayerPoints(player, config["GeneratedCurrency"] * 2)
                            else
                                DataStore:givePlayerPoints(player, config["GeneratedCurrency"])
                            end
                        end
                    end   
                end
            end)
            return
        end
    end
    player:Kick("No base found, please reconenct")
end

Players.PlayerRemoving:Connect(function(player)
    if module.PlayersThreads[player.UserId] then
        task.cancel(module.PlayersThreads[player.UserId])
        module.PlayersThreads[player.UserId] = nil
    end
end)

return module