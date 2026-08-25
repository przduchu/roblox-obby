--[[
    CompanionBinder.luau (Bridge: motyw → companion)
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local ThemeCatalog = require(Shared:WaitForChild("ThemeCatalog"))
local CompanionCatalog = require(script.Parent:WaitForChild("CompanionCatalog"))

local CompanionBinder = {}
local active = nil

local function bind(themeKey: string)
    local theme = ThemeCatalog:tryGet(themeKey) or ThemeCatalog:get(GameConfig.DefaultTheme)
    local nextCompanion = CompanionCatalog:get(theme.companionKey)
    if active == nextCompanion then
        return
    end
    if active then
        active.stop()
    end
    active = nextCompanion
    active.start()
end

function CompanionBinder.start()
    local player = Players.LocalPlayer
    bind(player:GetAttribute("SelectedTheme") :: any)
    player:GetAttributeChangedSignal("SelectedTheme"):Connect(function()
        bind(player:GetAttribute("SelectedTheme") :: any)
    end)
end

return CompanionBinder
