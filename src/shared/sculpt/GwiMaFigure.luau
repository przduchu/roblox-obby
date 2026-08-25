--[[
    GwiMaFigure.luau
    Główny wróg HUNTR/X: Gwi-Ma — fioletowa ognista paszcza, zęby, bez tułowia.
    Źródło: KPop Demon Hunters Wiki / Villains Wiki.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local FigureKit = require(Shared:WaitForChild("FigureKit"))

local violet = Color3.fromRGB(140, 50, 210)
local hot = Color3.fromRGB(200, 80, 255)
local tooth = Color3.fromRGB(245, 240, 230)
local eyeGlow = Color3.fromRGB(255, 90, 70)

local GwiMaFigure = {}

function GwiMaFigure.attach(host: BasePart)
    local kit = FigureKit.open(host)

    local core = kit.ball("FlameCore", Vector3.new(3.4, 3.2, 3.4), CFrame.new(0, 0.2, 0), violet, Enum.Material.Neon)
    kit.ball("FlameHalo", Vector3.new(4.1, 3.9, 4.1), CFrame.new(0, 0.25, 0), hot, Enum.Material.ForceField)

    kit.block("Jaw", Vector3.new(2.6, 0.35, 1.4), CFrame.new(0, -0.35, -1.35), violet, Enum.Material.Neon)
    kit.block("UpperLip", Vector3.new(2.6, 0.3, 1.2), CFrame.new(0, 0.55, -1.4), violet, Enum.Material.Neon)

    kit.wedge("Tooth1", Vector3.new(0.22, 0.7, 0.35), CFrame.new(-0.85, 0.05, -1.65) * CFrame.Angles(math.rad(180), 0, 0), tooth)
    kit.wedge("Tooth2", Vector3.new(0.22, 0.85, 0.35), CFrame.new(-0.42, 0.05, -1.7) * CFrame.Angles(math.rad(180), 0, 0), tooth)
    kit.wedge("Tooth3", Vector3.new(0.22, 0.95, 0.35), CFrame.new(0, 0.05, -1.72) * CFrame.Angles(math.rad(180), 0, 0), tooth)
    kit.wedge("Tooth4", Vector3.new(0.22, 0.85, 0.35), CFrame.new(0.42, 0.05, -1.7) * CFrame.Angles(math.rad(180), 0, 0), tooth)
    kit.wedge("Tooth5", Vector3.new(0.22, 0.7, 0.35), CFrame.new(0.85, 0.05, -1.65) * CFrame.Angles(math.rad(180), 0, 0), tooth)
    kit.wedge("FangL", Vector3.new(0.2, 0.55, 0.3), CFrame.new(-0.55, -0.55, -1.55), tooth)
    kit.wedge("FangR", Vector3.new(0.2, 0.55, 0.3), CFrame.new(0.55, -0.55, -1.55), tooth)

    kit.ball("EyeL", Vector3.new(0.55, 0.35, 0.22), CFrame.new(-0.7, 1.15, -1.35), eyeGlow, Enum.Material.Neon)
    kit.ball("EyeR", Vector3.new(0.55, 0.35, 0.22), CFrame.new(0.7, 1.15, -1.35), eyeGlow, Enum.Material.Neon)
    kit.block("BrowL", Vector3.new(0.7, 0.12, 0.18), CFrame.new(-0.7, 1.4, -1.4) * CFrame.Angles(0, 0, math.rad(18)), Color3.fromRGB(40, 10, 50))
    kit.block("BrowR", Vector3.new(0.7, 0.12, 0.18), CFrame.new(0.7, 1.4, -1.4) * CFrame.Angles(0, 0, math.rad(-18)), Color3.fromRGB(40, 10, 50))

    kit.light(core, violet, 16, 2.4)
    kit.fire(core, Color3.fromRGB(180, 40, 255), 8)
    kit.commit()
end

return GwiMaFigure
