--[[
    DiamondPiece.luau (Factory Method) — romb (obrócony prostopadłościan)
]]

local StageTouch = require(script.Parent.Parent:WaitForChild("StageTouch"))

local DiamondPiece = {}

function DiamondPiece.build(ctx)
    local part = Instance.new("Part")
    part.Name = "ObbyStage_" .. ctx.stage
    part.Size = ctx.platformSize
    part.CFrame = CFrame.new(ctx.position, ctx.position + ctx.dirVector) * CFrame.Angles(0, math.rad(45), 0)
    part.Anchored = true
    part.CanCollide = true
    part.Material = Enum.Material.SmoothPlastic
    part.Color = ctx.color
    part.Parent = ctx.trackFolder
    StageTouch.grantOnTouch(part, ctx.grantStageCash)
end

return DiamondPiece
