--[[
    SpherePiece.luau (Factory Method) — kula
]]

local StageTouch = require(script.Parent.Parent:WaitForChild("StageTouch"))

local SpherePiece = {}

function SpherePiece.build(ctx)
    local diameter = math.min(ctx.platformSize.X, ctx.platformSize.Z)
    local part = Instance.new("Part")
    part.Name = "ObbyStage_" .. ctx.stage
    part.Shape = Enum.PartType.Ball
    part.Size = Vector3.new(diameter, diameter, diameter)
    part.Position = ctx.position
    part.Anchored = true
    part.CanCollide = true
    part.Material = Enum.Material.SmoothPlastic
    part.Color = ctx.color
    part.Parent = ctx.trackFolder
    StageTouch.grantOnTouch(part, ctx.grantStageCash)
end

return SpherePiece
