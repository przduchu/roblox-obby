--[[
    SajaIdolFigure.luau
    Saja Boys / Jinu w formie idola-demona (rywal HUNTR/X).
    Czarne grzywki, fioletowa skóra, złote szparowe oczy, czarny strój, pazury.
    Źródło: KPop Demon Hunters Wiki (Jinu demon form).
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local FigureKit = require(Shared:WaitForChild("FigureKit"))

local skin = Color3.fromRGB(175, 140, 195)
local hair = Color3.fromRGB(18, 16, 22)
local gold = Color3.fromRGB(255, 210, 60)
local black = Color3.fromRGB(22, 18, 28)
local mark = GameConfig.Themes.NeonIdol.OutfitColor
local white = Color3.fromRGB(255, 255, 255)

local SajaIdolFigure = {}

function SajaIdolFigure.attach(host: BasePart)
    local kit = FigureKit.open(host)

    local torso = kit.block("Torso", Vector3.new(1.65, 1.95, 0.9), CFrame.new(0, 0.2, 0), black)
    kit.block("MarkChest", Vector3.new(1.2, 0.18, 0.92), CFrame.new(0, 0.55, -0.02), mark, Enum.Material.Neon)
    kit.ball("Head", Vector3.new(1.5, 1.55, 1.5), CFrame.new(0, 1.75, 0), skin)

    kit.block("HairCap", Vector3.new(1.6, 0.55, 1.6), CFrame.new(0, 2.35, 0.08), hair)
    kit.block("BangsL", Vector3.new(0.45, 0.85, 0.4), CFrame.new(-0.4, 1.95, -0.55) * CFrame.Angles(0, 0, math.rad(12)), hair)
    kit.block("BangsR", Vector3.new(0.45, 0.85, 0.4), CFrame.new(0.4, 1.95, -0.55) * CFrame.Angles(0, 0, math.rad(-12)), hair)
    kit.block("CurtainL", Vector3.new(0.28, 1.15, 0.35), CFrame.new(-0.75, 1.55, 0.05), hair)
    kit.block("CurtainR", Vector3.new(0.28, 1.15, 0.35), CFrame.new(0.75, 1.55, 0.05), hair)

    kit.ball("EyeL", Vector3.new(0.32, 0.22, 0.16), CFrame.new(-0.28, 1.78, -0.7), gold, Enum.Material.Neon)
    kit.ball("EyeR", Vector3.new(0.32, 0.22, 0.16), CFrame.new(0.28, 1.78, -0.7), gold, Enum.Material.Neon)
    kit.block("PupilL", Vector3.new(0.06, 0.2, 0.08), CFrame.new(-0.28, 1.78, -0.78), Color3.fromRGB(20, 15, 10))
    kit.block("PupilR", Vector3.new(0.06, 0.2, 0.08), CFrame.new(0.28, 1.78, -0.78), Color3.fromRGB(20, 15, 10))
    kit.ball("FangL", Vector3.new(0.12, 0.18, 0.12), CFrame.new(-0.12, 1.42, -0.7), white)
    kit.ball("FangR", Vector3.new(0.12, 0.18, 0.12), CFrame.new(0.12, 1.42, -0.7), white)

    kit.cylinder("ArmL", Vector3.new(1.55, 0.42, 0.42), CFrame.new(-1.15, 0.25, 0) * CFrame.Angles(0, 0, math.rad(72)), skin)
    kit.cylinder("ArmR", Vector3.new(1.55, 0.42, 0.42), CFrame.new(1.15, 0.25, 0) * CFrame.Angles(0, 0, math.rad(-72)), skin)
    kit.block("MarkArmL", Vector3.new(0.2, 0.9, 0.2), CFrame.new(-1.35, 0.35, 0) * CFrame.Angles(0, 0, math.rad(72)), mark, Enum.Material.Neon)
    kit.block("MarkArmR", Vector3.new(0.2, 0.9, 0.2), CFrame.new(1.35, 0.35, 0) * CFrame.Angles(0, 0, math.rad(-72)), mark, Enum.Material.Neon)
    kit.wedge("ClawL", Vector3.new(0.22, 0.4, 0.45), CFrame.new(-1.7, 0.55, -0.15), mark, Enum.Material.Neon)
    kit.wedge("ClawR", Vector3.new(0.22, 0.4, 0.45), CFrame.new(1.7, 0.55, -0.15), mark, Enum.Material.Neon)

    kit.cylinder("LegL", Vector3.new(1.25, 0.48, 0.48), CFrame.new(-0.4, -1.4, 0) * CFrame.Angles(0, 0, math.rad(90)), black)
    kit.cylinder("LegR", Vector3.new(1.25, 0.48, 0.48), CFrame.new(0.4, -1.4, 0) * CFrame.Angles(0, 0, math.rad(90)), black)
    kit.block("BootL", Vector3.new(0.5, 0.4, 0.8), CFrame.new(-0.4, -2.15, 0.12), black)
    kit.block("BootR", Vector3.new(0.5, 0.4, 0.8), CFrame.new(0.4, -2.15, 0.12), black)

    kit.light(torso, gold, 11, 1.4)
    kit.sparkles(torso, Color3.fromRGB(100, 255, 150))
    kit.commit()
end

return SajaIdolFigure
