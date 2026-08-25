--[[
    Spark.luau (Strategy + Abstract Factory produkt rodziny motywu)
    Wygląd Pikachu z poprzedniej wersji + więcej detali (czubki uszu, policzki, zygzak ogona).
]]

local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))
local ThemeDecal = require(Shared:WaitForChild("ThemeDecal"))

local data = GameConfig.Themes.Spark
local cheekRed = Color3.fromRGB(255, 30, 30)
local earTip = Color3.fromRGB(30, 25, 20)
local SKY_NAME = "SkyPikachuGiantLocal"

local Catalog = require(Shared:WaitForChild("Catalog"))
local sparkMonsters = script.Parent:WaitForChild("sparkMonsters")
local monsters = Catalog.new()
monsters:register("GoodGreenMonster", require(sparkMonsters:WaitForChild("GoodGreenMonster")))
monsters:register("EvilRedMonster", require(sparkMonsters:WaitForChild("EvilRedMonster")))

local Spark = {
    key = "Spark",
    name = data.Name,
    icon = data.Icon,
    screenImage = data.ScreenImage,
    iconColor = data.IconColor,
    outfitColor = data.OutfitColor,
    padLabel = "⚡ PIKACHU\n[ HERO MOTYW ]",
    padPosition = Vector3.new(21.5, 0.6, -45),
    padTextColor = Color3.fromRGB(15, 15, 25),
    floorPosition = Vector3.new(-11, 0.25, -30),
    floorLabel = "⚡ PIKACHU",
    floorTextColor = Color3.fromRGB(20, 20, 30),
    companionKey = "SparkOrb",
    skyBrightness = 2.4,
    sky = data.Sky,
    monsters = monsters,
}

function Spark.decorateFloor(part: BasePart)
    part.Material = Enum.Material.SmoothPlastic
    part.Color = Color3.fromRGB(255, 255, 255)
    ThemeDecal.stamp(part, data.ScreenImage, { Enum.NormalId.Top })
end

function Spark.decorateScreen(part: BasePart)
    ThemeDecal.stamp(part, data.ScreenImage, { Enum.NormalId.Front, Enum.NormalId.Back })
end

function Spark.applyOutfit(character: Model)
    local torso, head = BodyAttach.torsoAndHead(character)
    if not (torso and head) then
        return
    end
    local outfit = BodyAttach.replaceOutfitModel(character)

    BodyAttach.accessory(outfit, head, "PikachuEarLeft", Vector3.new(0.4, 1.4, 0.4), data.OutfitColor, CFrame.new(-0.6, 1.2, 0) * CFrame.Angles(0, 0, math.rad(-20)))
    BodyAttach.accessory(outfit, head, "PikachuEarRight", Vector3.new(0.4, 1.4, 0.4), data.OutfitColor, CFrame.new(0.6, 1.2, 0) * CFrame.Angles(0, 0, math.rad(20)))
    BodyAttach.accessory(outfit, head, "PikachuEarTipLeft", Vector3.new(0.28, 0.45, 0.28), earTip, CFrame.new(-0.78, 1.85, 0) * CFrame.Angles(0, 0, math.rad(-20)))
    BodyAttach.accessory(outfit, head, "PikachuEarTipRight", Vector3.new(0.28, 0.45, 0.28), earTip, CFrame.new(0.78, 1.85, 0) * CFrame.Angles(0, 0, math.rad(20)))
    BodyAttach.accessory(outfit, head, "PikachuCheekLeft", Vector3.new(0.45, 0.45, 0.2), cheekRed, CFrame.new(-0.7, -0.15, -0.55), Enum.Material.Neon, Enum.PartType.Ball)
    BodyAttach.accessory(outfit, head, "PikachuCheekRight", Vector3.new(0.45, 0.45, 0.2), cheekRed, CFrame.new(0.7, -0.15, -0.55), Enum.Material.Neon, Enum.PartType.Ball)
    BodyAttach.accessory(outfit, torso, "PikachuTail", Vector3.new(0.3, 1.8, 0.3), data.SecondaryColor, CFrame.new(0, -0.5, 0.8) * CFrame.Angles(math.rad(30), 0, 0), Enum.Material.Neon)
    BodyAttach.accessory(outfit, torso, "PikachuTailBolt", Vector3.new(0.85, 0.28, 0.28), data.SecondaryColor, CFrame.new(0, 0.35, 1.35) * CFrame.Angles(0, 0, math.rad(55)), Enum.Material.Neon)
    BodyAttach.accessory(outfit, torso, "SparkBackBolt", Vector3.new(0.35, 2.0, 0.35), data.SecondaryColor, CFrame.new(0, -0.2, 0.85) * CFrame.Angles(math.rad(20), 0, 0), Enum.Material.Neon)

    local colors = BodyAttach.ensureBodyColors(character)
    colors.HeadColor3 = data.OutfitColor
    colors.TorsoColor3 = data.OutfitColor
    colors.LeftArmColor3 = data.OutfitColor
    colors.RightArmColor3 = data.OutfitColor
    colors.LeftLegColor3 = data.OutfitColor
    colors.RightLegColor3 = data.OutfitColor
