--[[
    PlayerPersistence.luau (Bridge user)
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local GameEvents = require(Shared:WaitForChild("GameEvents"))
local ThemeCatalog = require(Shared:WaitForChild("ThemeCatalog"))
local PlayerStats = require(script.Parent.Parent:WaitForChild("PlayerStats"))

local PlayerPersistence = {}

function PlayerPersistence.start(backend)
    local function setup(player: Player)
        PlayerStats.ensure(player)
        if ThemeCatalog:tryGet(player:GetAttribute("SelectedTheme") :: any) == nil then
            player:SetAttribute("SelectedTheme", GameConfig.DefaultTheme)
        end

        task.spawn(function()
            local saved = backend:load("Player_" .. player.UserId)
            PlayerStats.applySaved(player, saved)
            local themeKey = player:GetAttribute("SelectedTheme")
            if ThemeCatalog:tryGet(themeKey :: any) == nil then
                player:SetAttribute("SelectedTheme", GameConfig.DefaultTheme)
                themeKey = GameConfig.DefaultTheme
            end
            GameEvents.emit("ThemeChanged", player, themeKey)
        end)
    end

    local function save(player: Player)
        backend:save("Player_" .. player.UserId, PlayerStats.snapshot(player))
    end

    Players.PlayerAdded:Connect(setup)
    for _, player in ipairs(Players:GetPlayers()) do
        setup(player)
    end
    Players.PlayerRemoving:Connect(save)
    game:BindToClose(function()
        for _, player in ipairs(Players:GetPlayers()) do
            save(player)
        end
        task.wait(2)
    end)
end

return PlayerPersistence
