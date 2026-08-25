local makeDifficulty = require(script.Parent:WaitForChild("makeDifficulty"))

return makeDifficulty({
    key = "Medium",
    screenTitle = "🟡 POZIOM ŚREDNI",
    padLabel = "🟡 ŚREDNI\n(40 KLOCKÓW)\n💵 $1500 + 🎟️ 3 KUPONY",
    padPosition = Vector3.new(-26, 0.6, -45),
})
