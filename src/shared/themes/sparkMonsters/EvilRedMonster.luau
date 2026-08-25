--[[
    Zły potwór motywu Pikachu: Meowth z Team Rocket.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local MeowthFigure = require(Shared:WaitForChild("sculpt"):WaitForChild("MeowthFigure"))

local Evil = {}

function Evil.attach(hitbox: BasePart)
    MeowthFigure.attach(hitbox)
end

return Evil
