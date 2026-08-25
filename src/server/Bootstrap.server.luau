--[[
    Bootstrap.server.luau (Composition Root)
    Tu składa się strategie, fabryki i bridge. Nie ma tu wyboru algorytmu przez flagi.
]]

local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local PersistenceFactory = require(script.Parent:WaitForChild("persistence"):WaitForChild("PersistenceFactory"))
local PlayerPersistence = require(script.Parent:WaitForChild("services"):WaitForChild("PlayerPersistence"))
local OutfitService = require(script.Parent:WaitForChild("services"):WaitForChild("OutfitService"))
local CheckpointService = require(script.Parent:WaitForChild("services"):WaitForChild("CheckpointService"))
local SoundtrackService = require(script.Parent:WaitForChild("services"):WaitForChild("SoundtrackService"))
local AtmosphereService = require(script.Parent:WaitForChild("services"):WaitForChild("AtmosphereService"))
local ObstacleService = require(script.Parent:WaitForChild("services"):WaitForChild("ObstacleService"))
local LobbyBuilder = require(script.Parent:WaitForChild("lobby"):WaitForChild("LobbyBuilder"))
local TrackDirector = require(script.Parent:WaitForChild("track"):WaitForChild("TrackDirector"))

ReplicatedStorage:SetAttribute("CurrentDifficulty", GameConfig.DefaultDifficulty)

local backend = PersistenceFactory.create()
PlayerPersistence.start(backend)
AtmosphereService.start()
SoundtrackService.start()
LobbyBuilder.build()
TrackDirector.start()
CheckpointService.start()
OutfitService.start()
ObstacleService.start()

if RunService:IsStudio() then
    require(script.Parent:WaitForChild("services"):WaitForChild("StudioDiagnostic")).run()
end
