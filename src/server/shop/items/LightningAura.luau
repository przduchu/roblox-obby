local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))
local GadgetFolder = require(script.Parent.Parent:WaitForChild("GadgetFolder"))

local data = GameConfig.ShopItems.LightningAura

return {
    id = "LightningAura",
    name = data.Name,
    price = data.Price,
    color = data.Color,
    kioskOffset = Vector3.new(-1.4, 0.6, 7.0),
    equip = function(character: Model)
        local torso = select(1, BodyAttach.torsoAndHead(character))
        if not torso then
            return
        end
        GadgetFolder.clearChild(torso, "LightningAuraSparkles")
        local sparkles = Instance.new("Sparkles")
        sparkles.Name = "LightningAuraSparkles"
        sparkles.SparkleColor = data.Color
        sparkles.Parent = torso
    end,
}
