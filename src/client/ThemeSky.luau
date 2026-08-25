--[[
    ThemeSky.luau
    Lokalne niebo = ThemeStrategy.applySky
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local ThemeCatalog = require(Shared:WaitForChild("ThemeCatalog"))

local ThemeSky = {}

local function apply()
    local player = Players.LocalPlayer
    local theme = ThemeCatalog:tryGet(player:GetAttribute("SelectedTheme") :: any)
        or ThemeCatalog:get(GameConfig.DefaultTheme)
    theme.applySky()
end

function ThemeSky.start()
    local player = Players.LocalPlayer
    apply()
    player:GetAttributeChangedSignal("SelectedTheme"):Connect(apply)
end

return ThemeSky
