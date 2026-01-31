local module = {}

module.Leaderstats = {}
local AvailableStats = {"IntValue", "StringValue"}

function module:Init()
    print("[LeaderStats] Loaded")
end

function module:registerLeaderstat(name, instance)
    if not table.find(AvailableStats, instance) then return end
    table.insert(module.Leaderstats, {name = name, instance = instance})
end

function module:setPlayerStatValue(player, statName, value)
    local leaderstats = player.leaderstats
    if not leaderstats then return end
    local stat = leaderstats:FindFirstChild(statName)
    if not stat then return end
    stat.Value = value
end

function module:onPlayerAdded(player)
    local leaderstats = Instance.new("Folder")
    leaderstats.Parent = player
    leaderstats.Name = "leaderstats"

    for i, stats in ipairs(module.Leaderstats) do
        local stat = Instance.new(stats.instance)
        stat.Name = stats.name
        stat.Parent = leaderstats
    end
end

return module