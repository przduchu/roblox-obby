local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))
local GadgetFolder = require(script.Parent.Parent:WaitForChild("GadgetFolder"))
local KioskDisplay = require(script.Parent.Parent:WaitForChild("KioskDisplay"))

local data = GameConfig.ShopItems.LightningAura

return {
    id = "LightningAura",
    name = data.Name,
    price = data.Price,
    color = data.Color,
    kioskOffset = Vector3.new(-1.4, 3.5, 0.2),
    equip = function(character: Model)
        local torso = select(1, BodyAttach.torsoAndHead(character))
        if not torso then
            return
        end
        GadgetFolder.clearChild(torso, "LightningAuraSparkles")
        KioskDisplay.sparkles(torso, "LightningAuraSparkles", data.Color)
    end,
    display = function(parent: Instance, cframe: CFrame)
        local orb = KioskDisplay.neonPart(parent, "LightningAura", Vector3.new(1.6, 1.6, 1.6), cframe, data.Color)
        orb.Shape = Enum.PartType.Ball
        orb.Transparency = 0.25
        KioskDisplay.sparkles(orb, "LightningAuraSparkles", data.Color)
    end,
}
