--[[
    PieceSelector.luau (Chain of Responsibility)
    Każda reguła sama wie, czy pasuje. Nowa geometria = nowy plik reguły, dopinany na początku łańcucha.
]]

local pieces = script.Parent:WaitForChild("pieces")
local BeamWallPiece = require(pieces:WaitForChild("BeamWallPiece"))
local TrianglePiece = require(pieces:WaitForChild("TrianglePiece"))
local PlatformPiece = require(pieces:WaitForChild("PlatformPiece"))

local BeamWallRule = {
    match = function(ctx)
        return ctx.tier == 3 and ctx.stage % 2 == 0
    end,
    piece = BeamWallPiece,
}

local TriangleRule = {
    match = function(ctx)
        return ctx.stage % 3 == 0
    end,
    piece = TrianglePiece,
}

local PlatformRule = {
    match = function(_ctx)
        return true
    end,
    piece = PlatformPiece,
}

local chain = { BeamWallRule, TriangleRule, PlatformRule }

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
