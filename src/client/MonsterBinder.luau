--[[
    MonsterBinder.luau
    Hitbox z serwera + wygląd z Theme.monsters (katalog, nie switch motywu).
]]

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local ThemeCatalog = require(Shared:WaitForChild("ThemeCatalog"))

local MonsterBinder = {}

local function currentTheme()
    local player = Players.LocalPlayer
    return ThemeCatalog:tryGet(player:GetAttribute("SelectedTheme") :: any)
        or ThemeCatalog:get(GameConfig.DefaultTheme)
end

local function dress(instance: Instance)
    if not instance:IsA("BasePart") then
        return
    end
    local visual = currentTheme().monsters:tryGet(instance.Name)
    if visual == nil then
        return
    end
    visual.attach(instance)
end

local function dressTrack()
    local folder = Workspace:FindFirstChild("DynamicObbyTrack")
    if folder == nil then
        return
    end
    for _, desc in ipairs(folder:GetDescendants()) do
        dress(desc)
    end
end

function MonsterBinder.start()
    local player = Players.LocalPlayer
    dressTrack()
    Workspace.DescendantAdded:Connect(function(instance)
        task.defer(dress, instance)
    end)
    player:GetAttributeChangedSignal("SelectedTheme"):Connect(dressTrack)
end

return MonsterBinder
