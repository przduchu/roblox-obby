local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local BodyAttach = require(Shared:WaitForChild("BodyAttach"))
local GadgetFolder = require(script.Parent.Parent:WaitForChild("GadgetFolder"))

local data = GameConfig.ShopItems.IdolCrown

return {
    id = "IdolCrown",
    name = data.Name,
    price = data.Price,
    color = data.Color,
    kioskOffset = Vector3.new(4.2, 0.6, 7.0),
    equip = function(character: Model)
        local torso, head = BodyAttach.torsoAndHead(character)
        if not head then
            return
        end
        local folder = GadgetFolder.of(character)
        GadgetFolder.clearChild(folder, "IdolCrown")
        local crown = Instance.new("Part")
        crown.Name = "IdolCrown"
        crown.Size = Vector3.new(1.4, 0.8, 1.4)
        crown.Color = data.Color
        crown.Material = Enum.Material.Neon
        crown.CanCollide = false
        crown.Parent = folder
        BodyAttach.weld(head, crown, CFrame.new(0, 0.9, 0))
    end,
}
