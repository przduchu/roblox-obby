--[[
    ThemeSkyManager.client.luau
    Lokalne niebo motywu gracza — nie rusza świata innych.
]]

local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local player = Players.LocalPlayer

local function applySkyForTheme(themeKey: string)
    local themeData = GameConfig.Themes[themeKey] or GameConfig.Themes.Spark
    local skySettings = themeData.Sky

    Lighting.ClockTime = skySettings.ClockTime
    Lighting.OutdoorAmbient = skySettings.OutdoorAmbient
    Lighting.Ambient = skySettings.Ambient
    Lighting.Brightness = (themeKey == "Spark") and 2.4 or 1.8

    local sky = Lighting:FindFirstChild("ClientThemeSky")
    if not (sky and sky:IsA("Sky")) then
        sky = Instance.new("Sky")
        sky.Name = "ClientThemeSky"
        sky.Parent = Lighting
    end

    sky.SkyboxBk = skySettings.SkyboxBk
    sky.SkyboxDn = skySettings.SkyboxDn
    sky.SkyboxFt = skySettings.SkyboxFt
    sky.SkyboxLf = skySettings.SkyboxLf
    sky.SkyboxRt = skySettings.SkyboxRt
    sky.SkyboxUp = skySettings.SkyboxUp
end

player:GetAttributeChangedSignal("SelectedTheme"):Connect(function()
    applySkyForTheme(player:GetAttribute("SelectedTheme") or GameConfig.DefaultTheme)
end)

task.defer(function()
    applySkyForTheme(player:GetAttribute("SelectedTheme") or GameConfig.DefaultTheme)
end)
