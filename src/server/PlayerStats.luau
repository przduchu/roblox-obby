--[[
    PlayerStats.luau
    Jeden owner folderu leaderstats. Inne skrypty tylko wołają ensure / addCash / addTickets.
]]

local PlayerStats = {}

local STAT_DEFAULTS = {
    Stage = 1,
    Cash = 0,
    WaterSlideTickets = 0,
}

local function getOrCreateInt(leaderstats: Folder, name: string, defaultValue: number): IntValue
    local existing = leaderstats:FindFirstChild(name)
    if existing and existing:IsA("IntValue") then
        return existing
    end
    if existing then
        existing:Destroy()
    end
    local value = Instance.new("IntValue")
    value.Name = name
    value.Value = defaultValue
    value.Parent = leaderstats
    return value
end

function PlayerStats.ensure(player: Player): Folder
    local leaderstats = player:FindFirstChild("leaderstats")
    if not (leaderstats and leaderstats:IsA("Folder")) then
        if leaderstats then
            leaderstats:Destroy()
        end
        leaderstats = Instance.new("Folder")
        leaderstats.Name = "leaderstats"
        leaderstats.Parent = player
    end

    getOrCreateInt(leaderstats, "Stage", STAT_DEFAULTS.Stage)
    getOrCreateInt(leaderstats, "Cash", STAT_DEFAULTS.Cash)
    getOrCreateInt(leaderstats, "WaterSlideTickets", STAT_DEFAULTS.WaterSlideTickets)
    return leaderstats
end

function PlayerStats.getInt(player: Player, name: string): IntValue?
    local leaderstats = PlayerStats.ensure(player)
    local value = leaderstats:FindFirstChild(name)
    if value and value:IsA("IntValue") then
        return value
    end
    return nil
end

function PlayerStats.addCash(player: Player, amount: number)
    local cash = PlayerStats.getInt(player, "Cash")
    if cash then
        cash.Value += amount
    end
end

function PlayerStats.addTickets(player: Player, amount: number)
    local tickets = PlayerStats.getInt(player, "WaterSlideTickets")
    if tickets then
        tickets.Value += amount
    end
end

function PlayerStats.trySpendTickets(player: Player, amount: number): boolean
    local tickets = PlayerStats.getInt(player, "WaterSlideTickets")
    if tickets and tickets.Value >= amount then
        tickets.Value -= amount
        return true
    end
    return false
end

function PlayerStats.snapshot(player: Player): { [string]: any }
    local leaderstats = PlayerStats.ensure(player)
    local unlocks = {}
    for name, flag in player:GetAttributes() do
        if string.sub(name, 1, 9) == "Unlocked_" and flag == true then
            unlocks[string.sub(name, 10)] = true
        end
    end
    return {
        Stage = (leaderstats:FindFirstChild("Stage") :: IntValue).Value,
        Cash = (leaderstats:FindFirstChild("Cash") :: IntValue).Value,
        WaterSlideTickets = (leaderstats:FindFirstChild("WaterSlideTickets") :: IntValue).Value,
        SelectedTheme = player:GetAttribute("SelectedTheme"),
        Unlocks = unlocks,
    }
end

function PlayerStats.applySaved(player: Player, saved: { [string]: any }?)
    if typeof(saved) ~= "table" then
        return
    end
    local stage = PlayerStats.getInt(player, "Stage")
    local cash = PlayerStats.getInt(player, "Cash")
    local tickets = PlayerStats.getInt(player, "WaterSlideTickets")
    if stage and typeof(saved.Stage) == "number" then
        stage.Value = saved.Stage
    end
    if cash and typeof(saved.Cash) == "number" then
        cash.Value = saved.Cash
    end
    if tickets and typeof(saved.WaterSlideTickets) == "number" then
        tickets.Value = saved.WaterSlideTickets
    end
    if typeof(saved.SelectedTheme) == "string" then
        player:SetAttribute("SelectedTheme", saved.SelectedTheme)
    end
    if typeof(saved.Unlocks) == "table" then
        for itemId, owned in saved.Unlocks do
            if owned then
                player:SetAttribute("Unlocked_" .. itemId, true)
            end
        end
    end
end

return PlayerStats
