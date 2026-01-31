local module = {}

module.Services = {}
module.notifEvent = game.ReplicatedStorage.Events.Notifications.SendNotification

function module:GetService(name)
    return module.Services[name]
end

function module:Init(services)
    module.Services = services
end

return module