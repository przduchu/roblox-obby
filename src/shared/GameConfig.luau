--[[
    GameConfig.luau
    Jedno źródło prawdy: trudności, motywy, sklep, audio, companion, przeszkody.
    Klucze Spark / NeonIdol zostają (zapis v3). Wygląd: Pikachu i K-pop z poprzedniej wersji.
]]

local GameConfig = {
    DefaultStage = 1,
    DefaultCash = 0,
    DefaultTickets = 0,
    DefaultTheme = "Spark",
    DefaultDifficulty = "Easy",
    DataStoreName = "ObbyProgress_v3",
    LobbySpawnCFrame = CFrame.new(0, 4, -30),
    SlideDropCFrame = CFrame.new(38, 2, -7),

    ColorPalette32 = {
        Color3.fromRGB(46, 139, 87),
        Color3.fromRGB(60, 179, 113),
        Color3.fromRGB(34, 139, 34),
        Color3.fromRGB(30, 144, 255),
        Color3.fromRGB(70, 180, 240),
        Color3.fromRGB(25, 40, 110),
        Color3.fromRGB(220, 50, 50),
        Color3.fromRGB(150, 30, 50),
        Color3.fromRGB(235, 90, 80),
        Color3.fromRGB(35, 35, 40),
        Color3.fromRGB(20, 20, 25),
        Color3.fromRGB(148, 0, 211),
        Color3.fromRGB(160, 50, 160),
        Color3.fromRGB(90, 30, 130),
        Color3.fromRGB(240, 200, 40),
        Color3.fromRGB(230, 190, 80),
        Color3.fromRGB(240, 130, 40),
        Color3.fromRGB(245, 160, 90),
        Color3.fromRGB(235, 80, 150),
        Color3.fromRGB(200, 50, 120),
        Color3.fromRGB(40, 190, 180),
        Color3.fromRGB(20, 130, 140),
        Color3.fromRGB(130, 75, 40),
        Color3.fromRGB(85, 50, 30),
        Color3.fromRGB(245, 245, 250),
        Color3.fromRGB(190, 195, 205),
        Color3.fromRGB(120, 130, 145),
        Color3.fromRGB(100, 130, 50),
        Color3.fromRGB(225, 220, 70),
        Color3.fromRGB(240, 130, 120),
        Color3.fromRGB(65, 30, 90),
        Color3.fromRGB(170, 225, 220),
    },

    Colors = {
        SparkYellow = Color3.fromRGB(255, 220, 30),
        SparkOrange = Color3.fromRGB(255, 140, 0),
        IdolPink = Color3.fromRGB(235, 80, 150),
        IdolPurple = Color3.fromRGB(148, 0, 211),
    },

    Audio = {
        SynthwaveMusicId = "rbxassetid://1848354536",
        Volume = 0.5,
    },

    Companion = {
        FollowOffset = Vector3.new(2.5, 1.8, 0.4),
        FloatFrequency = 2.2,
        FloatAmplitude = 0.35,
        DashCooldown = 2.5,
        DashPower = 72,
        DashLift = 22,
    },

    Obstacles = {
        BouncePadPower = 80,
    },

    ChestReward = {
        CashBonus = 1000,
    },

    Difficulties = {
        Easy = {
            Name = "ŁATWY",
            IconColor = Color3.fromRGB(60, 179, 113),
            Tiers = 1,
            ItemsPerTier = 10,
            PlatformSize = Vector3.new(13.0, 1.6, 13.0),
            GapDistance = 14.0,
            EvilMonstersCount = 1,
            GoodMonstersCount = 1,
            CashPerStage = 100,
            TrophyCash = 500,
            TicketReward = 1,
        },
        Medium = {
            Name = "ŚREDNI",
            IconColor = Color3.fromRGB(240, 200, 40),
            Tiers = 2,
            ItemsPerTier = 20,
            PlatformSize = Vector3.new(10.5, 1.4, 10.5),
            GapDistance = 14.5,
            EvilMonstersCount = 5,
            GoodMonstersCount = 2,
            CashPerStage = 250,
            TrophyCash = 1500,
            TicketReward = 3,
        },
        Hard = {
            Name = "TRUDNY",
            IconColor = Color3.fromRGB(220, 50, 50),
            Tiers = 4,
            ItemsPerTier = 20,
            PlatformSize = Vector3.new(8.0, 1.2, 8.0),
            GapDistance = 15.0,
            EvilMonstersCount = 10,
            GoodMonstersCount = 3,
            CashPerStage = 500,
            TrophyCash = 4000,
            TicketReward = 5,
        },
    },

    Themes = {
        Spark = {
            Name = "PIKACHU ⚡",
            Icon = "⚡",
            ScreenImage = "rbxgameasset://Images/pikachu_screen_icon",
            IconColor = Color3.fromRGB(255, 220, 30),
            OutfitColor = Color3.fromRGB(255, 220, 30),
            SecondaryColor = Color3.fromRGB(255, 140, 0),
            AuraColor = Color3.fromRGB(255, 240, 100),
            Sky = {
                ClockTime = 13.0,
                OutdoorAmbient = Color3.fromRGB(255, 235, 120),
                Ambient = Color3.fromRGB(255, 215, 60),
                SkyboxBk = "rbxassetid://159454299",
                SkyboxDn = "rbxassetid://159454296",
                SkyboxFt = "rbxassetid://159454299",
                SkyboxLf = "rbxassetid://159454299",
                SkyboxRt = "rbxassetid://159454299",
                SkyboxUp = "rbxassetid://159454296",
            },
        },
        NeonIdol = {
            Name = "K-POP DEMON HUNTERS 🌸",
            Icon = "🌸",
            ScreenImage = "rbxgameasset://Images/kpop_screen_icon",
            IconColor = Color3.fromRGB(235, 80, 150),
            OutfitColor = Color3.fromRGB(235, 80, 150),
            SecondaryColor = Color3.fromRGB(148, 0, 211),
            AuraColor = Color3.fromRGB(255, 190, 230),
            Sky = {
                ClockTime = 18.6,
                OutdoorAmbient = Color3.fromRGB(255, 130, 210),
                Ambient = Color3.fromRGB(160, 90, 200),
                SkyboxBk = "rbxassetid://264908339",
                SkyboxDn = "rbxassetid://264908332",
                SkyboxFt = "rbxassetid://264908339",
                SkyboxLf = "rbxassetid://264908339",
                SkyboxRt = "rbxassetid://264908339",
                SkyboxUp = "rbxassetid://264908332",
            },
        },
    },

    ShopItems = {
        SparkBolt = {
            Name = "Piorun Spark",
            Price = 500,
            Color = Color3.fromRGB(255, 220, 30),
            Slot = "Back",
        },
        SparkTrail = {
            Name = "Ślad iskier",
            Price = 1000,
            Color = Color3.fromRGB(240, 200, 40),
            Slot = "Trail",
        },
        LightningAura = {
            Name = "Poświata",
            Price = 1500,
            Color = Color3.fromRGB(255, 240, 80),
            Slot = "Aura",
        },
        NeonWings = {
            Name = "Skrzydła neon",
            Price = 1000,
            Color = Color3.fromRGB(235, 80, 150),
            Slot = "Wings",
        },
        IdolCrown = {
            Name = "Korona idola",
            Price = 1500,
            Color = Color3.fromRGB(230, 190, 80),
            Slot = "Crown",
        },
        NeonKatana = {
            Name = "Katana neon",
            Price = 2000,
            Color = Color3.fromRGB(70, 180, 240),
            Slot = "Weapon",
        },
    },
}

return GameConfig
