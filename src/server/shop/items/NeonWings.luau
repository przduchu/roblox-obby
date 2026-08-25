local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))
local GadgetFolder = require(script.Parent.Parent:WaitForChild("GadgetFolder"))

local data = GameConfig.ShopItems.NeonWings

local function makeWing(parent: Instance, name: string): Part
    local wing = Instance.new("Part")
    wing.Name = name
    wing.Size = Vector3.new(0.3, 2.5, 1.2)
    wing.Color = data.Color
    wing.Material = Enum.Material.Neon
    wing.CanCollide = false
    wing.Parent = parent
    return wing
end

return {
    id = "NeonWings",
    name = data.Name,
    price = data.Price,
    color = data.Color,
    kioskOffset = Vector3.new(1.4, 3.95, 0.2),
    equip = function(character: Model)
        local torso = select(1, BodyAttach.torsoAndHead(character))
        if not torso then
            return
        end
        local folder = GadgetFolder.of(character)
        GadgetFolder.clearChild(folder, "NeonWingLeft")
        GadgetFolder.clearChild(folder, "NeonWingRight")
        local left = makeWing(folder, "NeonWingLeft")
        BodyAttach.weld(torso, left, CFrame.new(-1.2, 0.5, 0.6) * CFrame.Angles(0, math.rad(-25), math.rad(20)))
        local right = makeWing(folder, "NeonWingRight")
        BodyAttach.weld(torso, right, CFrame.new(1.2, 0.5, 0.6) * CFrame.Angles(0, math.rad(25), math.rad(-20)))
    end,
    display = function(parent: Instance, cframe: CFrame)
        local left = makeWing(parent, "NeonWingLeft")
        left.Anchored = true
        left.CastShadow = false
        left.CFrame = cframe * CFrame.new(-0.7, 0, 0) * CFrame.Angles(0, math.rad(-25), math.rad(20))
        local right = makeWing(parent, "NeonWingRight")
        right.Anchored = true
        right.CastShadow = false
        right.CFrame = cframe * CFrame.new(0.7, 0, 0) * CFrame.Angles(0, math.rad(25), math.rad(-20))
    end,
}
