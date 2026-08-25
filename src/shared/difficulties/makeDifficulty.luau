--[[
    makeDifficulty.luau (Factory Method)
    Produkt trudności z danych GameConfig + etykiet UI z pliku strategii.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

export type Difficulty = {
    key: string,
    name: string,
    screenTitle: string,
    padLabel: string,
    padPosition: Vector3,
    iconColor: Color3,
    tiers: number,
    itemsPerTier: number,
    platformSize: Vector3,
    gapDistance: number,
    evilMonstersCount: number,
    goodMonstersCount: number,
    cashPerStage: number,
    trophyCash: number,
    ticketReward: number,
    describe: (self: Difficulty) -> string,
}

return function(spec: {
    key: string,
    screenTitle: string,
    padLabel: string,
    padPosition: Vector3,
}): Difficulty
    local data = GameConfig.Difficulties[spec.key]
    if data == nil then
        error("GameConfig.Difficulties missing " .. spec.key, 2)
    end

    local difficulty: Difficulty = {
        key = spec.key,
        name = data.Name,
        screenTitle = spec.screenTitle,
        padLabel = spec.padLabel,
        padPosition = spec.padPosition,
        iconColor = data.IconColor,
        tiers = data.Tiers,
        itemsPerTier = data.ItemsPerTier,
        platformSize = data.PlatformSize,
        gapDistance = data.GapDistance,
        evilMonstersCount = data.EvilMonstersCount,
        goodMonstersCount = data.GoodMonstersCount,
        cashPerStage = data.CashPerStage,
        trophyCash = data.TrophyCash,
        ticketReward = data.TicketReward,
        describe = function(self: Difficulty)
            return string.format(
                "%d PIĘTRA / %d KLOCKÓW | NAGRODA: $%d + 🎟️ %d KUPONÓW\n😇 %d DOBRE | 😈 %d ZŁYCH POTWORÓW",
                self.tiers,
                self.tiers * self.itemsPerTier,
                self.trophyCash,
                self.ticketReward,
                self.goodMonstersCount,
                self.evilMonstersCount
            )
        end,
    }
    return difficulty
end
