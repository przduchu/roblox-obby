--[[
    PikachuFigure.luau
    3D chibi: kula ciała, głowa, uszy z czubkami, pysk, piorunowy ogon.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local FigureKit = require(Shared:WaitForChild("FigureKit"))

local data = GameConfig.Themes.Spark
local yellow = data.OutfitColor
local bolt = data.SecondaryColor
local cheek = Color3.fromRGB(255, 30, 30)
local tip = Color3.fromRGB(30, 25, 20)
local eye = Color3.fromRGB(20, 18, 16)
local white = Color3.fromRGB(255, 255, 255)
local brown = Color3.fromRGB(90, 55, 25)

local PikachuFigure = {}

function PikachuFigure.attach(host: BasePart, scale: number?)
    local s = scale or 1
    local function sz(x: number, y: number, z: number): Vector3
        return Vector3.new(x * s, y * s, z * s)
    end
    local function at(x: number, y: number, z: number): CFrame
        return CFrame.new(x * s, y * s, z * s)
    end

    local kit = FigureKit.open(host)

    local body = kit.ball("Body", sz(2.7, 2.5, 2.6), at(0, -0.35, 0), yellow)
    kit.ball("Head", sz(2.05, 2.0, 2.05), at(0, 1.15, 0.12), yellow)

    kit.wedge("EarLeft", sz(0.38, 1.85, 0.7), at(-0.62, 2.35, 0.05) * CFrame.Angles(0, math.rad(12), math.rad(-18)), yellow)
    kit.wedge("EarRight", sz(0.38, 1.85, 0.7), at(0.62, 2.35, 0.05) * CFrame.Angles(0, math.rad(-12), math.rad(18)), yellow)
    kit.wedge("EarTipLeft", sz(0.32, 0.55, 0.45), at(-0.82, 3.2, 0.05) * CFrame.Angles(0, math.rad(12), math.rad(-18)), tip)
    kit.wedge("EarTipRight", sz(0.32, 0.55, 0.45), at(0.82, 3.2, 0.05) * CFrame.Angles(0, math.rad(-12), math.rad(18)), tip)

    kit.ball("CheekLeft", sz(0.55, 0.55, 0.28), at(-0.72, 0.95, -0.78), cheek, Enum.Material.Neon)
    kit.ball("CheekRight", sz(0.55, 0.55, 0.28), at(0.72, 0.95, -0.78), cheek, Enum.Material.Neon)
    kit.ball("EyeLeft", sz(0.38, 0.48, 0.22), at(-0.38, 1.22, -0.92), eye)
    kit.ball("EyeRight", sz(0.38, 0.48, 0.22), at(0.38, 1.22, -0.92), eye)
    kit.ball("ShineLeft", sz(0.16, 0.16, 0.12), at(-0.32, 1.34, -1.0), white)
    kit.ball("ShineRight", sz(0.16, 0.16, 0.12), at(0.44, 1.34, -1.0), white)
    kit.ball("Nose", sz(0.18, 0.14, 0.14), at(0, 1.02, -1.02), eye)
    kit.block("Mouth", sz(0.35, 0.08, 0.08), at(0, 0.88, -1.0), eye)

    kit.cylinder("ArmLeft", sz(1.15, 0.55, 0.55), at(-1.35, -0.15, 0.15) * CFrame.Angles(0, 0, math.rad(70)), yellow)
    kit.cylinder("ArmRight", sz(1.15, 0.55, 0.55), at(1.35, -0.15, 0.15) * CFrame.Angles(0, 0, math.rad(-70)), yellow)
    kit.ball("FootLeft", sz(0.7, 0.45, 0.85), at(-0.55, -1.55, 0.15), brown)
    kit.ball("FootRight", sz(0.7, 0.45, 0.85), at(0.55, -1.55, 0.15), brown)

    kit.block("TailBase", sz(0.28, 1.35, 0.45), at(0.15, -0.2, 1.15) * CFrame.Angles(math.rad(28), math.rad(-8), 0), bolt, Enum.Material.Neon)
    kit.wedge("TailBolt", sz(0.32, 0.9, 1.35), at(0.35, 0.75, 1.55) * CFrame.Angles(0, math.rad(20), math.rad(55)), bolt, Enum.Material.Neon)

    kit.light(body, yellow, 12 * s, 1.4)
    kit.sparkles(body, Color3.fromRGB(100, 255, 150))
    kit.commit()
end

return PikachuFigure
