local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))
local GadgetFolder = require(script.Parent.Parent:WaitForChild("GadgetFolder"))

local data = GameConfig.ShopItems.SparkTrail

return {
    id = "SparkTrail",
    name = data.Name,
    price = data.Price,
    color = data.Color,
    kioskOffset = Vector3.new(-4.2, 0.6, 7.0),
    equip = function(character: Model)
        local torso = select(1, BodyAttach.torsoAndHead(character))
        if not torso then
            return
        end
        GadgetFolder.clearChild(torso, "SparkTrailSparkles")
        local sparkles = Instance.new("Sparkles")
        sparkles.Name = "SparkTrailSparkles"
        sparkles.SparkleColor = data.Color
        sparkles.Parent = torso
    end,
}