end

local function clearLocalSkyFigure()
    local existing = Workspace:FindFirstChild(SKY_NAME)
    if existing then
        existing:Destroy()
    end
end

local function spawnLocalSkyFigure()
    clearLocalSkyFigure()
    local model = Instance.new("Model")
    model.Name = SKY_NAME

    local head = Instance.new("Part")
    head.Name = "PikachuHeadSky"
    head.Size = Vector3.new(16, 16, 16)
    head.Shape = Enum.PartType.Ball
    head.Position = Vector3.new(0, 55, 130)
    head.Anchored = true
    head.Material = Enum.Material.Neon
    head.Color = data.OutfitColor
    head.Parent = model

    local earL = Instance.new("Part")
    earL.Size = Vector3.new(4, 18, 4)
    earL.CFrame = CFrame.new(head.Position + Vector3.new(-8, 14, 0)) * CFrame.Angles(0, 0, math.rad(-25))
    earL.Anchored = true
    earL.Material = Enum.Material.Neon
    earL.Color = data.OutfitColor
    earL.Parent = model

    local earR = Instance.new("Part")
    earR.Size = Vector3.new(4, 18, 4)
    earR.CFrame = CFrame.new(head.Position + Vector3.new(8, 14, 0)) * CFrame.Angles(0, 0, math.rad(25))
    earR.Anchored = true
    earR.Material = Enum.Material.Neon
    earR.Color = data.OutfitColor
    earR.Parent = model

    local cheekL = Instance.new("Part")
    cheekL.Size = Vector3.new(4, 4, 2)
    cheekL.Shape = Enum.PartType.Ball
    cheekL.Position = head.Position + Vector3.new(-6, -2, -7.5)
    cheekL.Anchored = true
    cheekL.Material = Enum.Material.Neon
    cheekL.Color = cheekRed
    cheekL.Parent = model

    local cheekR = Instance.new("Part")
    cheekR.Size = Vector3.new(4, 4, 2)
    cheekR.Shape = Enum.PartType.Ball
    cheekR.Position = head.Position + Vector3.new(6, -2, -7.5)
    cheekR.Anchored = true
    cheekR.Material = Enum.Material.Neon
    cheekR.Color = cheekRed
    cheekR.Parent = model

    local tail = Instance.new("Part")
    tail.Size = Vector3.new(5, 24, 4)
    tail.CFrame = CFrame.new(head.Position + Vector3.new(12, -4, 10)) * CFrame.Angles(0, 0, math.rad(30))
    tail.Anchored = true
    tail.Material = Enum.Material.Neon
    tail.Color = data.SecondaryColor
    tail.Parent = model

    model.Parent = Workspace
end

function Spark.applySky()
    local skySettings = data.Sky
    Lighting.ClockTime = skySettings.ClockTime
    Lighting.OutdoorAmbient = skySettings.OutdoorAmbient
    Lighting.Ambient = skySettings.Ambient
    Lighting.Brightness = Spark.skyBrightness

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
        spawnLocalSkyFigure()
    end
end

return Spark
