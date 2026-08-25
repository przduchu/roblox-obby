--[[
    TrianglePiece.luau (Factory Method — produkt etapu)
]]

local Players = game:GetService("Players")

local TrianglePiece = {}

function TrianglePiece.build(ctx)
    local triSize = Vector3.new(ctx.platformSize.X * 0.85, ctx.platformSize.Y, ctx.platformSize.Z * 1.1)
    local leftTri = Instance.new("WedgePart")
    leftTri.Name = "ObbyStage_" .. ctx.stage .. "_LeftTri"
    leftTri.Size = triSize
    leftTri.CFrame = CFrame.new(ctx.position - (ctx.rightVector * 4.8), ctx.position - (ctx.rightVector * 4.8) + ctx.dirVector)
    leftTri.Anchored = true
    leftTri.CanCollide = true
    leftTri.Material = Enum.Material.SmoothPlastic
    leftTri.Color = ctx.color
    leftTri.Parent = ctx.trackFolder

    local rightTri = Instance.new("WedgePart")
    rightTri.Name = "ObbyStage_" .. ctx.stage .. "_RightTri"
    rightTri.Size = triSize
    rightTri.CFrame = CFrame.new(ctx.position + (ctx.rightVector * 4.8), ctx.position + (ctx.rightVector * 4.8) + ctx.dirVector)
    rightTri.Anchored = true
    rightTri.CanCollide = true
    rightTri.Material = Enum.Material.SmoothPlastic
    rightTri.Color = ctx.color
    rightTri.Parent = ctx.trackFolder

    local function onTouch(other)
        local player = Players:GetPlayerFromCharacter(other.Parent)
        if player then
            ctx.grantStageCash(player)
        end
    end
    leftTri.Touched:Connect(onTouch)
    rightTri.Touched:Connect(onTouch)
end

return TrianglePiece
