--[[
    PlatformPiece.luau (Factory Method — produkt etapu)
]]

local Players = game:GetService("Players")

local PlatformPiece = {}

function PlatformPiece.build(ctx)
    local part = Instance.new("Part")
    part.Name = "ObbyStage_" .. ctx.stage
    part.Size = ctx.platformSize
    part.Position = ctx.position
    part.Anchored = true
    part.CanCollide = true
    part.Material = Enum.Material.SmoothPlastic
    part.Color = ctx.color
    part.Parent = ctx.trackFolder
    part.Touched:Connect(function(other)
        local player = Players:GetPlayerFromCharacter(other.Parent)
        if player then
            ctx.grantStageCash(player)
        end
    end)
end

return PlatformPiece
