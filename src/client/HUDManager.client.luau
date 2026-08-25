--[[
    HUDManager.client.luau
    HUD UI z WIZUALNYMI IKONAMI (zamiast tekstu):
    - Ikona Trudności: 🟢 Zielona (Łatwy), 🟡 Żółta (Średni), 🔴 Czerwona (Trudny)
    - Ikona Postaci: ⚡ Pikachu vs 🌸 K-pop Demon Hunters
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Tworzenie głównego interfejsu ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CleanIconHUD"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Pasek ze wskaźnikami IKON (w prawym górnym rogu)
local iconBar = Instance.new("Frame")
iconBar.Name = "IconBar"
iconBar.Size = UDim2.new(0, 220, 0, 80)
iconBar.Position = UDim2.new(1, -235, 0, 15)
iconBar.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
iconBar.BackgroundTransparency = 0.25
iconBar.BorderSizePixel = 0
iconBar.Parent = screenGui

local cornerBar = Instance.new("UICorner")
cornerBar.CornerRadius = UDim.new(0, 16)
cornerBar.Parent = iconBar

local strokeBar = Instance.new("UIStroke")
strokeBar.Color = Color3.fromRGB(255, 255, 255)
strokeBar.Thickness = 2.5
strokeBar.Parent = iconBar

-- 🔴🟡🟢 IKONA TRUDNOŚCI (Zielona / Żółta / Czerwona)
local diffIconFrame = Instance.new("Frame")
diffIconFrame.Name = "DiffIcon"
diffIconFrame.Size = UDim2.new(0, 56, 0, 56)
diffIconFrame.Position = UDim2.new(0, 16, 0.5, -28)
diffIconFrame.BackgroundColor3 = Color3.fromRGB(241, 196, 15) -- Domyślnie żółta
diffIconFrame.BorderSizePixel = 0
diffIconFrame.Parent = iconBar

local diffCorner = Instance.new("UICorner")
diffCorner.CornerRadius = UDim.new(1, 0) -- Perfekcyjne koło!
diffCorner.Parent = diffIconFrame

local diffStroke = Instance.new("UIStroke")
diffStroke.Color = Color3.fromRGB(255, 255, 255)
diffStroke.Thickness = 2
diffStroke.Parent = diffIconFrame

-- ⚡🌸 IKONA POSTACI / MOTYWU (Pikachu vs K-pop)
local themeIconFrame = Instance.new("Frame")
themeIconFrame.Name = "ThemeIcon"
themeIconFrame.Size = UDim2.new(0, 56, 0, 56)
themeIconFrame.Position = UDim2.new(0, 88, 0.5, -28)
themeIconFrame.BackgroundColor3 = Color3.fromRGB(255, 215, 0) -- Domyślnie żółty Pikachu
themeIconFrame.BorderSizePixel = 0
themeIconFrame.Parent = iconBar

local themeCorner = Instance.new("UICorner")
themeCorner.CornerRadius = UDim.new(1, 0)
themeCorner.Parent = themeIconFrame

local themeIconText = Instance.new("TextLabel")
themeIconText.Size = UDim2.new(1, 0, 1, 0)
themeIconText.BackgroundTransparency = 1
themeIconText.Text = "⚡"
themeIconText.TextScaled = true
themeIconText.Parent = themeIconFrame

-- Licznik Pieniędzy i Kryształów (Dyskretny w lewym górnym rogu)
local statsFrame = Instance.new("Frame")
statsFrame.Name = "StatsFrame"
statsFrame.Size = UDim2.new(0, 260, 0, 45)
statsFrame.Position = UDim2.new(0, 15, 0, 15)
statsFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
statsFrame.BackgroundTransparency = 0.25
statsFrame.BorderSizePixel = 0
statsFrame.Parent = screenGui

local sCorner = Instance.new("UICorner")
sCorner.CornerRadius = UDim.new(0, 12)
sCorner.Parent = statsFrame

local statsLabel = Instance.new("TextLabel")
statsLabel.Size = UDim2.new(1, -10, 1, 0)
statsLabel.Position = UDim2.new(0, 5, 0, 0)
statsLabel.BackgroundTransparency = 1
statsLabel.Text = "💵 $0  |  💎 0 CRYSTALS"
statsLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
statsLabel.Font = Enum.Font.FredokaOne
statsLabel.TextSize = 18
statsLabel.Parent = statsFrame

-- Przycisk Umiejętności (Dash Pikachu)
local dashBtn = Instance.new("TextButton")
dashBtn.Name = "DashButton"
dashBtn.Size = UDim2.new(0, 170, 0, 55)
dashBtn.Position = UDim2.new(1, -185, 1, -75)
dashBtn.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
dashBtn.BorderSizePixel = 0
dashBtn.Text = "⚡ DASH [E]"
dashBtn.TextColor3 = Color3.fromRGB(15, 15, 25)
dashBtn.Font = Enum.Font.FredokaOne
dashBtn.TextSize = 20
dashBtn.Parent = screenGui

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 14)
btnCorner.Parent = dashBtn

-- Baner Zwycięstwa
local victoryFrame = Instance.new("Frame")
victoryFrame.Name = "VictoryBanner"
victoryFrame.Size = UDim2.new(0, 550, 0, 130)
victoryFrame.Position = UDim2.new(0.5, -275, -0.4, 0)
victoryFrame.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
victoryFrame.BorderSizePixel = 0
victoryFrame.Parent = screenGui

local vCorner = Instance.new("UICorner")
vCorner.CornerRadius = UDim.new(0, 18)
vCorner.Parent = victoryFrame

local vText = Instance.new("TextLabel")
vText.Size = UDim2.new(1, -20, 1, -10)
vText.Position = UDim2.new(0, 10, 0, 5)
vText.BackgroundTransparency = 1
vText.Text = "🏆 GRATULACJE ZWYCIĘZCO! 🏆\nZDOBYŁEŚ ZŁOTY PUCHAR!\n💵 +$3000 PIENIĘDZY! 💵"
vText.TextColor3 = Color3.fromRGB(20, 20, 30)
vText.Font = Enum.Font.FredokaOne
vText.TextScaled = true
vText.Parent = victoryFrame

player:GetAttributeChangedSignal("WonTrophy"):Connect(function()
    if player:GetAttribute("WonTrophy") then
        victoryFrame:TweenPosition(UDim2.new(0.5, -275, 0.35, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Bounce, 0.8, true)
        task.delay(7, function()
            victoryFrame:TweenPosition(UDim2.new(0.5, -275, -0.4, 0), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.5, true)
        end)
    end
end)

-- Dynamiczna zmiana IKON na ekranie
local function updateIcons()
    local themeKey = player:GetAttribute("SelectedTheme") or "Pikachu"
    local diffKey = player:GetAttribute("SelectedDifficulty") or "Medium"

    local diffData = GameConfig.Difficulties[diffKey] or GameConfig.Difficulties.Medium
    local themeData = GameConfig.Themes[themeKey] or GameConfig.Themes.Pikachu

    -- Zmiana koloru ikony trudności (🟢 Zielona / 🟡 Żółta / 🔴 Czerwona)
    diffIconFrame.BackgroundColor3 = diffData.IconColor

    -- Zmiana ikony motywu (⚡ Pikachu vs 🌸 K-pop)
    if themeKey == "Pikachu" then
        themeIconFrame.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
        themeIconText.Text = "⚡"
    else
        themeIconFrame.BackgroundColor3 = Color3.fromRGB(255, 20, 147)
        themeIconText.Text = "🌸"
    end
end

player:GetAttributeChangedSignal("SelectedTheme"):Connect(updateIcons)
player:GetAttributeChangedSignal("SelectedDifficulty"):Connect(updateIcons)
updateIcons()

local function updateStats()
    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then return end

    local cash = leaderstats:FindFirstChild("Cash")
    local crystals = leaderstats:FindFirstChild("DemonCrystals")

    local cashNum = cash and cash.Value or 0
    local crystalNum = crystals and crystals.Value or 0

    statsLabel.Text = string.format("💵 $%d  |  💎 %d CRYSTALS", cashNum, crystalNum)
end

task.spawn(function()
    local leaderstats = player:WaitForChild("leaderstats", 10)
    if leaderstats then
        for _, val in ipairs(leaderstats:GetChildren()) do
            if val:IsA("IntValue") then
                val.Changed:Connect(updateStats)
            end
        end
        updateStats()
    end
end)

dashBtn.MouseButton1Click:Connect(function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end)
