--[[
    PieceSelector.luau (Chain of Responsibility)
    Każda reguła sama wie, czy pasuje. Nowa geometria = nowy plik reguły, dopinany do łańcucha.
]]

local pieces = script.Parent:WaitForChild("pieces")
local BeamWallPiece = require(pieces:WaitForChild("BeamWallPiece"))
local RampPiece = require(pieces:WaitForChild("RampPiece"))
local SpherePiece = require(pieces:WaitForChild("SpherePiece"))
local CylinderPiece = require(pieces:WaitForChild("CylinderPiece"))
local CornerWedgePiece = require(pieces:WaitForChild("CornerWedgePiece"))
local TrianglePiece = require(pieces:WaitForChild("TrianglePiece"))
local DiamondPiece = require(pieces:WaitForChild("DiamondPiece"))
local CrossPiece = require(pieces:WaitForChild("CrossPiece"))
local PlatformPiece = require(pieces:WaitForChild("PlatformPiece"))

local chain = {
    {
        match = function(ctx)
            return ctx.tier == 3 and ctx.stage % 7 == 0
        end,
        piece = BeamWallPiece,
    },
    {
        match = function(ctx)
            return ctx.stage % 7 == 0
        end,
        piece = RampPiece,
    },
    {
        match = function(ctx)
            return ctx.stage % 7 == 1
        end,
        piece = SpherePiece,
    },
    {
        match = function(ctx)
            return ctx.stage % 7 == 2
        end,
        piece = CylinderPiece,
    },
    {
        match = function(ctx)
            return ctx.stage % 7 == 3
        end,
        piece = CornerWedgePiece,
    },
    {
        match = function(ctx)
            return ctx.stage % 7 == 4
        end,
        piece = TrianglePiece,
    },
    {
        match = function(ctx)
            return ctx.stage % 7 == 5
        end,
        piece = DiamondPiece,
    },
    {
        match = function(ctx)
            return ctx.stage % 7 == 6
        end,
        piece = CrossPiece,
    },
    {
        match = function(_ctx)
            return true
        end,
        piece = PlatformPiece,
    },
}

local PieceSelector = {}

function PieceSelector.select(ctx)
    for _, rule in ipairs(chain) do
        if rule.match(ctx) then
            return rule.piece
        end
    end
    error("PieceSelector: łańcuch nie zwrócił produktu")
end

return PieceSelector
