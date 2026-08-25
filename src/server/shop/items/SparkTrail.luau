local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))
local GadgetFolder = require(script.Parent.Parent:WaitForChild("GadgetFolder"))
local KioskDisplay = require(script.Parent.Parent:WaitForChild("KioskDisplay"))

local data = GameConfig.ShopItems.SparkTrail

return {
    id = "SparkTrail",
    name = data.Name,
    price = data.Price,
    color = data.Color,
    kioskOffset = Vector3.new(-4.2, 3.35, 0.2),
    equip = function(character: Model)
        local torso = select(1, BodyAttach.torsoAndHead(character))
        if not torso then
            return
        end
        GadgetFolder.clearChild(torso, "SparkTrailSparkles")
        KioskDisplay.sparkles(torso, "SparkTrailSparkles", data.Color)
    end,
    display = function(parent: Instance, cframe: CFrame)
        local orb = KioskDisplay.neonPart(parent, "SparkTrail", Vector3.new(1.2, 1.2, 1.2), cframe, data.Color)
        orb.Shape = Enum.PartType.Ball
        KioskDisplay.sparkles(orb, "SparkTrailSparkles", data.Color)
    end,
}
