--[[
    Dobry potwór motywu K-pop: Saja Boy / Jinu (rywal HUNTR/X).
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local SajaIdolFigure = require(Shared:WaitForChild("sculpt"):WaitForChild("SajaIdolFigure"))

local Good = {}

function Good.attach(hitbox: BasePart)
    SajaIdolFigure.attach(hitbox)
end

return Good
