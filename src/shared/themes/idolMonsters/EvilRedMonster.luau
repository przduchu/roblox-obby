--[[
    Zły potwór motywu K-pop: Gwi-Ma (król demonów).
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GwiMaFigure = require(Shared:WaitForChild("sculpt"):WaitForChild("GwiMaFigure"))

local Evil = {}

function Evil.attach(hitbox: BasePart)
    GwiMaFigure.attach(hitbox)
end

return Evil
