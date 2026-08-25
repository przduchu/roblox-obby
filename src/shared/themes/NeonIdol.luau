--[[
    NeonIdol.luau (Strategy + Abstract Factory produkt rodziny motywu)
    Wygląd K-pop z poprzedniej wersji (katana, poświata) + czapka i detale z opisu stroju.
]]

local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))
local ThemeDecal = require(Shared:WaitForChild("ThemeDecal"))

local data = GameConfig.Themes.NeonIdol

local Catalog = require(Shared:WaitForChild("Catalog"))
local idolMonsters = script.Parent:WaitForChild("idolMonsters")
local monsters = Catalog.new()
monsters:register("GoodGreenMonster", require(idolMonsters:WaitForChild("GoodGreenMonster")))
monsters:register("EvilRedMonster", require(idolMonsters:WaitForChild("EvilRedMonster")))

local NeonIdol = {
    key = "NeonIdol",
    name = data.Name,
    icon = data.Icon,
    screenImage = data.ScreenImage,
    iconColor = data.IconColor,
    outfitColor = data.OutfitColor,
    padLabel = "🌸 K-POP\n[ DEMON HUNTERS ]",
    padPosition = Vector3.new(34.5, 0.6, -45),
    padTextColor = Color3.fromRGB(255, 255, 255),
    floorPosition = Vector3.new(11, 0.25, -30),
    floorLabel = "🌸 K-POP",
    floorTextColor = Color3.fromRGB(255, 255, 255),
    companionKey = "Null",
    skyBrightness = 1.8,
    sky = data.Sky,
    monsters = monsters,
}

function NeonIdol.decorateFloor(part: BasePart)
    part.Material = Enum.Material.SmoothPlastic
    part.Color = Color3.fromRGB(255, 255, 255)
    ThemeDecal.stamp(part, data.ScreenImage, { Enum.NormalId.Top })
end

function NeonIdol.decorateScreen(part: BasePart)
    ThemeDecal.stamp(part, data.ScreenImage, { Enum.NormalId.Front, Enum.NormalId.Back })
end

function NeonIdol.applyOutfit(character: Model)
    local torso, head = BodyAttach.torsoAndHead(character)
    if not (torso and head) then
        return
    end
    local outfit = BodyAttach.replaceOutfitModel(character)

    BodyAttach.accessory(outfit, head, "KPopCap", Vector3.new(1.9, 0.35, 1.9), data.OutfitColor, CFrame.new(0, 0.85, 0), Enum.Material.Neon)
    BodyAttach.accessory(outfit, head, "KPopCapBrim", Vector3.new(2.1, 0.12, 0.9), data.SecondaryColor, CFrame.new(0, 0.68, -0.7), Enum.Material.Neon)
    BodyAttach.accessory(outfit, head, "IdolVisor", Vector3.new(1.6, 0.25, 0.8), data.OutfitColor, CFrame.new(0, 0.15, -0.55), Enum.Material.Neon)
    BodyAttach.accessory(outfit, head, "KPopRibbonLeft", Vector3.new(0.2, 1.1, 0.35), data.SecondaryColor, CFrame.new(-0.85, 0.55, 0.15) * CFrame.Angles(0, 0, math.rad(25)), Enum.Material.Neon)
    BodyAttach.accessory(outfit, head, "KPopRibbonRight", Vector3.new(0.2, 1.1, 0.35), data.SecondaryColor, CFrame.new(0.85, 0.55, 0.15) * CFrame.Angles(0, 0, math.rad(-25)), Enum.Material.Neon)
    BodyAttach.accessory(outfit, torso, "KPopKatana", Vector3.new(0.3, 3.5, 0.3), data.OutfitColor, CFrame.new(0, 0.2, 0.8) * CFrame.Angles(0, 0, math.rad(45)), Enum.Material.Neon)
    BodyAttach.accessory(outfit, torso, "KPopChoker", Vector3.new(1.15, 0.18, 1.15), data.SecondaryColor, CFrame.new(0, 0.85, 0), Enum.Material.Neon)
    BodyAttach.accessory(outfit, torso, "KPopShoulderLeft", Vector3.new(0.7, 0.35, 0.9), data.OutfitColor, CFrame.new(-1.0, 0.55, 0), Enum.Material.Neon)
    BodyAttach.accessory(outfit, torso, "KPopShoulderRight", Vector3.new(0.7, 0.35, 0.9), data.OutfitColor, CFrame.new(1.0, 0.55, 0), Enum.Material.Neon)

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

    if RunService:IsClient() then
        local skyFigure = Workspace:FindFirstChild("SkyPikachuGiantLocal")
        if skyFigure then
            skyFigure:Destroy()
        end
    end
end

return NeonIdol
