--[[
    CornerWedgePiece.luau (Factory Method) — narożny klin
]]

local StageTouch = require(script.Parent.Parent:WaitForChild("StageTouch"))

local CornerWedgePiece = {}

function CornerWedgePiece.build(ctx)
    local part = Instance.new("CornerWedgePart")
    part.Name = "ObbyStage_" .. ctx.stage
    part.Size = ctx.platformSize
    part.CFrame = CFrame.new(ctx.position, ctx.position + ctx.dirVector)
    part.Anchored = true
    part.CanCollide = true
    part.Material = Enum.Material.SmoothPlastic
    part.Color = ctx.color
    part.Parent = ctx.trackFolder
    StageTouch.grantOnTouch(part, ctx.grantStageCash)
end

return CornerWedgePiece
