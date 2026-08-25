--[[
    RampPiece.luau (Factory Method) — pojedyncza rampa (WedgePart)
]]

local StageTouch = require(script.Parent.Parent:WaitForChild("StageTouch"))

local RampPiece = {}

function RampPiece.build(ctx)
    local part = Instance.new("WedgePart")
    part.Name = "ObbyStage_" .. ctx.stage
    part.Size = Vector3.new(ctx.platformSize.X, ctx.platformSize.Y * 2.4, ctx.platformSize.Z)
    part.CFrame = CFrame.new(ctx.position, ctx.position + ctx.dirVector)
    part.Anchored = true
    part.CanCollide = true
    part.Material = Enum.Material.SmoothPlastic
    part.Color = ctx.color
    part.Parent = ctx.trackFolder
    StageTouch.grantOnTouch(part, ctx.grantStageCash)
end

return RampPiece
