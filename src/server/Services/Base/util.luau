local ReplicatedStorage = game:GetService("ReplicatedStorage")
local module = {}
module.Machines = require(ReplicatedStorage.Shared.Machines)

function module:getRandomMachine()
    local r = math.random()
    local cumulative = 0

    local adding = 0
    for name, data in pairs(module.Machines) do
        adding = adding + data.chance
    end
    print(adding)
    for name, data in pairs(module.Machines) do
        cumulative = cumulative + data.chance
        if r <= cumulative then
            return name
        end
    end
    error("machines chance table chances doesnt add up to 1")
end

return module