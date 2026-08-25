--[[
    RaichuFigure.luau
    Rywal Pikachu z anime: Raichu (m.in. Lt. Surge).
    Pomarańczowe ciało, długie uszy, żółte tarcze na policzkach, piorunowy ogon.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local FigureKit = require(Shared:WaitForChild("FigureKit"))

local orange = Color3.fromRGB(230, 140, 50)
local belly = Color3.fromRGB(245, 225, 180)
local yellow = GameConfig.Themes.Spark.OutfitColor
local tip = Color3.fromRGB(30, 25, 20)
local white = Color3.fromRGB(255, 255, 255)
local eye = Color3.fromRGB(20, 18, 16)

local RaichuFigure = {}

function RaichuFigure.attach(host: BasePart)
    local kit = FigureKit.open(host)

    local body = kit.ball("Body", Vector3.new(2.85, 2.55, 2.7), CFrame.new(0, -0.4, 0), orange)
    kit.ball("Belly", Vector3.new(1.7, 1.7, 0.7), CFrame.new(0, -0.45, -1.0), belly)
    kit.ball("Head", Vector3.new(2.15, 2.05, 2.15), CFrame.new(0, 1.2, 0.1), orange)
    kit.ball("Muzzle", Vector3.new(1.15, 0.7, 0.85), CFrame.new(0, 0.95, -0.85), belly)

    kit.wedge("EarL", Vector3.new(0.32, 2.35, 0.75), CFrame.new(-0.7, 2.55, 0.05) * CFrame.Angles(0, math.rad(8), math.rad(-16)), orange)
    kit.wedge("EarR", Vector3.new(0.32, 2.35, 0.75), CFrame.new(0.7, 2.55, 0.05) * CFrame.Angles(0, math.rad(-8), math.rad(16)), orange)
    kit.wedge("EarTipL", Vector3.new(0.28, 0.55, 0.45), CFrame.new(-0.92, 3.55, 0.05) * CFrame.Angles(0, math.rad(8), math.rad(-16)), tip)
    kit.wedge("EarTipR", Vector3.new(0.28, 0.55, 0.45), CFrame.new(0.92, 3.55, 0.05) * CFrame.Angles(0, math.rad(-8), math.rad(16)), tip)
    kit.wedge("EarInL", Vector3.new(0.18, 1.4, 0.4), CFrame.new(-0.7, 2.4, -0.08) * CFrame.Angles(0, math.rad(8), math.rad(-16)), yellow)
    kit.wedge("EarInR", Vector3.new(0.18, 1.4, 0.4), CFrame.new(0.7, 2.4, -0.08) * CFrame.Angles(0, math.rad(-8), math.rad(16)), yellow)

    kit.ball("CheekL", Vector3.new(0.7, 0.7, 0.28), CFrame.new(-0.78, 1.0, -0.72), yellow, Enum.Material.Neon)
    kit.ball("CheekR", Vector3.new(0.7, 0.7, 0.28), CFrame.new(0.78, 1.0, -0.72), yellow, Enum.Material.Neon)
    kit.ball("EyeL", Vector3.new(0.4, 0.48, 0.2), CFrame.new(-0.4, 1.28, -0.95), eye)
    kit.ball("EyeR", Vector3.new(0.4, 0.48, 0.2), CFrame.new(0.4, 1.28, -0.95), eye)
    kit.ball("ShineL", Vector3.new(0.14, 0.14, 0.1), CFrame.new(-0.34, 1.4, -1.02), white)
    kit.ball("ShineR", Vector3.new(0.14, 0.14, 0.1), CFrame.new(0.46, 1.4, -1.02), white)

    kit.cylinder("ArmL", Vector3.new(1.2, 0.58, 0.58), CFrame.new(-1.4, -0.1, 0.1) * CFrame.Angles(0, 0, math.rad(68)), orange)
    kit.cylinder("ArmR", Vector3.new(1.2, 0.58, 0.58), CFrame.new(1.4, -0.1, 0.1) * CFrame.Angles(0, 0, math.rad(-68)), orange)
    kit.ball("FootL", Vector3.new(0.75, 0.45, 0.9), CFrame.new(-0.55, -1.6, 0.15), orange)
    kit.ball("FootR", Vector3.new(0.75, 0.45, 0.9), CFrame.new(0.55, -1.6, 0.15), orange)

    kit.block("TailStem", Vector3.new(0.35, 1.5, 0.5), CFrame.new(0.2, -0.15, 1.2) * CFrame.Angles(math.rad(30), math.rad(-10), 0), yellow, Enum.Material.Neon)
    kit.wedge("TailBolt", Vector3.new(0.38, 1.05, 1.55), CFrame.new(0.4, 0.85, 1.65) * CFrame.Angles(0, math.rad(18), math.rad(50)), yellow, Enum.Material.Neon)

    kit.light(body, yellow, 12, 1.5)
    kit.sparkles(body, Color3.fromRGB(100, 255, 150))
    kit.commit()
end

return RaichuFigure
