--[[
    CylinderPiece.luau (Factory Method) — okrągła tarcza
]]

local StageTouch = require(script.Parent.Parent:WaitForChild("StageTouch"))

local CylinderPiece = {}

function CylinderPiece.build(ctx)
    local part = Instance.new("Part")
    part.Name = "ObbyStage_" .. ctx.stage
    part.Shape = Enum.PartType.Cylinder
    part.Size = Vector3.new(ctx.platformSize.Y, ctx.platformSize.X, ctx.platformSize.X)
    part.CFrame = CFrame.new(ctx.position) * CFrame.Angles(0, 0, math.rad(90))
    part.Anchored = true
    part.CanCollide = true
    part.Material = Enum.Material.SmoothPlastic
    part.Color = ctx.color
    part.Parent = ctx.trackFolder
    StageTouch.grantOnTouch(part, ctx.grantStageCash)
end

return CylinderPiece
