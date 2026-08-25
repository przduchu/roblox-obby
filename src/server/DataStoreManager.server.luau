--[[
    DataStoreManager.server.luau
    Jedyny twórca leaderstats. Zapisuje cash, stage, kupony, motyw i unlocki.
]]

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local GameEvents = require(Shared:WaitForChild("GameEvents"))
local PlayerStats = require(script.Parent:WaitForChild("PlayerStats"))

local PlayerDataStore = nil
local storeOk, storeErr = pcall(function()
    PlayerDataStore = DataStoreService:GetDataStore(GameConfig.DataStoreName)
end)
if not storeOk then
    warn("[DataStore] Niedostępny w tym środowisku: " .. tostring(storeErr))
end

local function setupPlayerData(player: Player)
    PlayerStats.ensure(player)
    if not player:GetAttribute("SelectedTheme") then
        player:SetAttribute("SelectedTheme", GameConfig.DefaultTheme)
    end

    if not PlayerDataStore then
        return
    end

    task.spawn(function()
        local ok, saved = pcall(function()
            return PlayerDataStore:GetAsync("Player_" .. player.UserId)
        end)
        if ok then
            PlayerStats.applySaved(player, saved)
            GameEvents.emit("ThemeChanged", player, player:GetAttribute("SelectedTheme") or GameConfig.DefaultTheme)
        else
            warn("[DataStore] GetAsync failed for " .. player.Name)
        end
    end)
end

local function savePlayerData(player: Player)
    if not PlayerDataStore then
        return
    end
    local payload = PlayerStats.snapshot(player)
    pcall(function()
        PlayerDataStore:SetAsync("Player_" .. player.UserId, payload)
    end)
end

Players.PlayerAdded:Connect(setupPlayerData)
for _, player in ipairs(Players:GetPlayers()) do
    setupPlayerData(player)
end

Players.PlayerRemoving:Connect(savePlayerData)
game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        savePlayerData(player)
    end
    if PlayerDataStore then
        task.wait(2)
    end
end)
