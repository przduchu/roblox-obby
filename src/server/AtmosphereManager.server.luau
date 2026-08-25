--[[
    AtmosphereManager.server.luau
    - OSOBNE ŻÓŁTE NIEBO Z POSTACIĄ PIKACHU dla motywu Pikachu!
    - Neonowe różowo-fioletowe niebo zmierzchu dla motywu K-pop.
    - Oczyszczono zbędne duplikowanie muzyki (SoundtrackManager zarządza całością audio).
]]

local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

-- Pomocnicze tworzenie Gigantycznej Postaci Pikachu na niebie
local skyPikachuModel = Workspace:FindFirstChild("SkyPikachuGiant")
if not skyPikachuModel then
    skyPikachuModel = Instance.new("Model")
    skyPikachuModel.Name = "SkyPikachuGiant"

    local head = Instance.new("Part")
    head.Name = "PikachuHeadSky"
    head.Size = Vector3.new(16, 16, 16)
    head.Shape = Enum.PartType.Ball
    head.Position = Vector3.new(0, 55, 130)
    head.Anchored = true
    head.Material = Enum.Material.Neon
    head.Color = Color3.fromRGB(255, 220, 30)
    head.Parent = skyPikachuModel

    local earL = Instance.new("Part")
    earL.Size = Vector3.new(4, 18, 4)
    earL.Position = head.Position + Vector3.new(-8, 14, 0)
    earL.CFrame = CFrame.new(earL.Position) * CFrame.Angles(0, 0, math.rad(-25))
    earL.Anchored = true
    earL.Material = Enum.Material.Neon
    earL.Color = Color3.fromRGB(255, 220, 30)
    earL.Parent = skyPikachuModel

    local earR = Instance.new("Part")
    earR.Size = Vector3.new(4, 18, 4)
    earR.Position = head.Position + Vector3.new(8, 14, 0)
    earR.CFrame = CFrame.new(earR.Position) * CFrame.Angles(0, 0, math.rad(25))
    earR.Anchored = true
    earR.Material = Enum.Material.Neon
    earR.Color = Color3.fromRGB(255, 220, 30)
    earR.Parent = skyPikachuModel

    local cheekL = Instance.new("Part")
    cheekL.Size = Vector3.new(4, 4, 2)
    cheekL.Shape = Enum.PartType.Ball
    cheekL.Position = head.Position + Vector3.new(-6, -2, -7.5)
    cheekL.Anchored = true
    cheekL.Material = Enum.Material.Neon
    cheekL.Color = Color3.fromRGB(255, 30, 30)
    cheekL.Parent = skyPikachuModel

    local cheekR = Instance.new("Part")
    cheekR.Size = Vector3.new(4, 4, 2)
    cheekR.Shape = Enum.PartType.Ball
    cheekR.Position = head.Position + Vector3.new(6, -2, -7.5)
    cheekR.Anchored = true
    cheekR.Material = Enum.Material.Neon
    cheekR.Color = Color3.fromRGB(255, 30, 30)
    cheekR.Parent = skyPikachuModel

    local tail = Instance.new("Part")
    tail.Size = Vector3.new(5, 24, 4)
    tail.Position = head.Position + Vector3.new(12, -4, 10)
    tail.CFrame = CFrame.new(tail.Position) * CFrame.Angles(0, 0, math.rad(30))
    tail.Anchored = true
    tail.Material = Enum.Material.Neon
    tail.Color = Color3.fromRGB(255, 180, 0)
    tail.Parent = skyPikachuModel

    skyPikachuModel.Parent = Workspace
end

local function updateSkyTheme(themeKey: string)
    local themeData = GameConfig.Themes[themeKey] or GameConfig.Themes.Pikachu
    local s = themeData.Sky

    Lighting.ClockTime = s.ClockTime
    Lighting.OutdoorAmbient = s.OutdoorAmbient
    Lighting.Ambient = s.Ambient
    Lighting.Brightness = (themeKey == "Pikachu") and 2.6 or 1.8

    for _, part in ipairs(skyPikachuModel:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Transparency = (themeKey == "Pikachu") and 0 or 1
        end
    end

    local oldSky = Lighting:FindFirstChildOfClass("Sky")
    if oldSky then oldSky:Destroy() end

    local sky = Instance.new("Sky")
    sky.Name = "ThemeSky_" .. themeKey
    sky.SkyboxBk = s.SkyboxBk
    sky.SkyboxDn = s.SkyboxDn
    sky.SkyboxFt = s.SkyboxFt
    sky.SkyboxLf = s.SkyboxLf
    sky.SkyboxRt = s.SkyboxRt
    sky.SkyboxUp = s.SkyboxUp
    sky.Parent = Lighting
end

updateSkyTheme("Pikachu")

Players.PlayerAdded:Connect(function(player)
    player:GetAttributeChangedSignal("SelectedTheme"):Connect(function()
        local selectedTheme = player:GetAttribute("SelectedTheme") or "Pikachu"
        updateSkyTheme(selectedTheme)
    end)
end)

print("🌌 [ATMOSPHERE MANAGER CLEAN] Removed duplicate sounds, AtmosphereManager now manages lighting & sky exclusively!")
