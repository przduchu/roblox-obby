--[[
    BeamWallPiece.luau (Factory Method — produkt etapu)
]]

local Players = game:GetService("Players")

local BeamWallPiece = {}

function BeamWallPiece.build(ctx)
    local wallModel = Instance.new("Model")
    wallModel.Name = "ObbyStage_" .. ctx.stage .. "_UpwardBeamWall"

    local beamWidth = ctx.platformSize.X * 2.0
    local beamThickness = 2.2
    local singleBeamHeight = 1.15

    local basePad = Instance.new("Part")
    basePad.Name = "ObbyStage_" .. ctx.stage
    basePad.Size = Vector3.new(beamWidth, 1.2, beamThickness + 2.0)
    basePad.Position = ctx.position
    basePad.Anchored = true
    basePad.CanCollide = true
    basePad.Material = Enum.Material.SmoothPlastic
    basePad.Color = ctx.color
    basePad.Parent = wallModel
    basePad.Touched:Connect(function(other)
        local player = Players:GetPlayerFromCharacter(other.Parent)
        if player then
            ctx.grantStageCash(player)
        end
    end)

    for beamIndex = 1, 4 do
        local beamY = ctx.position.Y + (beamIndex * singleBeamHeight) - 0.1
        local beamPart = Instance.new("Part")
        beamPart.Name = string.format("BeamLog_Upward_%d", beamIndex)
        beamPart.Size = Vector3.new(beamWidth, singleBeamHeight, beamThickness)
        beamPart.CFrame = CFrame.new(
            Vector3.new(ctx.position.X, beamY, ctx.position.Z),
            Vector3.new(ctx.position.X, beamY, ctx.position.Z) + ctx.dirVector
        )
        beamPart.Anchored = true
        beamPart.CanCollide = true
        beamPart.Material = Enum.Material.Wood
        beamPart.Color = Color3.fromRGB(155, 90, 40)
        beamPart.Parent = wallModel
    end

    wallModel.Parent = ctx.trackFolder
end

return BeamWallPiece
