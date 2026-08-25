local makeDifficulty = require(script.Parent:WaitForChild("makeDifficulty"))

return makeDifficulty({
    key = "Hard",
    screenTitle = "🔴 POZIOM TRUDNY",
    padLabel = "🔴 TRUDNY\n(80 KLOCKÓW)\n💵 $4000 + 🎟️ 5 KUPONÓW",
    padPosition = Vector3.new(-18, 0.6, -45),
})
