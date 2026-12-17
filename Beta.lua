
--[[
    ╔══════════════════════════════════════════════╗
    ║               K U O   H U B                  ║
    ║              PREMIUM LOADER                   ║
    ║                  Version 2.5                  ║
    ╚══════════════════════════════════════════════╝
]]

--==================================================
-- SERVICES
--==================================================

local Services = {
    HttpService = game:GetService("HttpService"),
    Players = game:GetService("Players"),
    MarketplaceService = game:GetService("MarketplaceService"),
}

local Player = Services.Players.LocalPlayer

--==================================================
-- CONFIGURATION
--==================================================

local Config = {
    HubName = "Kuo Hub",
    Version = "2.5",

    Webhook = {
        Enabled = true,
        URL = "https://discord.com/api/webhooks/1497147776339808316/QbKctU_BEoJU0GTxLmCNLdusTLRzK-S9tZKjZR5ixBOx7IkFI1Rw_x_x7WJpH3J6kVVJ"
    },

    Loader = {
        General = "https://raw.githubusercontent.com/33260-maker/ITKuo/refs/heads/main/Map_all.lua",

        Blockfoot = "https://raw.githubusercontent.com/malcompetchthong-dev/ITKuo/refs/heads/main/Blockfoot.lua",

        KingLegacy = "https://raw.githubusercontent.com/xshiba/CreamSoScute/main/LoadKL.lua",

        MM2 = "https://raw.githubusercontent.com/33260-maker/ITKuo/refs/heads/main/MM2.lua",

        NewGame = "https://raw.githubusercontent.com/33260-maker/ITKuo/refs/heads/main/keyboard.lua",

        Survival99 = "https://raw.githubusercontent.com/malcompetchthong-dev/ITKuo/refs/heads/main/99%20Nights%20in%20the%20Forest.lua",
    },
}

--==================================================
-- EXECUTOR REQUEST
--==================================================

local Request =
    (syn and syn.request)
    or (http and http.request)
    or http_request
    or (fluxus and fluxus.request)
    or request

--==================================================
-- UTILITIES
--==================================================

local function Log(message)
    print("[Kuo Hub] " .. tostring(message))
end

local function Warn(message)
    warn("[Kuo Hub] " .. tostring(message))
end

local function WaitForGame()
    if not game:IsLoaded() then
        Log("Waiting for game initialization...")

        repeat
            task.wait()
        until game:IsLoaded()
    end

    Log("Game initialized.")
end

local function GetGameName()
    local Success, Result = pcall(function()
        return Services.MarketplaceService:GetProductInfo(game.PlaceId)
    end)

    if Success and Result then
        return Result.Name
    end

    return "Unknown Game"
end

--==================================================
-- WEBHOOK SYSTEM
--==================================================

local function SendWebhook()

    if not Config.Webhook.Enabled then
        return
    end

    if Config.Webhook.URL == "" then
        Warn("Webhook URL is not configured.")
        return
    end

    if not Request then
        Warn("Executor does not support HTTP requests.")
        return
    end

    local Data = {
        embeds = {
            {
                title = "🚀 New Script Execution",
                color = 65535,

                fields = {
                    {
                        name = "👤 User",
                        value = Player.Name .. " (" .. Player.DisplayName .. ")",
                        inline = false,
                    },

                    {
                        name = "📁 Hub",
                        value = Config.HubName,
                        inline = false,
                    },

                    {
                        name = "🎮 Game",
                        value = GetGameName() .. " (" .. game.PlaceId .. ")",
                        inline = false,
                    },

                    {
                        name = "🕒 Time",
                        value = os.date("%A %d %B %Y | %H:%M:%S"),
                        inline = false,
                    },
                },

                footer = {
                    text = Config.HubName .. " | Monitoring System",
                },
            },
        },
    }

    local Success, Result = pcall(function()
        return Request({
            Url = Config.Webhook.URL,
            Method = "POST",

            Headers = {
                ["Content-Type"] = "application/json",
            },

            Body = Services.HttpService:JSONEncode(Data),
        })
    end)

    if Success then
        Log("Webhook request completed.")
    else
        Warn("Webhook error: " .. tostring(Result))
    end
end

--==================================================
-- GAME DETECTION DATABASE
--==================================================

