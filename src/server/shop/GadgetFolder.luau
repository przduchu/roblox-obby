--[[
    GadgetFolder.luau
]]

local GadgetFolder = {}

function GadgetFolder.of(character: Model): Model
    local folder = character:FindFirstChild("EquippedGadgets")
    if folder and folder:IsA("Model") then
        return folder
    end
    if folder then
        folder:Destroy()
    end
    local model = Instance.new("Model")
    model.Name = "EquippedGadgets"
    model.Parent = character
    return model
end

function GadgetFolder.clearChild(parent: Instance, name: string)
    local existing = parent:FindFirstChild(name)
    if existing then
        existing:Destroy()
    end
end

return GadgetFolder
