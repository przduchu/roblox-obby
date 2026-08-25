--[[
    ChangeDifficultyCommand.luau (Command)
    Wspólny tor: jedna komenda, Observer powiadamia generator.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameEvents = require(Shared:WaitForChild("GameEvents"))
local DifficultyCatalog = require(Shared:WaitForChild("DifficultyCatalog"))

local ChangeDifficultyCommand = {}

function ChangeDifficultyCommand.execute(diffKey: string): boolean
    local difficulty = DifficultyCatalog:tryGet(diffKey)
    if difficulty == nil then
        return false
    end
    if ReplicatedStorage:GetAttribute("CurrentDifficulty") == difficulty.key then
        return false
    end
    ReplicatedStorage:SetAttribute("CurrentDifficulty", difficulty.key)
    GameEvents.emit("DifficultyChanged", difficulty.key)
    return true
end

return ChangeDifficultyCommand
