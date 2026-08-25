--[[
    ThemeSkyManager.client.luau
    - Czyste tło nieba (BEZ NADRUKOWANYCH POSTACI):
      * ⚡ PIKACHU -> Czyste Słoneczne Błękitne Niebo z Chmurami i Złotem
      * 🌸 K-POP DEMON HUNTERS -> Czysty Neonowy Różowo-Purpurowy Zmierzch / Sunset
]]

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local player = Players.LocalPlayer

local function applySkyForTheme(themeKey: string)
    local themeData = GameConfig.Themes[themeKey] or GameConfig.Themes.Pikachu
    local s = themeData.Sky

    Lighting.ClockTime = s.ClockTime
    Lighting.OutdoorAmbient = s.OutdoorAmbient
    Lighting.Ambient = s.Ambient
    Lighting.Brightness = (themeKey == "Pikachu") and 2.4 or 1.8

    local sky = Lighting:FindFirstChildOfClass("Sky")
    if not sky then
        sky = Instance.new("Sky")
        sky.Name = "ClientThemeSky"
        sky.Parent = Lighting
    end

    sky.SkyboxBk = s.SkyboxBk
    sky.SkyboxDn = s.SkyboxDn
    sky.SkyboxFt = s.SkyboxFt
    sky.SkyboxLf = s.SkyboxLf
    sky.SkyboxRt = s.SkyboxRt
    sky.SkyboxUp = s.SkyboxUp

    print("🌌 [CZYSTE NIEBO] Aktywowano motyw: " .. themeData.Name)
end

player:GetAttributeChangedSignal("SelectedTheme"):Connect(function()
    local selectedTheme = player:GetAttribute("SelectedTheme") or "Pikachu"
    applySkyForTheme(selectedTheme)
end)

task.spawn(function()
    task.wait(0.5)
    local initialTheme = player:GetAttribute("SelectedTheme") or "Pikachu"
    applySkyForTheme(initialTheme)
end)
