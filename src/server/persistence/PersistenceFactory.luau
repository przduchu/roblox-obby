--[[
    PersistenceFactory.luau (Factory Method)
    Wybór backendu przy składaniu, nie w save/load gracza.
]]

local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local DataStoreBackend = require(script.Parent:WaitForChild("DataStoreBackend"))
local SessionBackend = require(script.Parent:WaitForChild("SessionBackend"))

local PersistenceFactory = {}

function PersistenceFactory.create()
    local ok, store = pcall(function()
        return DataStoreService:GetDataStore(GameConfig.DataStoreName)
    end)
    if ok and store then
        return DataStoreBackend.new(store)
    end
    warn("[PersistenceFactory] DataStore niedostępny, SessionBackend")
    return SessionBackend
end

return PersistenceFactory
