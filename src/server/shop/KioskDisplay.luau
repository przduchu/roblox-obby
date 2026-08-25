--[[
    KioskDisplay.luau
    Wspólne spawny części witryny — nie wybór algorytmu.
]]

local KioskDisplay = {}

function KioskDisplay.neonPart(parent: Instance, name: string, size: Vector3, cframe: CFrame, color: Color3): Part
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.CFrame = cframe
    part.Anchored = true
    part.CanCollide = false
    part.CastShadow = false
    part.Material = Enum.Material.Neon
    part.Color = color
    part.Parent = parent
    return part
end

function KioskDisplay.sparkles(parent: Instance, name: string, color: Color3): Sparkles
    local sparkles = Instance.new("Sparkles")
    sparkles.Name = name
    sparkles.SparkleColor = color
    sparkles.Parent = parent
    return sparkles
end

return KioskDisplay
