--[[
    NeonIdol.luau (Strategy + Abstract Factory produkt rodziny motywu)
]]

local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))

local data = GameConfig.Themes.NeonIdol

local NeonIdol = {
    key = "NeonIdol",
    name = data.Name,
    icon = data.Icon,
    iconColor = data.IconColor,
    outfitColor = data.OutfitColor,
    padLabel = "🌸 NEON IDOL\n[ GWIAZDA ]",
    padPosition = Vector3.new(34.5, 0.6, -45),
    padTextColor = Color3.fromRGB(255, 255, 255),
    floorPosition = Vector3.new(11, 0.25, -30),
    floorLabel = "🌸 NEON IDOL",
    floorTextColor = Color3.fromRGB(255, 255, 255),
    companionKey = "Null",
    skyBrightness = 1.8,
    sky = data.Sky,
}

function NeonIdol.applyOutfit(character: Model)
    local torso, head = BodyAttach.torsoAndHead(character)
    if not (torso and head) then
        return
    end
    local outfit = BodyAttach.replaceOutfitModel(character)
    local visor = Instance.new("Part")
    visor.Name = "IdolVisor"
    visor.Size = Vector3.new(1.6, 0.25, 0.8)
    visor.Color = data.OutfitColor
    visor.Material = Enum.Material.Neon
    visor.CanCollide = false
    visor.Parent = outfit
    BodyAttach.weld(head, visor, CFrame.new(0, 0.15, -0.55))

    local sparkles = Instance.new("Sparkles")
    sparkles.Name = "ThemeSparkles"
    sparkles.SparkleColor = data.AuraColor
    sparkles.Parent = torso

    local colors = BodyAttach.ensureBodyColors(character)
    colors.HeadColor3 = Color3.fromRGB(255, 230, 240)
    colors.TorsoColor3 = data.OutfitColor
    colors.LeftArmColor3 = data.SecondaryColor
    colors.RightArmColor3 = data.SecondaryColor
end

function NeonIdol.applySky()
    local skySettings = data.Sky
    Lighting.ClockTime = skySettings.ClockTime
    Lighting.OutdoorAmbient = skySettings.OutdoorAmbient
    Lighting.Ambient = skySettings.Ambient
    Lighting.Brightness = NeonIdol.skyBrightness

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

return NeonIdol
