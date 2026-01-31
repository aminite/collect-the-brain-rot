local module = {}
local localPlayer = game:GetService("Players").LocalPlayer
local OpenPanelEvent = game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("GamepassPanel"):WaitForChild("OpenPanel")
local GamepassPanel = localPlayer:WaitForChild("PlayerGui"):WaitForChild("Panels"):WaitForChild("Gamepass")
local MarketplaceService = game:GetService("MarketplaceService")
local Gamepasses = require(game.ReplicatedStorage.Shared.Gamepasses)
OpenPanelEvent.Event:Connect(function()
    GamepassPanel.Visible = not GamepassPanel.Visible
end)

GamepassPanel.PlusSlots.ClickButton.MouseButton1Click:Connect(function()
    MarketplaceService:PromptGamePassPurchase(localPlayer, Gamepasses["+3Slots"]) -- Replace 12345678 with the actual Gamepass ID
end)

GamepassPanel["2xPoints"].ClickButton.MouseButton1Click:Connect(function()
    MarketplaceService:PromptGamePassPurchase(localPlayer, Gamepasses["2x$"]) -- Replace 12345678 with the actual Gamepass ID
end)

GamepassPanel["SpecialPack"].ClickButton.MouseButton1Click:Connect(function()
    MarketplaceService:PromptProductPurchase(localPlayer, Gamepasses["SpecialPack"]) -- Replace 12345678 with the actual Gamepass ID
end)
return module