--[[
    Spark.luau (Strategy + Abstract Factory produkt rodziny motywu)
]]

local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))

local data = GameConfig.Themes.Spark

local Spark = {
    key = "Spark",
    name = data.Name,
    icon = data.Icon,
    iconColor = data.IconColor,
    outfitColor = data.OutfitColor,
    padLabel = "⚡ SPARK\n[ PIORUN ]",
    padPosition = Vector3.new(21.5, 0.6, -45),
    padTextColor = Color3.fromRGB(15, 15, 25),
    floorPosition = Vector3.new(-11, 0.25, -30),
    floorLabel = "⚡ SPARK",
    floorTextColor = Color3.fromRGB(20, 20, 30),
    companionKey = "SparkOrb",
    skyBrightness = 2.4,
    sky = data.Sky,
}

function Spark.applyOutfit(character: Model)
    local torso, head = BodyAttach.torsoAndHead(character)
    if not (torso and head) then
        return
    end
    local outfit = BodyAttach.replaceOutfitModel(character)
    local bolt = Instance.new("Part")
    bolt.Name = "SparkBackBolt"
    bolt.Size = Vector3.new(0.35, 2.0, 0.35)
    bolt.Color = data.SecondaryColor
    bolt.Material = Enum.Material.Neon
    bolt.CanCollide = false
    bolt.Parent = outfit
    BodyAttach.weld(torso, bolt, CFrame.new(0, -0.2, 0.85) * CFrame.Angles(math.rad(20), 0, 0))

    local colors = BodyAttach.ensureBodyColors(character)
    colors.HeadColor3 = data.OutfitColor
    colors.TorsoColor3 = data.OutfitColor
    colors.LeftArmColor3 = data.OutfitColor
    colors.RightArmColor3 = data.OutfitColor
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
end

return Spark
