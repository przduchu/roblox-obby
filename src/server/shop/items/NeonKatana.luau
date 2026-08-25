local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))
local GadgetFolder = require(script.Parent.Parent:WaitForChild("GadgetFolder"))

local data = GameConfig.ShopItems.NeonKatana

return {
    id = "NeonKatana",
    name = data.Name,
    price = data.Price,
    color = data.Color,
    kioskOffset = Vector3.new(7.0, 0.6, 7.0),
    equip = function(character: Model)
        local torso = select(1, BodyAttach.torsoAndHead(character))
        if not torso then
            return
        end
        local folder = GadgetFolder.of(character)
        GadgetFolder.clearChild(folder, "NeonKatana")
        local katana = Instance.new("Part")
        katana.Name = "NeonKatana"
        katana.Size = Vector3.new(0.3, 4, 0.4)
        katana.Color = data.Color
        katana.Material = Enum.Material.Neon
        katana.CanCollide = false
        katana.Parent = folder
        BodyAttach.weld(torso, katana, CFrame.new(0.4, 0.2, 0.7) * CFrame.Angles(0, 0, math.rad(-45)))
    end,
}
