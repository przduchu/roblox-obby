--[[
    Dobry potwór motywu Pikachu: Raichu (rywal z anime).
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local RaichuFigure = require(Shared:WaitForChild("sculpt"):WaitForChild("RaichuFigure"))

local Good = {}

function Good.attach(hitbox: BasePart)
    RaichuFigure.attach(hitbox)
end

return Good
