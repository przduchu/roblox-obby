--[[
    StageTouch.luau
    Wspólne podpięcie cash za etap — nie wybór geometrii.
]]

local Players = game:GetService("Players")

local StageTouch = {}

function StageTouch.grantOnTouch(part: BasePart, grantStageCash: (Player) -> ())
    part.Touched:Connect(function(other)
        local player = Players:GetPlayerFromCharacter(other.Parent)
        if player then
            grantStageCash(player)
        end
    end)
end

return StageTouch
