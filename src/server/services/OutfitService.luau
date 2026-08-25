--[[
    OutfitService.luau (Observer + Strategy)
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameEvents = require(Shared:WaitForChild("GameEvents"))
local ThemeCatalog = require(Shared:WaitForChild("ThemeCatalog"))
local ShopService = require(script.Parent.Parent:WaitForChild("shop"):WaitForChild("ShopService"))

local OutfitService = {}

local function apply(player: Player)
    local character = player.Character
    local theme = ThemeCatalog:tryGet(player:GetAttribute("SelectedTheme") :: any)
    if theme == nil or character == nil then
        return
    end
    theme.applyOutfit(character)
    ShopService.equipOwned(player)
end

function OutfitService.start()
    local function hook(player: Player)
        player.CharacterAdded:Connect(function()
            task.wait(0.2)
            apply(player)
        end)
        if player.Character then
            task.defer(apply, player)
        end
    end

    Players.PlayerAdded:Connect(hook)
    for _, player in ipairs(Players:GetPlayers()) do
        hook(player)
    end

    GameEvents.on("ThemeChanged", function(player: Player)
        apply(player)
    end)
end

return OutfitService