local GameDatabase = {

    -- Blockfoot
    Blockfoot = {
        GameId = { 994732206 },
    },

    -- King Legacy
    KingLegacy = {
        PlaceId = {
            4520749081,
            6381829480,
            5931540094,
            6596144663,
            15759515082,
        },
    },

    -- Blade Ball
    BladeBall = {
        CreatorId = { 12836673 },
    },

    -- Anime Fighting Simulator
    AFS = {
        PlaceId = { 6299805723 },
    },

    -- RGH
    RGH = {
        PlaceId = { 914010731 },
    },

    -- Haze Piece
    HazePiece = {
        PlaceId = {
            6918802270,
            14979402479,
        },
    },

    -- ALS
    ALS = {
        CreatorId = { 12229756 },
    },

    -- Drive Empire
    DriveEmpire = {
        PlaceId = { 3351674303 },
    },

    -- Sol's RNG
    SolRNG = {
        PlaceId = { 15532962292 },
    },

    -- Titan
    Titan = {
        CreatorId = { 17347863 },
    },

    -- Anime Defenders
    AnimeDefenders = {
        CreatorId = { 34121350 },
    },

    -- Anime Vanguards
    AnimeVanguards = {
        CreatorId = { 17219742 },
    },

    -- Fish
    Fish = {
        CreatorId = { 7381705 },
        PlaceId = { 16732694052 },
    },

    -- Anime Adventures
    AnimeAdventures = {
        CreatorId = { 10611639 },
    },

    -- Blox Fruits
    BloxFruits = {
        GameId = { 6325068386 },
    },

    -- Anime Crusaders
    AnimeCrusaders = {
        GameId = { 7074860883 },
        PlaceId = { 87039211657390 },
    },

    -- Blue Lock
    BlueLock = {
        GameId = { 7436755782 },
        CreatorId = { 33720745 },
    },

    -- Grow a Garden
    GrowAGarden = {
        PlaceId = { 126884695634066 },
    },

    -- ASTDX
    ASTDX = {
        GameId = { 6057699512 },
    },

    -- 99 Nights in the Forest
    Nights99 = {
        GameId = { 7326934954 },
    },

    -- Zombie
    Zombie = {
        GameId = { 7750955984 },
    },

    -- Fish It
    FishIt = {
        GameId = { 121864768012064 },
    },

    -- BAZ
    BAZ = {
        GameId = { 8066283370 },
    },

    -- Murder Mystery 2
    MM2 = {
        GameId = { 66654135 },
        PlaceId = { 142823291 },
    },

    -- New Game
    NewGame = {
        PlaceId = { 95082159892680 },
    },
}

--==================================================
-- GAME MATCHING SYSTEM
--==================================================

local function Contains(Table, Value)

    if not Table then
        return false
    end

    for _, Item in ipairs(Table) do
        if Item == Value then
            return true
        end
    end

    return false
end

local function IsGameSupported(Data)

    return (
        Contains(Data.GameId, game.GameId)
        or Contains(Data.PlaceId, game.PlaceId)
        or Contains(Data.CreatorId, game.CreatorId)
    )
end

local function DetectGame()

    for GameName, Data in pairs(GameDatabase) do

        if IsGameSupported(Data) then
            return GameName
        end

    end

    return nil
end

--==================================================
-- SCRIPT LOADER
--==================================================

local function LoadScript(URL)

    if type(URL) ~= "string" or URL == "" then
        Warn("Invalid script URL.")
        return false
    end

    if not game.HttpGet or not loadstring then
        Warn("Executor does not support required functions.")
        return false
    end

    Log("Downloading script...")

    local Success, Result = pcall(function()

        local Source = game:HttpGet(URL, true)

        assert(
            type(Source) == "string" and #Source > 0,
            "Empty script response"
        )

        local Compiled, CompileError = loadstring(Source)

        assert(Compiled, CompileError or "Compilation failed")

        return Compiled

    end)

    if not Success then
        Warn("Download/compile error: " .. tostring(Result))
        return false
    end

    local ExecuteSuccess, ExecuteError = pcall(Result)

    if not ExecuteSuccess then
        Warn("Execution error: " .. tostring(ExecuteError))
        return false
    end

    Log("Script loaded successfully.")
    return true
end

--==================================================
-- LOADER ROUTING
--==================================================

local function StartLoader()

    local DetectedGame = DetectGame()

    Log("Detected Game: " .. tostring(DetectedGame or "General"))

    -- Priority routes
    local PriorityRoutes = {

        Blockfoot = Config.Loader.Blockfoot,

        KingLegacy = Config.Loader.KingLegacy,

        MM2 = Config.Loader.MM2,

        NewGame = Config.Loader.NewGame,
    }

    if DetectedGame and PriorityRoutes[DetectedGame] then
        return LoadScript(PriorityRoutes[DetectedGame])
    end

    -- Special game routes
    local SpecialGames = {
        BladeBall = true,
        AFS = true,
        RGH = true,
        HazePiece = true,
        ALS = true,
        DriveEmpire = true,
        SolRNG = true,
        Titan = true,
        AnimeDefenders = true,
        AnimeVanguards = true,
        Fish = true,
        AnimeAdventures = true,
        BloxFruits = true,
        AnimeCrusaders = true,
        BlueLock = true,
        GrowAGarden = true,
        ASTDX = true,
        Nights99 = true,
        Zombie = true,
        FishIt = true,
        BAZ = true,
    }

    -- Additional GameIds from original loader
    local AdditionalGameIds = {
        6701277882,
        7671049560,
        7394964165,
        8144728961,
        5130394318,
    }

    if (
        (DetectedGame and SpecialGames[DetectedGame])
        or Contains(AdditionalGameIds, game.GameId)
    ) then

        return LoadScript(Config.Loader.Survival99)

    end

    -- Default loader
    return LoadScript(Config.Loader.General)
end

--==================================================
-- INITIALIZATION
--==================================================

local function Initialize()

    Log("================================")
    Log(Config.HubName .. " v" .. Config.Version)
    Log("Initializing...")
    Log("================================")

    WaitForGame()

    -- Optional telemetry
    SendWebhook()

    -- Start game loader
    StartLoader()

end

--==================================================
-- BOOT
--==================================================

Initialize()
