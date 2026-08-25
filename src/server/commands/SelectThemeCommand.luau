--[[
    SelectThemeCommand.luau (Command)
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameEvents = require(Shared:WaitForChild("GameEvents"))
local ThemeCatalog = require(Shared:WaitForChild("ThemeCatalog"))

local SelectThemeCommand = {}

function SelectThemeCommand.execute(player: Player, themeKey: string): boolean
    local theme = ThemeCatalog:tryGet(themeKey)
    if theme == nil then
        return false
    end
    player:SetAttribute("SelectedTheme", theme.key)
    GameEvents.emit("ThemeChanged", player, theme.key)
    return true
end

return SelectThemeCommand
