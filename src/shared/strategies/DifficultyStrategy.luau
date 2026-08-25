--[[
    DifficultyStrategy.luau (Strategy)
    Jedna strategia trudności czytana z GameConfig — bez lokalnych kopii nagród.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local DifficultyStrategy = {}

function DifficultyStrategy.getStrategy(diffKey: string)
    local config = GameConfig.Difficulties[diffKey] or GameConfig.Difficulties.Easy
    return {
        key = diffKey,
        name = config.Name,
        tiers = config.Tiers,
        itemsPerTier = config.ItemsPerTier,
        platformSize = config.PlatformSize,
        gapDistance = config.GapDistance,
        evilMonstersCount = config.EvilMonstersCount,
        goodMonstersCount = config.GoodMonstersCount,
        cashPerStage = config.CashPerStage,
        trophyCash = config.TrophyCash,
        ticketReward = config.TicketReward,
        iconColor = config.IconColor,
    }
end

return DifficultyStrategy
