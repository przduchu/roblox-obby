--[[
    MeowthFigure.luau
    Przeciwnik Pikachu z anime: Team Rocket Meowth
    (kremowy kot, koban na czole, czarne uszy, zwinięty ogon).
    Źródło: Bulbapedia / Pokémon the Series — archenemy Ash's Pikachu.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local FigureKit = require(Shared:WaitForChild("FigureKit"))

local cream = Color3.fromRGB(245, 220, 170)
local brown = Color3.fromRGB(140, 85, 40)
local gold = Color3.fromRGB(240, 190, 40)
local black = Color3.fromRGB(30, 25, 20)
local innerEar = Color3.fromRGB(180, 110, 55)
local eyeWhite = Color3.fromRGB(255, 255, 255)
local slit = Color3.fromRGB(20, 18, 16)

local MeowthFigure = {}

function MeowthFigure.attach(host: BasePart)
    local kit = FigureKit.open(host)

    local body = kit.ball("Body", Vector3.new(2.15, 2.05, 2.0), CFrame.new(0, -0.45, 0), cream)
    kit.ball("Head", Vector3.new(2.15, 1.95, 2.15), CFrame.new(0, 1.05, 0.08), cream)
    kit.block("Coin", Vector3.new(0.7, 0.7, 0.18), CFrame.new(0, 1.45, -0.95), gold, Enum.Material.Neon)

    kit.wedge("EarLeft", Vector3.new(0.32, 1.15, 0.7), CFrame.new(-0.7, 2.15, 0) * CFrame.Angles(0, 0, math.rad(-12)), black)
    kit.wedge("EarRight", Vector3.new(0.32, 1.15, 0.7), CFrame.new(0.7, 2.15, 0) * CFrame.Angles(0, 0, math.rad(12)), black)
    kit.wedge("EarInLeft", Vector3.new(0.2, 0.7, 0.4), CFrame.new(-0.7, 2.05, -0.08) * CFrame.Angles(0, 0, math.rad(-12)), innerEar)
    kit.wedge("EarInRight", Vector3.new(0.2, 0.7, 0.4), CFrame.new(0.7, 2.05, -0.08) * CFrame.Angles(0, 0, math.rad(12)), innerEar)

    kit.cylinder("WhiskerL1", Vector3.new(1.15, 0.08, 0.08), CFrame.new(-1.15, 1.05, -0.55) * CFrame.Angles(0, math.rad(20), math.rad(8)), cream)
    kit.cylinder("WhiskerL2", Vector3.new(1.15, 0.08, 0.08), CFrame.new(-1.15, 0.9, -0.55) * CFrame.Angles(0, math.rad(18), math.rad(-6)), cream)
    kit.cylinder("WhiskerR1", Vector3.new(1.15, 0.08, 0.08), CFrame.new(1.15, 1.05, -0.55) * CFrame.Angles(0, math.rad(-20), math.rad(-8)), cream)
    kit.cylinder("WhiskerR2", Vector3.new(1.15, 0.08, 0.08), CFrame.new(1.15, 0.9, -0.55) * CFrame.Angles(0, math.rad(-18), math.rad(6)), cream)

    kit.ball("EyeL", Vector3.new(0.48, 0.55, 0.22), CFrame.new(-0.38, 1.15, -0.95), eyeWhite)
    kit.ball("EyeR", Vector3.new(0.48, 0.55, 0.22), CFrame.new(0.38, 1.15, -0.95), eyeWhite)
    kit.block("SlitL", Vector3.new(0.08, 0.38, 0.12), CFrame.new(-0.38, 1.15, -1.05), slit)
    kit.block("SlitR", Vector3.new(0.08, 0.38, 0.12), CFrame.new(0.38, 1.15, -1.05), slit)
    kit.block("FangL", Vector3.new(0.12, 0.28, 0.12), CFrame.new(-0.18, 0.82, -1.0), eyeWhite)
    kit.block("FangR", Vector3.new(0.12, 0.28, 0.12), CFrame.new(0.18, 0.82, -1.0), eyeWhite)

    kit.cylinder("ArmL", Vector3.new(1.05, 0.48, 0.48), CFrame.new(-1.2, -0.15, 0.1) * CFrame.Angles(0, 0, math.rad(65)), cream)
    kit.cylinder("ArmR", Vector3.new(1.05, 0.48, 0.48), CFrame.new(1.2, -0.15, 0.1) * CFrame.Angles(0, 0, math.rad(-65)), cream)
    kit.ball("FootL", Vector3.new(0.65, 0.4, 0.8), CFrame.new(-0.5, -1.45, 0.12), cream)
    kit.ball("FootR", Vector3.new(0.65, 0.4, 0.8), CFrame.new(0.5, -1.45, 0.12), cream)
    kit.ball("ToeL", Vector3.new(0.4, 0.28, 0.4), CFrame.new(-0.5, -1.55, 0.4), brown)
    kit.ball("ToeR", Vector3.new(0.4, 0.28, 0.4), CFrame.new(0.5, -1.55, 0.4), brown)

    kit.cylinder("Tail", Vector3.new(1.5, 0.32, 0.32), CFrame.new(0.15, -0.35, 1.15) * CFrame.Angles(math.rad(40), math.rad(-15), 0), cream)
    kit.ball("TailCurl", Vector3.new(0.55, 0.55, 0.55), CFrame.new(0.45, 0.35, 1.55), brown)

    kit.light(body, gold, 10, 1.2)
    kit.fire(body, Color3.fromRGB(255, 0, 0), 5)
    kit.commit()
end

return MeowthFigure
