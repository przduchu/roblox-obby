local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))
local GadgetFolder = require(script.Parent.Parent:WaitForChild("GadgetFolder"))

local data = GameConfig.ShopItems.NeonWings

return {
    id = "NeonWings",
    name = data.Name,
    price = data.Price,
    color = data.Color,
    kioskOffset = Vector3.new(1.4, 0.6, 7.0),
    equip = function(character: Model)
        local torso = select(1, BodyAttach.torsoAndHead(character))
        if not torso then
            return
        end
        local folder = GadgetFolder.of(character)
        GadgetFolder.clearChild(folder, "NeonWingLeft")
        GadgetFolder.clearChild(folder, "NeonWingRight")
        local left = Instance.new("Part")
        left.Name = "NeonWingLeft"
        left.Size = Vector3.new(0.3, 2.5, 1.2)
        left.Color = data.Color
        left.Material = Enum.Material.Neon
        left.CanCollide = false
        left.Parent = folder
        BodyAttach.weld(torso, left, CFrame.new(-1.2, 0.5, 0.6) * CFrame.Angles(0, math.rad(-25), math.rad(20)))
        local right = Instance.new("Part")
        right.Name = "NeonWingRight"
        right.Size = Vector3.new(0.3, 2.5, 1.2)
        right.Color = data.Color
        right.Material = Enum.Material.Neon
        right.CanCollide = false
        right.Parent = folder
        BodyAttach.weld(torso, right, CFrame.new(1.2, 0.5, 0.6) * CFrame.Angles(0, math.rad(25), math.rad(-20)))
    end,
}
