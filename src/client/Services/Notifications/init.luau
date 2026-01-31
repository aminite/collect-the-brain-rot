local module = {}

local Players = game:GetService("Players")
local notifEvent = game:GetService("ReplicatedStorage").Events.Notifications:FindFirstChild("SendNotification")
local Notification = game:GetService("ReplicatedFirst").Gui.Notifications.TextLabel
local holder = Players.LocalPlayer.PlayerGui:WaitForChild("Overlay"):WaitForChild("Notifications")

module.colors = {
	["green"] = Color3.new(0, 255, 0),
	["red"] = Color3.new(255, 0, 0)
}

function module:Init()
    notifEvent.OnClientEvent:Connect(function(message, color)
        local label = Notification:Clone()
	    label.Parent = holder
	    label.Size = UDim2.new(1, 0, 0, 0)
	    label.Text = message
	    if color then
		    if module.colors[color] then label.TextColor3 = module.colors[color] end
	    end
	    label:TweenSize(
		    UDim2.new(1, 0, 0.05, 0),
		    Enum.EasingDirection.Out,
		    Enum.EasingStyle.Quad,
		    0.4,
		    true
	    )

	    -- Stay for 3s, then fade out and remove
	    task.delay(5, function()
		    label:TweenSize(
			    UDim2.new(1, 0, 0, 0),
			    Enum.EasingDirection.In,
			    Enum.EasingStyle.Quad,
			    0.4,
			    true
		    )
		    task.wait(0.39)
		    label:Destroy()
	    end)
    end)
end


return module