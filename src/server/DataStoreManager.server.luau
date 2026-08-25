--[[
    DataStoreManager.server.luau
    - Bezpieczna obsługa DataStore bez błędu StudioAccessToApisNotAllowed.
    - Jeśli dostęp do DataStore w Studio jest wyłączony, skrypt bezpiecznie używa pamięci lokalnej.
]]

local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")

local PlayerDataStore = nil
local success, err = pcall(function()
    PlayerDataStore = DataStoreService:GetDataStore("KPopDemonHunters_PikachuObby_v2")
end)

if not success then
    print("⚠️ [DATASTORE WARNING] DataStore service disabled in Studio API Settings. Using local session data.")
end

local function setupPlayerData(player: Player)
    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then
        leaderstats = Instance.new("Folder")
        leaderstats.Name = "leaderstats"
        leaderstats.Parent = player
    end

    local stage = leaderstats:FindFirstChild("Stage") or Instance.new("IntValue")
    stage.Name = "Stage"
    stage.Value = 1
    stage.Parent = leaderstats

    local cash = leaderstats:FindFirstChild("Cash") or Instance.new("IntValue")
    cash.Name = "Cash"
    cash.Value = 0
    cash.Parent = leaderstats

    local crystals = leaderstats:FindFirstChild("DemonCrystals") or Instance.new("IntValue")
    crystals.Name = "DemonCrystals"
    crystals.Value = 0
    crystals.Parent = leaderstats

    if PlayerDataStore then
        local dataKey = "Player_" .. player.UserId
        pcall(function()
            local savedData = PlayerDataStore:GetAsync(dataKey)
            if savedData then
                if savedData.Stage then stage.Value = savedData.Stage end
                if savedData.Cash then cash.Value = savedData.Cash end
                if savedData.DemonCrystals then crystals.Value = savedData.DemonCrystals end
            end
        end)
    end
end

local function savePlayerData(player: Player)
    if not PlayerDataStore then return end
    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then return end

    local stage = leaderstats:FindFirstChild("Stage")
    local cash = leaderstats:FindFirstChild("Cash")
    local crystals = leaderstats:FindFirstChild("DemonCrystals")

    local dataToSave = {
        Stage = stage and stage.Value or 1,
        Cash = cash and cash.Value or 0,
        DemonCrystals = crystals and crystals.Value or 0
    }

    local dataKey = "Player_" .. player.UserId
    pcall(function()
        PlayerDataStore:SetAsync(dataKey, dataToSave)
    end)
end

Players.PlayerAdded:Connect(setupPlayerData)
for _, p in ipairs(Players:GetPlayers()) do
    setupPlayerData(p)
end

Players.PlayerRemoving:Connect(savePlayerData)
game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        savePlayerData(player)
    end
end)
