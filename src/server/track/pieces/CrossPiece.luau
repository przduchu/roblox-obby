--[[
    CrossPiece.luau (Factory Method) — plus z dwóch prostopadłościanów
]]

local StageTouch = require(script.Parent.Parent:WaitForChild("StageTouch"))

local CrossPiece = {}

function CrossPiece.build(ctx)
    local look = CFrame.new(ctx.position, ctx.position + ctx.dirVector)

    local along = Instance.new("Part")
    along.Name = "ObbyStage_" .. ctx.stage
    along.Size = Vector3.new(ctx.platformSize.X * 0.38, ctx.platformSize.Y, ctx.platformSize.Z)
    along.CFrame = look
    along.Anchored = true
    along.CanCollide = true
    along.Material = Enum.Material.SmoothPlastic
    along.Color = ctx.color
    along.Parent = ctx.trackFolder
    StageTouch.grantOnTouch(along, ctx.grantStageCash)

    local across = Instance.new("Part")
    across.Name = "ObbyStage_" .. ctx.stage .. "_CrossArm"
    across.Size = Vector3.new(ctx.platformSize.X, ctx.platformSize.Y, ctx.platformSize.Z * 0.38)
    across.CFrame = look
    across.Anchored = true
    across.CanCollide = true
    across.Material = Enum.Material.SmoothPlastic
    across.Color = ctx.color
    across.Parent = ctx.trackFolder
    StageTouch.grantOnTouch(across, ctx.grantStageCash)
end

return CrossPiece
