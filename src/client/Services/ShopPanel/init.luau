local module = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local OpenPanelEvent = ReplicatedStorage:WaitForChild("Events").ShopPanel:WaitForChild("OpenPanel")
local localPlayer = game:GetService("Players").LocalPlayer
local ShopPanel = localPlayer:WaitForChild("PlayerGui").Panels.Shop
local ShopItemTemplate = ReplicatedStorage:WaitForChild("GuiTemplates"):WaitForChild("ShopItemTemplate")
local MachinesConfig = require(ReplicatedStorage.Shared.Machines)
local RarityColors = require(ReplicatedStorage.Shared.RarityColors)
local MachinesOrder = require(ReplicatedStorage.Shared.MachinesSort)
local ViewPortFrame = ShopPanel:WaitForChild("ViewportFrame")

module.Init = function()

end

OpenPanelEvent.Event:Connect(function()
                local ViewPortMachine = ViewPortFrame:FindFirstChild("ViewportMachine")
            if ViewPortMachine then
                ViewPortMachine:Destroy()
            end
    ShopPanel.Visible = not ShopPanel.Visible
    for i, child in pairs(ShopPanel.MainFrame:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    for i, machineName in ipairs(MachinesOrder) do
        local machine = MachinesConfig[machineName]
        local shopItem = ShopItemTemplate:Clone()
        shopItem.Tiles.ImageColor3 = RarityColors[machine.Rarity]
        shopItem.Name = machineName
        shopItem.Parent = ShopPanel.MainFrame

        shopItem.MachineName.Text = machineName
        shopItem.MachineName.TextColor3 = machine.Color

        shopItem.MachineImage.Image = machine.Image
        shopItem.MachineGeneratedCurrency.Text = "$"..tostring(machine.GeneratedCurrency).. " / 5 sec"
        shopItem.MachinePrice.Text = "$"..tostring(machine.Price)
        shopItem.BuyButton.MouseButton1Click:Connect(function()
            ReplicatedStorage.Events.ShopPanel.BuyMachine:FireServer(machineName)
        end)
        shopItem.ClickButton.MouseButton1Click:Connect(function()
            local ViewPortMachine = ViewPortFrame.WorldModel:FindFirstChild("ViewportMachine")
            if ViewPortMachine then
                ViewPortMachine:Destroy()
            end
            local clonedMachine = ReplicatedStorage.Machines:FindFirstChild(machineName):Clone()
            clonedMachine:PivotTo(CFrame.new(0,0,0))
            clonedMachine.Parent = ViewPortFrame.WorldModel
            clonedMachine.Name = "ViewportMachine"
        end)
    end
end)

local CurrentRotation = 0
local radius = 15
local pitch = math.rad(20) -- vertical angle in radians
local center = Vector3.new(0, 4, 0) -- what camera looks at

game:GetService("RunService").RenderStepped:Connect(function(deltaTime)
    local viewport = ViewPortFrame
    if not viewport then return end

    local camera = viewport.CurrentCamera
    if not camera then
        camera = Instance.new("Camera")
        camera.Parent = viewport
        viewport.CurrentCamera = camera
    end

    -- Increment horizontal rotation (yaw)
    CurrentRotation = CurrentRotation + math.rad(60) * deltaTime -- speed: 60 deg/sec

    -- Spherical coordinates -> Cartesian
    local x = radius * math.cos(pitch) * math.cos(CurrentRotation)
    local y = radius * math.sin(pitch)
    local z = radius * math.cos(pitch) * math.sin(CurrentRotation)

    local cameraPos = center + Vector3.new(x, y, z)
    camera.CFrame = CFrame.lookAt(cameraPos, center)
end)
return module