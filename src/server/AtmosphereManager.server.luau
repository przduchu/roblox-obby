--[[
    AtmosphereManager.server.luau
    Domyślne oświetlenie lobby. Niebo motywu jest tylko na kliencie (ThemeSkyManager).
]]

local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local defaultTheme = GameConfig.Themes[GameConfig.DefaultTheme]
local skyData = defaultTheme.Sky

Lighting.ClockTime = skyData.ClockTime
Lighting.OutdoorAmbient = skyData.OutdoorAmbient
Lighting.Ambient = skyData.Ambient
Lighting.Brightness = 2.2

local oldSky = Lighting:FindFirstChildOfClass("Sky")
if oldSky then
    oldSky:Destroy()
end

local sky = Instance.new("Sky")
sky.Name = "LobbyDefaultSky"
sky.SkyboxBk = skyData.SkyboxBk
sky.SkyboxDn = skyData.SkyboxDn
sky.SkyboxFt = skyData.SkyboxFt
sky.SkyboxLf = skyData.SkyboxLf
sky.SkyboxRt = skyData.SkyboxRt
sky.SkyboxUp = skyData.SkyboxUp
sky.Parent = Lighting
