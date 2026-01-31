local module = {}
module.Services = {}

function module:GetService(name)
    return module.Services[name]
end

function module:Init(services)
    module.Services = services
end

return module