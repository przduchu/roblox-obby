local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))
local GadgetFolder = require(script.Parent.Parent:WaitForChild("GadgetFolder"))

local data = GameConfig.ShopItems.SparkBolt

local function makeBolt(parent: Instance): Part
    local bolt = Instance.new("Part")
    bolt.Name = "SparkBolt"
    bolt.Size = Vector3.new(0.4, 2.2, 0.4)
    bolt.Color = data.Color
    bolt.Material = Enum.Material.Neon
    bolt.CanCollide = false
    bolt.Parent = parent
    return bolt
end

return {
    id = "SparkBolt",
    name = data.Name,
    price = data.Price,
    color = data.Color,
    kioskOffset = Vector3.new(-7.0, 3.8, 0.2),
    equip = function(character: Model)
        local torso = select(1, BodyAttach.torsoAndHead(character))
        if not torso then
            return
        end
        local folder = GadgetFolder.of(character)
        GadgetFolder.clearChild(folder, "SparkBolt")
        local bolt = makeBolt(folder)
        BodyAttach.weld(torso, bolt, CFrame.new(0, 0.2, 0.85) * CFrame.Angles(math.rad(25), 0, 0))
    end,
    display = function(parent: Instance, cframe: CFrame)
        local bolt = makeBolt(parent)
        bolt.Anchored = true
        bolt.CastShadow = false
        bolt.CFrame = cframe * CFrame.Angles(math.rad(25), 0, 0)
    end,
}
