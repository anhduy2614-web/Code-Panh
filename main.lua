-- ============================================================================
-- 🐼 PANDA HUB VN | ULTIMATE NOEL 2026 MEGA EDITION (100% KEYLESS) 🎄🔥
-- Dành riêng cho: Ba Panda & Panda Con (Tối ưu tối đa cho Delta Mobile)
-- Kiến trúc bảng tổng chống tràn biến Luau - Tự động lưu cấu hình - Full VN
-- ============================================================================
-- ============================= PHẦN 1 / 4 ===================================

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Panda = {
    Version = "2.6.0-NOEL-ULTIMATE",
    GuiName = "PandaHubVN_Ultimate_Noel2026",
    FolderName = "PandaHubVN_Configs",
    ConfigFile = "PandaHubVN_Configs/ba_panda_settings.json",
    Alive = true,
    LoadedAt = tick(),
    Services = {},
    Compat = {},
    Config = {},
    Runtime = {},
    Themes = {},
    Quotes = {},
    Data = {},
    UI = {},
    Core = {},
    ESP = {},
    Tabs = {},
    Connections = {},
    ThemeHooks = {},
}

-- ============================================================================
-- 1. DỊCH VỤ HỆ THỐNG ROBLOX
-- ============================================================================
local S = Panda.Services
S.Players           = game:GetService("Players")
S.RunService        = game:GetService("RunService")
S.TweenService      = game:GetService("TweenService")
S.UserInputService  = game:GetService("UserInputService")
S.ReplicatedStorage = game:GetService("ReplicatedStorage")
S.Lighting          = game:GetService("Lighting")
S.TeleportService   = game:GetService("TeleportService")
S.VirtualUser       = game:GetService("VirtualUser")
S.HttpService       = game:GetService("HttpService")
S.StarterGui        = game:GetService("StarterGui")
S.Stats             = game:GetService("Stats")
S.CollectionService = game:GetService("CollectionService")
S.CoreGui           = nil
pcall(function() S.CoreGui = game:GetService("CoreGui") end)

Panda.LP = S.Players.LocalPlayer
Panda.Camera = workspace.CurrentCamera

-- ============================================================================
-- 2. TƯƠNG THÍCH EXECUTOR (DELTA / CODEX / ARCEUS / FLUXUS)
-- ============================================================================
local C = Panda.Compat

function C.GetGuiParent()
    local ok, res = pcall(function()
        if typeof(gethui) == "function" then
            return gethui()
        end
    end)
    if ok and res then return res end
    if S.CoreGui then
        local ok2 = pcall(function() return S.CoreGui.Name end)
        if ok2 then return S.CoreGui end
    end
    return Panda.LP:WaitForChild("PlayerGui")
end

function C.CanFileSystem()
    return typeof(writefile) == "function"
        and typeof(readfile) == "function"
        and typeof(isfile) == "function"
end

function C.EnsureFolder()
    pcall(function()
        if typeof(isfolder) == "function" and typeof(makefolder) == "function" then
            if not isfolder(Panda.FolderName) then
                makefolder(Panda.FolderName)
            end
        end
    end)
end

function C.CopyClipboard(text)
    local ok = pcall(function()
        if typeof(setclipboard) == "function" then
            setclipboard(tostring(text))
        elseif typeof(toclipboard) == "function" then
            toclipboard(tostring(text))
        end
    end)
    return ok
end

-- Dọn bản cũ nếu bấm chạy lại để không bao giờ bị trùng 2 menu
do
    local parent = C.GetGuiParent()
    local old = parent:FindFirstChild(Panda.GuiName)
    if old then pcall(function() old:Destroy() end) end
    local oldEsp = parent:FindFirstChild("PandaHub_ESP_Container")
    if oldEsp then pcall(function() oldEsp:Destroy() end) end
end

-- ============================================================================
-- 3. CẤU HÌNH MẶC ĐỊNH + TỰ ĐỘNG LƯU / TẢI CẤU HÌNH
-- ============================================================================
Panda.DefaultConfig = {
    -- Giao diện & Hiển thị
    Theme = "KemSua",         -- KemSua | DemToi | NoelDo | Matcha
    UIScale = 1.0,
    ShowFunnyTicker = true,
    ShowNotif = true,

    -- Farm & Chiến đấu
    WeaponType = "Melee",     -- Melee | Sword | Blox Fruit | Gun
    AutoFarmLevel = false,
    AutoFarmNearest = false,
    AutoFarmBoss = false,
    SelectedBoss = "Tự Chọn Boss Gần Nhất",
    AutoFarmBone = false,
    AutoFarmCake = false,
    AutoFarmCandy = false,    -- Sự kiện Noel 12/2026
    BringMob = true,
    BringRadius = 260,
    FastAttack = true,
    AttackDelay = 0.11,
    AutoHaki = true,
    AutoKen = false,
    AutoRaceV3 = false,
    AutoRaceV4 = false,
    FarmHeight = 13,
    FarmMode = "TrenDau",     -- TrenDau | SauLung | XoayTron
    TweenSpeed = 310,
    AutoEquip = true,

    -- Kỹ năng tự động (Auto Skill Z X C V F)
    AutoSkillZ = false,
    AutoSkillX = false,
    AutoSkillC = false,
    AutoSkillV = false,
    AutoSkillF = false,

    -- Tự động cộng chỉ số (Auto Stats)
    AutoStatEnabled = false,
    StatPointPerTick = 3,
    StatMelee = true,
    StatDefense = true,
    StatSword = false,
    StatGun = false,
    StatFruit = false,

    -- Raid & Biển
    AutoKillAuraRaid = false,
    AutoNextIslandRaid = false,
    SelectedRaidChip = "Flame",
    AutoSeaBeast = false,
    AutoTerrorShark = false,
    AutoMirageGear = false,

    -- PvP & Săn Bounty
    AutoPvP = false,
    SelectedPvPTarget = "Người Gần Nhất",
    AimlockPvP = false,
    AimlockSmooth = 0.35,
    SafeModePvP = false,
    SafeHealthPercent = 30,
    AutoDodgeSkill = false,

    -- Nhân vật & Siêu năng lực
    CustomSpeed = false,
    WalkSpeed = 65,
    CustomJump = false,
    JumpPower = 95,
    InfJump = false,
    Noclip = false,
    WalkOnWater = false,
    InfEnergy = false,
    InfSoru = false,
    InfGeppo = false,
    NoDashCooldown = false,
    AntiStun = false,

    -- Trái Ác Quỷ, Quà Noel & Rương
    AutoCollectFruit = false,
    AutoStoreFruit = false,
    AutoRandomFruit = false,
    AutoCollectGift = false,
    AutoCollectChest = false,
    ChestHopSafe = false,
    AutoBerry = false,

    -- ESP (Mắt thần)
    ESPPlayer = false,
    ESPFruit = false,
    ESPChest = false,
    ESPIsland = false,
    ESPBoss = false,
    ESPFlower = false,
    ESPMaxDist = 6000,

    -- Giảm lag & Tiện ích
    NoFogFPS = false,
    UltraPotatoFPS = false,
    FullBright = false,
    RemoveDamageText = false,
    AntiAFK = true,
    AutoRejoinOnKick = false,
    WhiteScreenAFK = false,
}

for k, v in pairs(Panda.DefaultConfig) do
    Panda.Config[k] = v
end

function Panda.SaveConfig()
    if not C.CanFileSystem() then return false end
    local ok = pcall(function()
        C.EnsureFolder()
        local encoded = S.HttpService:JSONEncode(Panda.Config)
        writefile(Panda.ConfigFile, encoded)
    end)
    return ok
end

function Panda.LoadConfig()
    if not C.CanFileSystem() then return false end
    local ok = pcall(function()
        if isfile(Panda.ConfigFile) then
            local raw = readfile(Panda.ConfigFile)
            local decoded = S.HttpService:JSONDecode(raw)
            if type(decoded) == "table" then
                for k, v in pairs(decoded) do
                    if Panda.DefaultConfig[k] ~= nil then
                        Panda.Config[k] = v
                    end
                end
            end
        end
    end)
    return ok
end

Panda.LoadConfig()

-- Trạng thái chạy thực tế (không lưu ra file)
Panda.Runtime = {
    Sea = 1,
    ActiveTween = nil,
    WaterPart = nil,
    SpinAngle = 0,
    LastAttack = 0,
    LastRandomFruit = 0,
    LastStoreFruit = 0,
    LastStatTick = 0,
    LastRaceV3 = 0,
    CurrentStatus = "Đang nằm chill chờ lệnh Ba Panda & Panda Con 🐼",
    FPS = 60,
    Ping = 0,
    KillsCount = 0,
    FruitsFound = 0,
    GiftsFound = 0,
    SearchQuery = "",
    SelectedIsland = "",
    SelectedNPC = "",
}

-- Tự nhận diện đang ở Sea 1, Sea 2 hay Sea 3
do
    local pid = game.PlaceId
    if pid == 2753915549 then
        Panda.Runtime.Sea = 1
    elseif pid == 4442272183 then
        Panda.Runtime.Sea = 2
    elseif pid == 7449423635 then
        Panda.Runtime.Sea = 3
    else
        -- Hỗ trợ luôn các PlaceId mới / Private Sea phụ nếu có
        local ok, sea3Check = pcall(function()
            return workspace.Map:FindFirstChild("Turtle") or workspace.Map:FindFirstChild("PortTown")
        end)
        local ok2, sea2Check = pcall(function()
            return workspace.Map:FindFirstChild("Dressrosa") or workspace.Map:FindFirstChild("KingdomOfRose")
        end)
        if ok and sea3Check then
            Panda.Runtime.Sea = 3
        elseif ok2 and sea2Check then
            Panda.Runtime.Sea = 2
        else
            Panda.Runtime.Sea = 1
        end
    end
end

function Panda.AddConn(conn)
    table.insert(Panda.Connections, conn)
    return conn
end

function Panda.GetChar()
    local char = Panda.LP.Character
    if char then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hrp and hum then
            return char, hrp, hum
        end
    end
    return nil, nil, nil
end

function Panda.GetLevel()
    local ok, lvl = pcall(function()
        return Panda.LP.Data.Level.Value
    end)
    return (ok and lvl) or 1
end

function Panda.GetBeli()
    local ok, val = pcall(function()
        return Panda.LP.Data.Beli.Value
    end)
    return (ok and val) or 0
end

function Panda.GetFragments()
    local ok, val = pcall(function()
        return Panda.LP.Data.Fragments.Value
    end)
    return (ok and val) or 0
end

-- ============================================================================
-- 4. BỘ 4 THEME GIAO DIỆN ĐỘC QUYỀN (MẶC ĐỊNH: KEM SỮA SANG XỊN)
-- ============================================================================
Panda.Themes = {
    KemSua = {
        Name = "Kem Sữa",
        Bg = Color3.fromRGB(249, 245, 238),
        Top = Color3.fromRGB(240, 232, 218),
        Side = Color3.fromRGB(244, 238, 227),
        Card = Color3.fromRGB(255, 253, 249),
        CardAlt = Color3.fromRGB(246, 240, 230),
        Stroke = Color3.fromRGB(218, 205, 186),
        Text = Color3.fromRGB(46, 39, 33),
        SubText = Color3.fromRGB(122, 110, 96),
        Accent = Color3.fromRGB(224, 116, 58),
        AccentOff = Color3.fromRGB(206, 194, 177),
        Success = Color3.fromRGB(56, 168, 102),
        Danger = Color3.fromRGB(218, 76, 76),
        BtnText = Color3.fromRGB(255, 255, 255),
    },
    DemToi = {
        Name = "Đêm Tối",
        Bg = Color3.fromRGB(22, 23, 30),
        Top = Color3.fromRGB(30, 31, 41),
        Side = Color3.fromRGB(26, 27, 36),
        Card = Color3.fromRGB(36, 38, 50),
        CardAlt = Color3.fromRGB(44, 46, 60),
        Stroke = Color3.fromRGB(64, 67, 86),
        Text = Color3.fromRGB(244, 242, 238),
        SubText = Color3.fromRGB(165, 168, 186),
        Accent = Color3.fromRGB(255, 138, 76),
        AccentOff = Color3.fromRGB(74, 77, 96),
        Success = Color3.fromRGB(72, 199, 126),
        Danger = Color3.fromRGB(235, 84, 84),
        BtnText = Color3.fromRGB(255, 255, 255),
    },
    NoelDo = {
        Name = "Noel 2026",
        Bg = Color3.fromRGB(252, 244, 244),
        Top = Color3.fromRGB(186, 42, 48),
        Side = Color3.fromRGB(246, 233, 233),
        Card = Color3.fromRGB(255, 251, 251),
        CardAlt = Color3.fromRGB(248, 236, 236),
        Stroke = Color3.fromRGB(224, 182, 184),
        Text = Color3.fromRGB(54, 26, 28),
        SubText = Color3.fromRGB(135, 84, 88),
        Accent = Color3.fromRGB(204, 46, 54),
        AccentOff = Color3.fromRGB(214, 186, 188),
        Success = Color3.fromRGB(38, 148, 86),
        Danger = Color3.fromRGB(190, 36, 44),
        BtnText = Color3.fromRGB(255, 255, 255),
    },
    Matcha = {
        Name = "Matcha Nhật",
        Bg = Color3.fromRGB(243, 248, 241),
        Top = Color3.fromRGB(226, 238, 221),
        Side = Color3.fromRGB(234, 243, 230),
        Card = Color3.fromRGB(252, 255, 250),
        CardAlt = Color3.fromRGB(238, 246, 234),
        Stroke = Color3.fromRGB(186, 210, 178),
        Text = Color3.fromRGB(36, 52, 34),
        SubText = Color3.fromRGB(98, 122, 94),
        Accent = Color3.fromRGB(88, 156, 78),
        AccentOff = Color3.fromRGB(188, 206, 182),
        Success = Color3.fromRGB(64, 168, 92),
        Danger = Color3.fromRGB(214, 82, 82),
        BtnText = Color3.fromRGB(255, 255, 255),
    },
}

function Panda.GetTheme()
    return Panda.Themes[Panda.Config.Theme] or Panda.Themes.KemSua
end

function Panda.BindTheme(fn)
    table.insert(Panda.ThemeHooks, fn)
    pcall(fn, Panda.GetTheme())
end

function Panda.ApplyTheme(themeKey)
    if not Panda.Themes[themeKey] then return end
    Panda.Config.Theme = themeKey
    local t = Panda.GetTheme()
    for _, fn in ipairs(Panda.ThemeHooks) do
        pcall(fn, t)
    end
    Panda.SaveConfig()
end

-- ============================================================================
-- 5. KHO CÂU THOẠI SIÊU LẦY LỘI CHO PANDA CON CHƠI CƯỜI XỈU 🐼🤣
-- ============================================================================
Panda.Quotes = {
    Ticker = {
        "Panda con bật chế độ Đại Ca Biển Cả rồi nè! 🐼⚔️",
        "Quái ơi đứng yên coi, anh Panda tới phát kẹo Noel đây! 🍬🎄",
        "Trái xịn ở đâu, radar Panda con hốt sạch tới đó! 🍎🚀",
        "Lag là cái gì? Ăn được hông? Xóa sương mù phát mượt liền! 🧈",
        "Chạy trên mặt nước như ninja làng Lá luôn á trời! 🌊🥷",
        "Noel 2026 không có tuyết? Có Panda con quẩy banh đảo! ❄️🔥",
        "Uống ngụm Matcha Latte rồi đi săn Kitsune với Ba Panda nào! 🍵🦊",
        "Ai dám PvP với Panda con coi chừng bay mất nón nha! 🎩💥",
        "Treo máy cày cấp mượt hơn da em bé luôn á trời! ✨😎",
        "Boss ra chưa? Ra là Panda con cho ăn hành ngập mồm! 🧅👹",
        "Rương vàng rương bạc đâu hết rồi? Nộp thuế cho Panda nhanh! 💰👑",
        "Đi xuyên tường như bóng ma Casper mà đẹp trai hơn gấp 10! 👻✨",
        "Nhảy vô hạn lên tới Mặt Trăng ngắm sao với Ba Panda luôn! 🌙🔭",
        "Random trái ra Rocket? Không sao, lần sau chắc chắn ra Dragon! 🐉🤞",
        "Haki vũ trang bật đen thui ngầu lòi nhất cái server này! 🖤⚡",
        "Đừng khinh gấu trúc nha, múa quyền phát bay màu cả đảo! 🐼🥋",
        "Học kỳ 1 điểm 10 rực rỡ, vô game farm cấp cũng top 1 luôn! 🏆📚",
        "Mèo Mimi, Bibi, Cici, Lyly đang cổ vũ Panda con gánh team nè! 🐱🐾",
    },
    FarmOn = {
        "Lên đồ đi cày cấp thôi Panda con ơi! Quái tới số rồi! 🚀🐼",
        "Bật máy xay sinh tố quái! Đứng gọn vô một cục đi mấy cưng! 🌪️⚔️",
        "Chế độ cày thuê cho chính mình đã kích hoạt! 🔥💪",
    },
    FarmOff = {
        "Tạm nghỉ xả hơi uống miếng Matcha Latte nha Panda con! 🍵✨",
        "Tha cho tụi quái thở 5 phút rồi lát xử tiếp nha! 😂🕊️",
    },
    PvPOn = {
        "BÁO ĐỘNG ĐỎ: Thợ săn Bounty Panda con đã xuất kích! 💀👑",
        "Ai ở gần đây chuẩn bị tinh thần rớt Bounty nha! 🎯🔥",
    },
    FruitFound = {
        "BÁO ĐỘNG TRÁI XỊN! Bay tốc độ ánh sáng tới hốt liền! 🍎⚡",
        "Thơm phức mùi Trái Ác Quỷ! Của Panda con hết nha! 🐉💎",
    },
    GiftFound = {
        "ÔNG GIÀ NOEL PHÁT QUÀ KÌA! Lượm lẹ kẻo đứa khác hốt! 🎅🎁",
        "Hộp quà giáng sinh ơi đợi Panda con tới bóc tem nè! 🎄✨",
    },
}

function Panda.RandomQuote(category)
    local pool = Panda.Quotes[category] or Panda.Quotes.Ticker
    return pool[math.random(1, #pool)]
end

-- ============================================================================
-- 6. FULL DỮ LIỆU THẾ GIỚI BLOX FRUITS (SEA 1, SEA 2, SEA 3 — UPDATE 12/2026)
-- ============================================================================

-- 6A. BẢNG NHIỆM VỤ CÀY CẤP ĐẦY ĐỦ TỪ LV 1 ĐẾN MAX (SEA 1 -> SEA 3)
-- Cấu trúc: {MinLv, MaxLv, QuestName, QuestIdx, MobName, NpcCF, MobCF}
Panda.Data.Quests = {
    [1] = { -- ==================== SEA 1 (LV 1 - 700) ====================
        {1,   9,   "BanditQuest1",   1, "Bandit",              CFrame.new(1059, 16, 1550),    CFrame.new(1145, 17, 1634)},
        {10,  14,  "JungleQuest",    1, "Monkey",              CFrame.new(-1598, 36, 153),    CFrame.new(-1448, 50, 63)},
        {15,  29,  "JungleQuest",    2, "Gorilla",             CFrame.new(-1598, 36, 153),    CFrame.new(-1142, 40, -515)},
        {30,  39,  "BuggyQuest1",    1, "Pirate",              CFrame.new(-1141, 5, 3831),    CFrame.new(-1103, 13, 3896)},
        {40,  59,  "BuggyQuest1",    2, "Brute",               CFrame.new(-1141, 5, 3831),    CFrame.new(-1140, 14, 4322)},
        {60,  74,  "DesertQuest",    1, "Desert Bandit",       CFrame.new(894, 6, 4392),      CFrame.new(924, 6, 4481)},
        {75,  89,  "DesertQuest",    2, "Desert Officer",      CFrame.new(894, 6, 4392),      CFrame.new(1608, 8, 4371)},
        {90,  99,  "SnowQuest",      1, "Snow Bandit",         CFrame.new(1389, 88, -1298),   CFrame.new(1354, 87, -1393)},
        {100, 119, "SnowQuest",      2, "Snowman",             CFrame.new(1389, 88, -1298),   CFrame.new(1201, 144, -1550)},
        {120, 149, "MarineQuest2",   1, "Chief Petty Officer", CFrame.new(-5039, 28, 4324),   CFrame.new(-4881, 22, 4273)},
        {150, 174, "SkyQuest",       1, "Sky Bandit",          CFrame.new(-4839, 717, -2619), CFrame.new(-4953, 295, -2899)},
        {175, 189, "SkyQuest",       2, "Dark Master",         CFrame.new(-4839, 717, -2619), CFrame.new(-5259, 391, -2229)},
        {190, 209, "PrisonerQuest",  1, "Prisoner",            CFrame.new(5308, 1, 475),      CFrame.new(5098, 2, 474)},
        {210, 249, "PrisonerQuest",  2, "Dangerous Prisoner",  CFrame.new(5308, 1, 475),      CFrame.new(5654, 15, 866)},
        {250, 274, "ColosseumQuest", 1, "Toga Warrior",        CFrame.new(-1580, 7, -2986),   CFrame.new(-1820, 51, -2740)},
        {275, 299, "ColosseumQuest", 2, "Gladiator",           CFrame.new(-1580, 7, -2986),   CFrame.new(-1292, 56, -3339)},
        {300, 324, "MagmaQuest",     1, "Military Soldier",    CFrame.new(-5313, 12, 8515),   CFrame.new(-5411, 11, 8454)},
        {325, 374, "MagmaQuest",     2, "Military Spy",        CFrame.new(-5313, 12, 8515),   CFrame.new(-5802, 86, 8828)},
        {375, 399, "FishmanQuest",   1, "Fishman Warrior",     CFrame.new(61122, 18, 1569),   CFrame.new(60878, 18, 1543)},
        {400, 449, "FishmanQuest",   2, "Fishman Commando",    CFrame.new(61122, 18, 1569),   CFrame.new(61922, 18, 1493)},
        {450, 474, "SkyExp1Quest",   1, "God's Guard",         CFrame.new(-4721, 845, -1949), CFrame.new(-4710, 845, -1927)},
        {475, 524, "SkyExp1Quest",   2, "Shanda",              CFrame.new(-7859, 5545, -381), CFrame.new(-7678, 5566, -497)},
        {525, 549, "SkyExp2Quest",   1, "Royal Squad",         CFrame.new(-7906, 5635, -1411),CFrame.new(-7624, 5658, -1467)},
        {550, 624, "SkyExp2Quest",   2, "Royal Soldier",       CFrame.new(-7906, 5635, -1411),CFrame.new(-7836, 5645, -1790)},
        {625, 649, "FountainQuest",  1, "Galley Pirate",       CFrame.new(5259, 38, 4050),    CFrame.new(5551, 78, 3930)},
        {650, 9999,"FountainQuest",  2, "Galley Captain",      CFrame.new(5259, 38, 4050),    CFrame.new(5441, 42, 4950)},
    },
    [2] = { -- ==================== SEA 2 (LV 700 - 1500) ====================
        {700,  724,  "Area1Quest",        1, "Raider",                CFrame.new(-429, 73, 1836),      CFrame.new(-728, 52, 2345)},
        {725,  774,  "Area1Quest",        2, "Mercenary",             CFrame.new(-429, 73, 1836),      CFrame.new(-1004, 80, 1424)},
        {775,  799,  "Area2Quest",        1, "Swan Pirate",           CFrame.new(638, 73, 918),        CFrame.new(1068, 137, 1322)},
        {800,  874,  "Area2Quest",        2, "Factory Staff",         CFrame.new(638, 73, 918),        CFrame.new(73, 81, -27)},
        {875,  899,  "MarineQuest3",      1, "Marine Lieutenant",     CFrame.new(-2440, 73, -3216),    CFrame.new(-2821, 75, -3070)},
        {900,  949,  "MarineQuest3",      2, "Marine Captain",        CFrame.new(-2440, 73, -3216),    CFrame.new(-1861, 80, -3254)},
        {950,  974,  "ZombieQuest",       1, "Zombie",                CFrame.new(-5497, 48, -795),     CFrame.new(-5657, 78, -928)},
        {975,  999,  "ZombieQuest",       2, "Vampire",               CFrame.new(-5497, 48, -795),     CFrame.new(-6037, 32, -1340)},
        {1000, 1049, "SnowMountainQuest", 1, "Snow Trooper",          CFrame.new(609, 401, -5372),     CFrame.new(549, 427, -5563)},
        {1050, 1099, "SnowMountainQuest", 2, "Winter Warrior",        CFrame.new(609, 401, -5372),     CFrame.new(1142, 475, -5199)},
        {1100, 1124, "IceSideQuest",      1, "Lab Subordinate",       CFrame.new(-6064, 15, -4902),    CFrame.new(-5707, 15, -4513)},
        {1125, 1174, "IceSideQuest",      2, "Horned Warrior",        CFrame.new(-6064, 15, -4902),    CFrame.new(-6341, 15, -5723)},
        {1175, 1199, "FireSideQuest",     1, "Magma Ninja",           CFrame.new(-5428, 15, -5299),    CFrame.new(-5449, 76, -5808)},
        {1200, 1249, "FireSideQuest",     2, "Lava Pirate",           CFrame.new(-5428, 15, -5299),    CFrame.new(-5213, 49, -4701)},
        {1250, 1274, "ShipQuest1",        1, "Ship Deckhand",         CFrame.new(1037, 125, 32911),    CFrame.new(1212, 150, 33059)},
        {1275, 1299, "ShipQuest1",        2, "Ship Engineer",         CFrame.new(1037, 125, 32911),    CFrame.new(919, 43, 32779)},
        {1300, 1324, "ShipQuest2",        1, "Ship Steward",          CFrame.new(968, 125, 33244),     CFrame.new(919, 129, 33436)},
        {1325, 1349, "ShipQuest2",        2, "Ship Officer",          CFrame.new(968, 125, 33244),     CFrame.new(1036, 181, 33315)},
        {1350, 1374, "FrostQuest",        1, "Arctic Warrior",        CFrame.new(5667, 26, -6486),     CFrame.new(5966, 62, -6179)},
        {1375, 1424, "FrostQuest",        2, "Snow Lurker",           CFrame.new(5667, 26, -6486),     CFrame.new(5407, 69, -6880)},
        {1425, 1449, "ForgottenQuest",    1, "Sea Soldier",           CFrame.new(-3054, 236, -10142),  CFrame.new(-3028, 64, -9775)},
        {1450, 9999, "ForgottenQuest",    2, "Water Fighter",         CFrame.new(-3054, 236, -10142),  CFrame.new(-3352, 285, -10534)},
    },
    [3] = { -- ==================== SEA 3 (LV 1500 - 2650+) ====================
        {1500, 1524, "PiratePortQuest",   1, "Pirate Millionaire",    CFrame.new(-290, 44, 5580),      CFrame.new(-245, 47, 5584)},
        {1525, 1574, "PiratePortQuest",   2, "Pistol Billionaire",    CFrame.new(-290, 44, 5580),      CFrame.new(-187, 86, 6013)},
        {1575, 1599, "AmazonQuest",       1, "Dragon Crew Warrior",   CFrame.new(5832, 51, -1101),     CFrame.new(6141, 51, -1340)},
        {1600, 1624, "AmazonQuest",       2, "Dragon Crew Archer",    CFrame.new(5832, 51, -1101),     CFrame.new(6616, 441, 446)},
        {1625, 1649, "AmazonQuest2",      1, "Female Islander",       CFrame.new(5448, 601, 751),      CFrame.new(4685, 735, 815)},
        {1650, 1699, "AmazonQuest2",      2, "Giant Islander",        CFrame.new(5448, 601, 751),      CFrame.new(4729, 590, -36)},
        {1700, 1724, "MarineTreeIsland",  1, "Marine Commodore",      CFrame.new(2180, 29, -6737),     CFrame.new(2286, 73, -7159)},
        {1725, 1774, "MarineTreeIsland",  2, "Marine Rear Admiral",   CFrame.new(2180, 29, -6737),     CFrame.new(3656, 160, -7001)},
        {1775, 1799, "DeepForestIsland3", 1, "Fishman Raider",        CFrame.new(-10581, 331, -8761),  CFrame.new(-10407, 331, -8368)},
        {1800, 1824, "DeepForestIsland3", 2, "Fishman Captain",       CFrame.new(-10581, 331, -8761),  CFrame.new(-10994, 352, -9002)},
        {1825, 1849, "DeepForestIsland",  1, "Forest Pirate",         CFrame.new(-13234, 331, -7625),  CFrame.new(-13274, 332, -7769)},
        {1850, 1899, "DeepForestIsland",  2, "Mythological Pirate",   CFrame.new(-13234, 331, -7625),  CFrame.new(-13680, 501, -6991)},
        {1900, 1924, "DeepForestIsland2", 1, "Jungle Pirate",         CFrame.new(-12680, 389, -9902),  CFrame.new(-12256, 331, -10485)},
        {1925, 1974, "DeepForestIsland2", 2, "Musketeer Pirate",      CFrame.new(-12680, 389, -9902),  CFrame.new(-13457, 391, -9859)},
        {1975, 1999, "HauntedQuest1",     1, "Reborn Skeleton",       CFrame.new(-9479, 141, 5566),    CFrame.new(-8763, 165, 6159)},
        {2000, 2024, "HauntedQuest1",     2, "Living Zombie",         CFrame.new(-9479, 141, 5566),    CFrame.new(-10144, 138, 5838)},
        {2025, 2049, "HauntedQuest2",     1, "Demonic Soul",          CFrame.new(-9516, 172, 6078),    CFrame.new(-9505, 172, 6158)},
        {2050, 2074, "HauntedQuest2",     2, "Posessed Mummy",        CFrame.new(-9516, 172, 6078),    CFrame.new(-9582, 6, 6205)},
        {2075, 2099, "NutsIslandQuest",   1, "Peanut Scout",          CFrame.new(-2104, 38, -10194),   CFrame.new(-2143, 47, -10029)},
        {2100, 2124, "NutsIslandQuest",   2, "Peanut President",      CFrame.new(-2104, 38, -10194),   CFrame.new(-1859, 38, -10422)},
        {2125, 2149, "IceCreamIslandQuest",1,"Ice Cream Chef",        CFrame.new(-820, 65, -10965),    CFrame.new(-872, 65, -10919)},
        {2150, 2199, "IceCreamIslandQuest",2,"Ice Cream Commander",   CFrame.new(-820, 65, -10965),    CFrame.new(-558, 112, -11290)},
        {2200, 2224, "CakeQuest1",        1, "Cookie Crafter",        CFrame.new(-2021, 37, -12028),   CFrame.new(-2374, 37, -12125)},
        {2225, 2249, "CakeQuest1",        2, "Cake Guard",            CFrame.new(-2021, 37, -12028),   CFrame.new(-1598, 43, -12244)},
        {2250, 2274, "CakeQuest2",        1, "Baking Staff",          CFrame.new(-1927, 37, -12842),   CFrame.new(-1887, 77, -12998)},
        {2275, 2299, "CakeQuest2",        2, "Head Baker",            CFrame.new(-1927, 37, -12842),   CFrame.new(-2216, 82, -12869)},
        {2300, 2324, "ChocQuest1",        1, "Cocoa Warrior",         CFrame.new(233, 29, -12201),     CFrame.new(-21, 80, -12352)},
        {2325, 2349, "ChocQuest1",        2, "Chocolate Bar Battler", CFrame.new(233, 29, -12201),     CFrame.new(582, 77, -12463)},
        {2350, 2374, "ChocQuest2",        1, "Sweet Thief",           CFrame.new(150, 30, -12774),     CFrame.new(165, 76, -12600)},
        {2375, 2399, "ChocQuest2",        2, "Candy Rebel",           CFrame.new(150, 30, -12774),     CFrame.new(134, 77, -12876)},
        {2400, 2424, "CandyQuest1",       1, "Candy Pirate",          CFrame.new(-1150, 20, -14446),   CFrame.new(-1310, 26, -14562)},
        {2425, 2449, "CandyQuest1",       2, "Snow Demon",            CFrame.new(-1150, 20, -14446),   CFrame.new(-880, 71, -14538)},
        {2450, 2474, "TikiQuest1",        1, "Isle Outlaw",           CFrame.new(-16547, 55, -173),    CFrame.new(-16442, 116, -264)},
        {2475, 2499, "TikiQuest1",        2, "Island Boy",            CFrame.new(-16547, 55, -173),    CFrame.new(-16901, 84, -192)},
        {2500, 2524, "TikiQuest2",        1, "Sun-kissed Warrior",    CFrame.new(-16539, 55, 1051),    CFrame.new(-16349, 92, 1123)},
        {2525, 2549, "TikiQuest2",        2, "Isle Champion",         CFrame.new(-16539, 55, 1051),    CFrame.new(-16641, 235, 1031)},
        {2550, 2574, "TikiQuest3",        1, "Serpent Hunter",        CFrame.new(-16665, 105, 1580),   CFrame.new(-16521, 106, 1488)},
        {2575, 9999, "TikiQuest3",        2, "Skull Slayer",          CFrame.new(-16665, 105, 1580),   CFrame.new(-16855, 122, 1478)},
    },
}

-- 6B. DANH SÁCH TỌA ĐỘ TẤT CẢ CÁC ĐẢO (DỊCH CHUYỂN NHANH)
Panda.Data.Islands = {
    [1] = {
        {"🏝️ Đảo Khởi Đầu (Hải Tặc)",     CFrame.new(1071, 16, 1426)},
        {"⚓ Căn Cứ Hải Quân (Starter)",    CFrame.new(-2573, 7, 2046)},
        {"🌴 Đảo Rừng (Jungle)",            CFrame.new(-1249, 11, 341)},
        {"🏴‍☠️ Làng Hải Tặc (Buggy)",       CFrame.new(-1122, 5, 3855)},
        {"🏜️ Sa Mạc (Desert)",              CFrame.new(1094, 6, 4192)},
        {"❄️ Làng Tuyết (Frozen Village)",  CFrame.new(1198, 27, -1211)},
        {"🏛️ Thành Phố Giữa (Middle Town)", CFrame.new(-655, 8, 1436)},
        {"⚔️ Pháo Đài Hải Quân (Marine)",   CFrame.new(-4505, 20, 4260)},
        {"☁️ Đảo Trên Trời (Skylands 1)",   CFrame.new(-4970, 717, -2622)},
        {"⛓️ Nhà Tù (Prison)",              CFrame.new(4854, 6, 740)},
        {"🏟️ Đấu Trường (Colosseum)",       CFrame.new(-1428, 7, -3014)},
        {"🌋 Làng Dung Nham (Magma)",       CFrame.new(-5231, 8, 8467)},
        {"🐠 Thành Phố Người Cá (Underwater)",CFrame.new(61163, 12, 1819)},
        {"🌩️ Đảo Thần Enel (Upper Sky)",    CFrame.new(-7894, 5547, -380)},
        {"⛲ Thành Phố Đài Phun Nước",      CFrame.new(5132, 4, 4037)},
        {"🎄 Đảo Bắc Cực (Noel Event)",     CFrame.new(-1080, 18, -1450)},
    },
    [2] = {
        {"☕ Quán Cafe (Kingdom of Rose)",  CFrame.new(-385, 73, 297)},
        {"🌹 Vương Quốc Hoa Hồng",          CFrame.new(-429, 73, 1836)},
        {"🏭 Nhà Máy (Factory)",            CFrame.new(430, 210, -432)},
        {"🌿 Khu Rừng Xanh (Green Zone)",   CFrame.new(-2448, 73, -3210)},
        {"🪦 Nghĩa Địa (Graveyard)",        CFrame.new(-5411, 48, -721)},
        {"🏔️ Núi Tuyết (Snow Mountain)",    CFrame.new(511, 401, -5380)},
        {"🔥❄️ Đảo Nóng & Lạnh (Hot/Cold)", CFrame.new(-5924, 15, -4900)},
        {"🚢 Con Tàu Ma (Cursed Ship)",     CFrame.new(923, 125, 32885)},
        {"🧊 Lâu Đài Băng (Ice Castle)",    CFrame.new(5505, 40, -6178)},
        {"💀 Đảo Bị Lãng Quên (Forgotten)", CFrame.new(-3043, 238, -10191)},
        {"🌑 Đấu Trường Bóng Tối (Dark)",   CFrame.new(3780, 22, -3498)},
        {"🎄 Đảo Quà Noel (Sea 2)",         CFrame.new(-5200, 25, -4700)},
    },
    [3] = {
        {"⚓ Thị Trấn Cảng (Port Town)",    CFrame.new(-290, 44, 5580)},
        {"🐍 Đảo Hydra (Hydra Island)",     CFrame.new(5229, 604, 345)},
        {"🌳 Cây Cổ Thụ (Great Tree)",      CFrame.new(2174, 28, -6728)},
        {"🐢 Dinh Thự Rùa (Mansion)",       CFrame.new(-12550, 337, -7476)},
        {"🏰 Lâu Đài Trên Biển (Castle)",   CFrame.new(-5075, 314, -3150)},
        {"👻 Lâu Đài Ma Ám (Haunted)",      CFrame.new(-9515, 164, 5786)},
        {"🥜 Đảo Đậu Phộng (Peanut)",       CFrame.new(-2062, 50, -10232)},
        {"🍦 Đảo Kem (Ice Cream)",          CFrame.new(-902, 79, -10988)},
        {"🎂 Đảo Bánh Ngọt (Cake Land)",    CFrame.new(-1884, 19, -11666)},
        {"🍫 Đảo Socola (Chocolate)",       CFrame.new(228, 25, -12193)},
        {"🍭 Biển Kẹo Ngọt (Candy/Noel)",   CFrame.new(-1038, 10, -14076)},
        {"🗿 Tiền Đồn Tiki (Tiki Outpost)", CFrame.new(-16222, 9, 439)},
        {"🏛️ Đền Thời Gian (Temple)",       CFrame.new(28286, 14896, 102)},
    },
}

-- 6C. DANH SÁCH FULL BOSS CẢ 3 SEA
Panda.Data.Bosses = {
    [1] = {
        {"The Gorilla King",    CFrame.new(-1128, 40, -451)},
        {"Bobby",               CFrame.new(-1131, 14, 4080)},
        {"Yeti",                CFrame.new(1185, 106, -1518)},
        {"Mob Leader",          CFrame.new(-2848, 7, 5342)},
        {"Vice Admiral",        CFrame.new(-4807, 21, 4360)},
        {"Warden",              CFrame.new(5232, 5, 747)},
        {"Chief Warden",        CFrame.new(5232, 5, 747)},
        {"Swan",                CFrame.new(5232, 5, 747)},
        {"Magma Admiral",       CFrame.new(-5694, 18, 8735)},
        {"Fishman Lord",        CFrame.new(61350, 31, 1095)},
        {"Wysper",              CFrame.new(-7927, 5551, -637)},
        {"Thunder God",         CFrame.new(-7751, 5606, -2315)},
        {"Cyborg",              CFrame.new(6138, 10, 3939)},
        {"Saber Expert",        CFrame.new(-1458, 29, -50)},
    },
    [2] = {
        {"Diamond",             CFrame.new(-1569, 198, 15)},
        {"Jeremy",              CFrame.new(2316, 448, 787)},
        {"Fajita",              CFrame.new(-2085, 73, -4208)},
        {"Don Swan",            CFrame.new(2288, 15, 863)},
        {"Smoke Admiral",       CFrame.new(-5078, 24, -5352)},
        {"Awakened Ice Admiral",CFrame.new(6473, 297, -6944)},
        {"Tide Keeper",         CFrame.new(-3711, 77, -11469)},
        {"Darkbeard",           CFrame.new(3677, 62, -3144)},
        {"Cursed Captain",      CFrame.new(916, 181, 33422)},
        {"Order",               CFrame.new(-6221, 16, -5045)},
    },
    [3] = {
        {"Stone",               CFrame.new(-1049, 40, 6791)},
        {"Island Empress",      CFrame.new(5730, 602, 199)},
        {"Kilo Admiral",        CFrame.new(2889, 424, -7233)},
        {"Captain Elephant",    CFrame.new(-13393, 319, -8423)},
        {"Beautiful Pirate",    CFrame.new(5241, 23, 129)},
        {"Cake Queen",          CFrame.new(-710, 381, -11150)},
        {"Longma",              CFrame.new(-10218, 332, -9444)},
        {"Soul Reaper",         CFrame.new(-9515, 315, 6691)},
        {"rip_indra True Form", CFrame.new(-5332, 424, -2673)},
        {"Dough King",          CFrame.new(-2151, 149, -12404)},
        {"Cake Prince",         CFrame.new(-2151, 149, -12404)},
    },
}

-- 6D. DANH SÁCH CODE X2 EXP & RESET STATS (TỰ ĐỘNG NHẬP 1 BẤM)
Panda.Data.Codes = {
    "KITT_RESET",
    "Sub2CaptainMaui",
    "kittgaming",
    "Sub2Fer999",
    "Enyu_is_Pro",
    "Magicbus",
    "JCWK",
    "Starcodeheo",
    "Bluxxy",
    "fudd10_v2",
    "SUB2GAMERROBOT_EXP1",
    "SUB2GAMERROBOT_RESET1",
    "Sub2UncleKizaru",
    "Axiore",
    "Sub2Daigrock",
    "Bignews",
    "Sub2NoobMaster123",
    "StrawHatMaine",
    "TantaiGaming",
    "TheGreatAce",
    "Fudd10",
    "Chandler",
    "BIGNEWS",
    "SUB2OFFICIALNOOBIE",
    "ADMIN_TROLL",
    "GIFTING_HOURS",
    "NOEL2026",
    "WINTER2026",
}

-- 6E. DANH SÁCH VÕ CÔNG & SHOP MUA TỪ XA (COMMF_)
Panda.Data.FightingStyles = {
    {"🥊 Dark Step (Chân Đen)",      {"BuyBlackLeg"}},
    {"⚡ Electro (Điện)",            {"BuyElectro"}},
    {"🐟 Water Kung Fu (Người Cá)",  {"BuyFishmanKarate"}},
    {"🐉 Dragon Breath (Hơi Rồng)",  {"BlackbeardReward", "DragonClaw", "2"}},
    {"💥 Superhuman (Siêu Nhân)",    {"BuySuperhuman"}},
    {"🔥 Death Step (Tử Thần)",      {"BuyDeathStep"}},
    {"🌊 Sharkman Karate (Cá Mập)",  {"BuySharkmanKarate"}},
    {"🌩️ Electric Claw (Vuốt Điện)", {"BuyElectricClaw"}},
    {"🐲 Dragon Talon (Móng Rồng)",  {"BuyDragonTalon"}},
    {"👑 Godhuman (Thần Võ)",        {"BuyGodhuman"}},
    {"🩸 Sanguine Art (Huyết Nghệ)", {"BuySanguineArt"}},
}

Panda.Data.AbilitiesShop = {
    {"💨 Nhảy Trên Không (Geppo)",   {"BuyHaki", "Geppo"}},
    {"🖤 Haki Vũ Trang (Buso)",      {"BuyHaki", "Buso"}},
    {"⚡ Dịch Chuyển (Soru)",        {"BuyHaki", "Soru"}},
    {"👁️ Haki Quan Sát (Ken)",       {"KenTalk", "Buy"}},
    {"🔄 Đổi Tộc (3000 Frags)",      {"BlackbeardReward", "Reroll", "2"}},
    {"📊 Tẩy Điểm Chỉ Số (2500 F)",  {"BlackbeardReward", "Refund", "2"}},
}

Panda.Data.RaidChips = {
    "Flame", "Ice", "Quake", "Light", "Dark", "Spider",
    "Rumble", "Magma", "Buddha", "Sand", "Phoenix", "Dough"
}

-- Hàm tra cứu nhiệm vụ chuẩn theo Level hiện tại
function Panda.Data.GetCurrentQuest()
    local seaQuests = Panda.Data.Quests[Panda.Runtime.Sea]
    if not seaQuests then return nil end
    local lvl = Panda.GetLevel()
    for _, q in ipairs(seaQuests) do
        if lvl >= q[1] and lvl <= q[2] then
            return {
                QuestName = q[3],
                QuestIdx  = q[4],
                MobName   = q[5],
                NpcCF     = q[6],
                MobCF     = q[7],
            }
        end
    end
    local last = seaQuests[#seaQuests]
    return {
        QuestName = last[3],
        QuestIdx  = last[4],
        MobName   = last[5],
        NpcCF     = last[6],
        MobCF     = last[7],
    }
end

-- ===== HẾT PHẦN 1 / 4 (DÁN PHẦN 2 NGAY DƯỚI DÒNG NÀY — CHƯA BẤM COMMIT NHA) =====
-- ============================= PHẦN 2 / 4 ===================================
-- DỮ LIỆU BỔ SUNG UPDATE 31 (NOEL 2026: KRAMPUS, GIFT BOX, SEA LAIRS, VENOM)
-- + HỆ THỐNG GIAO DIỆN UX/UI CAO CẤP TỐI ƯU CẢM ỨNG MOBILE (DELTA)
-- ============================================================================

do
    -- Bổ sung cấu hình riêng cho Update 31 (24/12/2026 -> 04/01/2027)
    local u31Defaults = {
        AutoBreakGiftBox = false,      -- Tự bay tìm & đập Hộp Quà Noel rải trên đảo
        AutoFarmKrampus = false,       -- Tự đánh Boss Krampus 12/2026
        AutoNorthPolePresent = false,  -- Tự về Cây Thông Bắc Cực nhận quà trái Free
        AutoChimneyHelper = false,     -- Hỗ trợ tìm ống khói giao quà Santa Claus
        AutoFestiveGacha = false,      -- Tự quay Gacha Noel (250 Kẹo tại Zioles)
        AutoSeaLair = false,           -- Hỗ trợ đánh quái / Boss trong Sea Lairs lấy Fruit Shards
        ESPGiftBox = false,            -- Mắt thần soi Hộp Quà Noel & Quà Khổng Lồ
        QuickBarEnabled = true,        -- Thanh nút bấm nhanh 1 chạm nổi ngoài màn hình cho Panda Con
    }
    for k, v in pairs(u31Defaults) do
        if Panda.DefaultConfig[k] == nil then
            Panda.DefaultConfig[k] = v
        end
        if Panda.Config[k] == nil then
            Panda.Config[k] = v
        end
    end

    -- Cập nhật thêm bảng dữ liệu Update 31 mới nhất tháng 12/2026
    Panda.Data.Update31 = {
        EventEndDate = "04/01/2027",
        KrampusBossName = "Krampus",
        FestiveMobKeywords = {"elf", "festive", "krampus", "grinch", "thief", "santa", "reindeer", "snowman"},
        GiftBoxKeywords = {"gift", "present", "christmasbox", "holiday"},
        SeaLairKeywords = {"lair", "shard", "leviathan", "hydra", "venom", "warden"},
        ZiolesPos = {
            [1] = CFrame.new(-655, 8, 1436),       -- Middle Town (Sea 1)
            [2] = CFrame.new(-385, 73, 297),       -- Ngoài Cafe (Sea 2)
            [3] = CFrame.new(-5075, 314, -3150),   -- Castle on the Sea / Mansion (Sea 3)
        },
        ChromaticSkins2026 = {
            "Bluesteel Rocket",
            "Requiem Eagle",
            "Moonstone Ice",
            "Sundown Dark",
            "Daydream Portal",
            "Snow Leopard Tiger",
            "Frostbound Dragon",
            "Ravenous Venom",
        },
    }

    -- Thêm vài câu thoại cực cháy bắt trend Update 31 Noel 2026 cho Panda Con
    local extraQuotes = {
        "Krampus ơi ra đây! Panda con chuẩn bị sẵn 10 tất 30 quả châu rồi! 🧦🎄",
        "Venom Rework bản 12/2026 ngầu cháy máy! Đánh là dính độc xanh lè! 🐍💜",
        "Hộp quà ở đâu? Bay tới đập cái BÙM lấy kẹo quay Frostbound Dragon! 🎁🐉",
        "Đang đi giao quà ống khói cho ông già Noel, đừng ai cản đường nha! 🎅🏠",
        "Cày Sea Lairs gom Fruit Shards mở khóa Northern Dragon cùng Ba Panda! ❄️🐲",
    }
    for _, line in ipairs(extraQuotes) do
        table.insert(Panda.Quotes.Ticker, line)
    end
end

-- ============================================================================
-- 7. KHỞI TẠO KHUNG GIAO DIỆN CHÍNH (SCREEN GUI, TOAST, BONG BÓNG, QUICK BAR)
-- ============================================================================
do
    local S = Panda.Services
    local UI = Panda.UI
    local GuiParent = Panda.Compat.GetGuiParent()

    UI.SearchItems = {} -- Lưu danh sách thẻ để thanh tìm kiếm lọc tức thì
    UI.ActiveTabName = nil

    -- Tạo ScreenGui chính
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = Panda.GuiName
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = GuiParent
    UI.ScreenGui = ScreenGui

    -- Tạo thư mục chứa toàn bộ ESP
    local ESPFolder = Instance.new("Folder")
    ESPFolder.Name = "PandaHub_ESP_Container"
    ESPFolder.Parent = GuiParent
    Panda.ESP.Folder = ESPFolder

    -- Màn hình trắng tiết kiệm pin khi treo máy AFK (WhiteScreenAFK)
    local WhiteOverlay = Instance.new("Frame")
    WhiteOverlay.Name = "AFK_WhiteScreen"
    WhiteOverlay.Size = UDim2.new(1, 0, 1, 0)
    WhiteOverlay.BackgroundColor3 = Color3.fromRGB(246, 242, 234)
    WhiteOverlay.Visible = false
    WhiteOverlay.ZIndex = 1
    WhiteOverlay.Parent = ScreenGui

    local WhiteTxt = Instance.new("TextLabel")
    WhiteTxt.Size = UDim2.new(1, -40, 0, 120)
    WhiteTxt.Position = UDim2.new(0, 20, 0.5, -60)
    WhiteTxt.BackgroundTransparency = 1
    WhiteTxt.Font = Enum.Font.GothamBlack
    WhiteTxt.TextSize = 20
    WhiteTxt.TextColor3 = Color3.fromRGB(70, 60, 50)
    WhiteTxt.TextWrapped = true
    WhiteTxt.Text = "🐼 PANDA HUB VN — CHẾ ĐỘ TIẾT KIỆM PIN TREO MÁY\n(Tắt công tắc 'Màn Hình Trắng AFK' trong Cài Đặt để xem lại game)"
    WhiteTxt.Parent = WhiteOverlay
    UI.WhiteOverlay = WhiteOverlay

    -- ========================================================================
    -- 7A. HỆ THỐNG THÔNG BÁO TRƯỢT (TOAST NOTIFICATIONS)
    -- ========================================================================
    local ToastHolder = Instance.new("Frame")
    ToastHolder.Name = "ToastHolder"
    ToastHolder.Size = UDim2.new(0, 305, 0, 240)
    ToastHolder.Position = UDim2.new(1, -318, 1, -252)
    ToastHolder.BackgroundTransparency = 1
    ToastHolder.ZIndex = 50
    ToastHolder.Parent = ScreenGui

    local ToastLayout = Instance.new("UIListLayout", ToastHolder)
    ToastLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    ToastLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    ToastLayout.Padding = UDim.new(0, 6)

    function Panda.Notify(msg, kind, duration)
        if not Panda.Config.ShowNotif then return end
        if not Panda.Alive then return end
        local t = Panda.GetTheme()
        local accentColor = t.Accent
        local prefix = "🐼 "
        if kind == "success" then
            accentColor = t.Success
            prefix = "✅ "
        elseif kind == "danger" then
            accentColor = t.Danger
            prefix = "⚠️ "
        elseif kind == "event" then
            accentColor = Color3.fromRGB(214, 52, 62)
            prefix = "🎄 "
        end

        local card = Instance.new("Frame")
        card.Size = UDim2.new(1, 0, 0, 42)
        card.BackgroundColor3 = t.Card
        card.BackgroundTransparency = 0.04
        card.ClipsDescendants = true
        card.ZIndex = 51
        card.Parent = ToastHolder

        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 11)
        local stroke = Instance.new("UIStroke", card)
        stroke.Color = accentColor
        stroke.Thickness = 1.5

        local bar = Instance.new("Frame")
        bar.Size = UDim2.new(0, 5, 1, 0)
        bar.BackgroundColor3 = accentColor
        bar.BorderSizePixel = 0
        bar.ZIndex = 52
        bar.Parent = card

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -18, 1, -4)
        lbl.Position = UDim2.new(0, 12, 0, 2)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamSemibold
        lbl.TextSize = 12
        lbl.TextColor3 = t.Text
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.TextWrapped = true
        lbl.ZIndex = 52
        lbl.Text = prefix .. tostring(msg)
        lbl.Parent = card

        -- Thanh đếm ngược thời gian biến mất ở đáy thẻ
        local prog = Instance.new("Frame")
        prog.Size = UDim2.new(1, 0, 0, 2)
        prog.Position = UDim2.new(0, 0, 1, -2)
        prog.BackgroundColor3 = accentColor
        prog.BorderSizePixel = 0
        prog.ZIndex = 53
        prog.Parent = card

        local life = duration or 2.8
        S.TweenService:Create(prog, TweenInfo.new(life, Enum.EasingStyle.Linear), {
            Size = UDim2.new(0, 0, 0, 2)
        }):Play()

        task.delay(life, function()
            if card and card.Parent then
                local tw = S.TweenService:Create(card, TweenInfo.new(0.25), {BackgroundTransparency = 1})
                S.TweenService:Create(lbl, TweenInfo.new(0.25), {TextTransparency = 1}):Play()
                S.TweenService:Create(bar, TweenInfo.new(0.25), {BackgroundTransparency = 1}):Play()
                tw:Play()
                tw.Completed:Wait()
                if card then card:Destroy() end
            end
        end)
    end

    -- ========================================================================
    -- 7B. HÀM KÉO THẢ MƯỢT CHO MOBILE (CHỐNG NHẢY KHI CHẠM CẢM ỨNG)
    -- ========================================================================
    function UI.MakeDraggable(handle, target)
        local dragging = false
        local dragInput, dragStart, startPos

        Panda.AddConn(handle.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = input.Position
                startPos = target.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        dragging = false
                    end
                end)
            end
        end))

        Panda.AddConn(handle.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch then
                dragInput = input
            end
        end))

        Panda.AddConn(S.UserInputService.InputChanged:Connect(function(input)
            if dragging and input == dragInput then
                local delta = input.Position - dragStart
                target.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + delta.X,
                    startPos.Y.Scale, startPos.Y.Offset + delta.Y
                )
            end
        end))
    end

    -- ========================================================================
    -- 7C. KHUNG MENU CHÍNH + BONG BÓNG THU GỌN (🐼) + THANH BẤM NHANH 1 CHẠM
    -- ========================================================================
    local Main = Instance.new("Frame")
    Main.Name = "MainWindow"
    Main.Size = UDim2.new(0, 520, 0, 355)
    Main.AnchorPoint = Vector2.new(0.5, 0.5)
    Main.Position = UDim2.new(0.5, 0, 0.5, 0)
    Main.ClipsDescendants = true
    Main.ZIndex = 10
    Main.Parent = ScreenGui
    UI.Main = Main

    Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 16)
    local MainStroke = Instance.new("UIStroke", Main)
    MainStroke.Thickness = 1.8

    local MainScale = Instance.new("UIScale", Main)
    MainScale.Scale = Panda.Config.UIScale or 1.0
    UI.MainScale = MainScale

    Panda.BindTheme(function(t)
        Main.BackgroundColor3 = t.Bg
        MainStroke.Color = t.Stroke
    end)

    -- Bong bóng gấu trúc khi bấm nút thu gọn (−)
    local Bubble = Instance.new("TextButton")
    Bubble.Name = "PandaBubble"
    Bubble.Size = UDim2.new(0, 58, 0, 58)
    Bubble.Position = UDim2.new(0, 18, 0.36, 0)
    Bubble.Text = "🐼"
    Bubble.TextSize = 28
    Bubble.Font = Enum.Font.GothamBold
    Bubble.Visible = false
    Bubble.AutoButtonColor = true
    Bubble.ZIndex = 30
    Bubble.Parent = ScreenGui
    UI.Bubble = Bubble

    Instance.new("UICorner", Bubble).CornerRadius = UDim.new(1, 0)
    local BubbleStroke = Instance.new("UIStroke", Bubble)
    BubbleStroke.Thickness = 2.2

    local BubbleBadge = Instance.new("TextLabel")
    BubbleBadge.Size = UDim2.new(0, 44, 0, 16)
    BubbleBadge.Position = UDim2.new(0.5, -22, 1, -10)
    BubbleBadge.Font = Enum.Font.GothamBlack
    BubbleBadge.TextSize = 9
    BubbleBadge.Text = "OPEN"
    BubbleBadge.ZIndex = 31
    BubbleBadge.Parent = Bubble
    Instance.new("UICorner", BubbleBadge).CornerRadius = UDim.new(1, 0)

    Panda.BindTheme(function(t)
        Bubble.BackgroundColor3 = t.Card
        BubbleStroke.Color = t.Accent
        BubbleBadge.BackgroundColor3 = t.Accent
        BubbleBadge.TextColor3 = t.BtnText
    end)

    UI.MakeDraggable(Bubble, Bubble)

    Bubble.MouseButton1Click:Connect(function()
        Bubble.Visible = false
        Main.Visible = true
        Panda.Notify("Hú òa! Panda Hub bung lụa trở lại rồi nè! ✨", "normal", 2.0)
    end)

    -- Thanh Bấm Nhanh 1 Chạm nổi góc trên (cho Panda Con bật nhanh khi đang đánh nhau)
    local QuickBar = Instance.new("Frame")
    QuickBar.Name = "QuickActionBar"
    QuickBar.Size = UDim2.new(0, 260, 0, 34)
    QuickBar.Position = UDim2.new(0.5, -130, 0, 10)
    QuickBar.Visible = Panda.Config.QuickBarEnabled
    QuickBar.ZIndex = 25
    QuickBar.Parent = ScreenGui
    UI.QuickBar = QuickBar

    Instance.new("UICorner", QuickBar).CornerRadius = UDim.new(1, 0)
    local QBStroke = Instance.new("UIStroke", QuickBar)
    QBStroke.Thickness = 1.4

    local QBLayout = Instance.new("UIListLayout", QuickBar)
    QBLayout.FillDirection = Enum.FillDirection.Horizontal
    QBLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    QBLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    QBLayout.Padding = UDim.new(0, 5)

    Panda.BindTheme(function(t)
        QuickBar.BackgroundColor3 = t.Card
        QBStroke.Color = t.Stroke
    end)
    UI.MakeDraggable(QuickBar, QuickBar)

    UI.QuickButtons = {}
    function UI.AddQuickPill(label, configKey, onToggle)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0, 58, 0, 24)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 10
        b.Text = label
        b.AutoButtonColor = false
        b.ZIndex = 26
        b.Parent = QuickBar
        Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)

        local function refresh()
            local t = Panda.GetTheme()
            local on = configKey and Panda.Config[configKey]
            b.BackgroundColor3 = on and t.Accent or t.Top
            b.TextColor3 = on and t.BtnText or t.Text
        end
        Panda.BindTheme(refresh)
        UI.QuickButtons[label] = refresh

        b.MouseButton1Click:Connect(function()
            if configKey then
                Panda.Config[configKey] = not Panda.Config[configKey]
                Panda.SaveConfig()
                refresh()
                if onToggle then task.spawn(onToggle, Panda.Config[configKey]) end
            elseif onToggle then
                task.spawn(onToggle)
            end
        end)
        return b
    end

    -- ========================================================================
    -- 7D. THANH TIÊU ĐỀ (TOP BAR) + THANH TRẠNG THÁI LIVE + THANH TÌM KIẾM
    -- ========================================================================
    local TopBar = Instance.new("Frame")
    TopBar.Name = "TopBar"
    TopBar.Size = UDim2.new(1, 0, 0, 50)
    TopBar.BorderSizePixel = 0
    TopBar.ZIndex = 12
    TopBar.Parent = Main
    UI.MakeDraggable(TopBar, Main)

    local TopTitle = Instance.new("TextLabel")
    TopTitle.Size = UDim2.new(1, -120, 0, 22)
    TopTitle.Position = UDim2.new(0, 14, 0, 5)
    TopTitle.BackgroundTransparency = 1
    TopTitle.Font = Enum.Font.GothamBlack
    TopTitle.TextSize = 14
    TopTitle.TextXAlignment = Enum.TextXAlignment.Left
    TopTitle.Text = "🐼 PANDA HUB VN • UPDATE 31 NOEL 2026 (KEYLESS)"
    TopTitle.ZIndex = 13
    TopTitle.Parent = TopBar

    local TopSub = Instance.new("TextLabel")
    TopSub.Size = UDim2.new(1, -120, 0, 16)
    TopSub.Position = UDim2.new(0, 14, 0, 27)
    TopSub.BackgroundTransparency = 1
    TopSub.Font = Enum.Font.GothamMedium
    TopSub.TextSize = 11
    TopSub.TextXAlignment = Enum.TextXAlignment.Left
    TopSub.Text = Panda.Quotes.Ticker[1]
    TopSub.ZIndex = 13
    TopSub.Parent = TopBar
    UI.TopSub = TopSub

    -- Nút đổi nhanh Theme (🎨)
    local ThemeBtn = Instance.new("TextButton")
    ThemeBtn.Size = UDim2.new(0, 30, 0, 28)
    ThemeBtn.Position = UDim2.new(1, -108, 0.5, -14)
    ThemeBtn.Font = Enum.Font.GothamBold
    ThemeBtn.TextSize = 14
    ThemeBtn.Text = "🎨"
    ThemeBtn.ZIndex = 13
    ThemeBtn.Parent = TopBar
    Instance.new("UICorner", ThemeBtn).CornerRadius = UDim.new(0, 8)

    local themeOrder = {"KemSua", "DemToi", "NoelDo", "Matcha"}
    ThemeBtn.MouseButton1Click:Connect(function()
        local curIdx = 1
        for i, key in ipairs(themeOrder) do
            if key == Panda.Config.Theme then curIdx = i; break end
        end
        local nextKey = themeOrder[(curIdx % #themeOrder) + 1]
        Panda.ApplyTheme(nextKey)
        Panda.Notify("Đổi áo mới: " .. Panda.Themes[nextKey].Name .. " siêu mlem! 🎨", "success", 2.0)
    end)

    -- Nút Thu Gọn (−)
    local MinBtn = Instance.new("TextButton")
    MinBtn.Size = UDim2.new(0, 30, 0, 28)
    MinBtn.Position = UDim2.new(1, -74, 0.5, -14)
    MinBtn.Font = Enum.Font.GothamBlack
    MinBtn.TextSize = 18
    MinBtn.Text = "−"
    MinBtn.ZIndex = 13
    MinBtn.Parent = TopBar
    Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 8)

    MinBtn.MouseButton1Click:Connect(function()
        Main.Visible = false
        Bubble.Visible = true
        Panda.Notify("Thu gọn thành cục bông 🐼! Chạm vô để mở lại!", "normal", 2.0)
    end)

    -- Nút Đóng Hẳn (✕) — sẽ gán hàm dọn sạch ở Phần 4
    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Size = UDim2.new(0, 30, 0, 28)
    CloseBtn.Position = UDim2.new(1, -40, 0.5, -14)
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.TextSize = 14
    CloseBtn.Text = "✕"
    CloseBtn.ZIndex = 13
    CloseBtn.Parent = TopBar
    Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)
    UI.CloseBtn = CloseBtn

    -- Dải thông số Live (Sea, Level, FPS, Ping) ngay dưới TopBar
    local StatusStrip = Instance.new("Frame")
    StatusStrip.Name = "StatusStrip"
    StatusStrip.Size = UDim2.new(1, 0, 0, 26)
    StatusStrip.Position = UDim2.new(0, 0, 0, 50)
    StatusStrip.BorderSizePixel = 0
    StatusStrip.ZIndex = 12
    StatusStrip.Parent = Main

    local StatusLabel = Instance.new("TextLabel")
    StatusLabel.Size = UDim2.new(1, -155, 1, 0)
    StatusLabel.Position = UDim2.new(0, 12, 0, 0)
    StatusLabel.BackgroundTransparency = 1
    StatusLabel.Font = Enum.Font.GothamBold
    StatusLabel.TextSize = 10
    StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
    StatusLabel.Text = "🌊 Sea " .. Panda.Runtime.Sea .. " | ⭐ Lv." .. Panda.GetLevel() .. " | ⚡ 60 FPS | 📶 0ms"
    StatusLabel.ZIndex = 13
    StatusLabel.Parent = StatusStrip
    UI.StatusLabel = StatusLabel

    -- Ô Tìm Kiếm Nhanh tính năng (🔍) nằm góc phải dải StatusStrip
    local SearchBox = Instance.new("TextBox")
    SearchBox.Size = UDim2.new(0, 136, 0, 20)
    SearchBox.Position = UDim2.new(1, -144, 0.5, -10)
    SearchBox.Font = Enum.Font.Gotham
    SearchBox.TextSize = 10
    SearchBox.PlaceholderText = "🔍 Tìm nhanh..."
    SearchBox.Text = ""
    SearchBox.ClearTextOnFocus = false
    SearchBox.ZIndex = 13
    SearchBox.Parent = StatusStrip
    Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 6)
    local SearchStroke = Instance.new("UIStroke", SearchBox)
    SearchStroke.Thickness = 1

    Panda.BindTheme(function(t)
        TopBar.BackgroundColor3 = t.Top
        local isRedTop = (Panda.Config.Theme == "NoelDo")
        TopTitle.TextColor3 = isRedTop and Color3.fromRGB(255, 255, 255) or t.Text
        TopSub.TextColor3 = isRedTop and Color3.fromRGB(255, 232, 232) or t.SubText
        ThemeBtn.BackgroundColor3 = t.Card
        ThemeBtn.TextColor3 = t.Text
        MinBtn.BackgroundColor3 = t.Card
        MinBtn.TextColor3 = t.Text
        CloseBtn.BackgroundColor3 = t.Danger
        CloseBtn.TextColor3 = t.BtnText
        StatusStrip.BackgroundColor3 = t.Side
        StatusLabel.TextColor3 = t.SubText
        SearchBox.BackgroundColor3 = t.Card
        SearchBox.TextColor3 = t.Text
        SearchBox.PlaceholderColor3 = t.SubText
        SearchStroke.Color = t.Stroke
    end)

    -- ========================================================================
    -- 7E. THANH TAB BÊN TRÁI (CÓ CUỘN DỌC) + KHUNG TRANG BÊN PHẢI
    -- ========================================================================
    local Sidebar = Instance.new("ScrollingFrame")
    Sidebar.Name = "Sidebar"
    Sidebar.Size = UDim2.new(0, 126, 1, -76)
    Sidebar.Position = UDim2.new(0, 0, 0, 76)
    Sidebar.BorderSizePixel = 0
    Sidebar.ScrollBarThickness = 2
    Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
    Sidebar.ZIndex = 11
    Sidebar.Parent = Main

    local SideLayout = Instance.new("UIListLayout", Sidebar)
    SideLayout.Padding = UDim.new(0, 5)
    SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    local SidePad = Instance.new("UIPadding", Sidebar)
    SidePad.PaddingTop = UDim.new(0, 8)
    SidePad.PaddingBottom = UDim.new(0, 10)
    SidePad.PaddingLeft = UDim.new(0, 7)
    SidePad.PaddingRight = UDim.new(0, 7)

    local PageHolder = Instance.new("Frame")
    PageHolder.Name = "PageHolder"
    PageHolder.Size = UDim2.new(1, -126, 1, -76)
    PageHolder.Position = UDim2.new(0, 126, 0, 76)
    PageHolder.BackgroundTransparency = 1
    PageHolder.ZIndex = 11
    PageHolder.Parent = Main
    UI.PageHolder = PageHolder

    Panda.BindTheme(function(t)
        Sidebar.BackgroundColor3 = t.Side
    end)

    function UI.SelectTab(name)
        UI.ActiveTabName = name
        local t = Panda.GetTheme()
        for tabName, data in pairs(Panda.Tabs) do
            local isSel = (tabName == name)
            data.Page.Visible = isSel
            data.Btn.BackgroundColor3 = isSel and t.Accent or t.Card
            data.Btn.TextColor3 = isSel and t.BtnText or t.Text
        end
    end

    Panda.BindTheme(function()
        if UI.ActiveTabName then UI.SelectTab(UI.ActiveTabName) end
    end)

    function UI.CreateTab(name, iconLabel)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 34)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        btn.Text = iconLabel
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.AutoButtonColor = false
        btn.ZIndex = 12
        btn.Parent = Sidebar
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)
        local bPad = Instance.new("UIPadding", btn)
        bPad.PaddingLeft = UDim.new(0, 9)

        local page = Instance.new("ScrollingFrame")
        page.Name = "Page_" .. name
        page.Size = UDim2.new(1, 0, 1, 0)
        page.BackgroundTransparency = 1
        page.BorderSizePixel = 0
        page.ScrollBarThickness = 4
        page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        page.CanvasSize = UDim2.new(0, 0, 0, 0)
        page.Visible = false
        page.ZIndex = 12
        page.Parent = PageHolder

        local layout = Instance.new("UIListLayout", page)
        layout.Padding = UDim.new(0, 7)
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        local pad = Instance.new("UIPadding", page)
        pad.PaddingTop = UDim.new(0, 9)
        pad.PaddingBottom = UDim.new(0, 16)
        pad.PaddingLeft = UDim.new(0, 10)
        pad.PaddingRight = UDim.new(0, 12)

        Panda.Tabs[name] = {Btn = btn, Page = page}
        btn.MouseButton1Click:Connect(function()
            UI.SelectTab(name)
        end)
        return page
    end

    -- Lọc nhanh các thẻ tính năng theo từ khóa gõ vào SearchBox
    SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        local q = string.lower(SearchBox.Text or "")
        for _, entry in ipairs(UI.SearchItems) do
            if entry.Obj and entry.Obj.Parent then
                if q == "" then
                    entry.Obj.Visible = true
                else
                    entry.Obj.Visible = (string.find(entry.Key, q, 1, true) ~= nil)
                end
            end
        end
    end)

    local function registerSearch(obj, text)
        table.insert(UI.SearchItems, {
            Obj = obj,
            Key = string.lower(tostring(text or "")),
        })
    end

    -- ========================================================================
    -- 8. BỘ LINH KIỆN UI MOBILE SIÊU TO RÕ (SECTION, INFO, TOGGLE, STEPPER,
    --    SLIDER, BUTTON, CHOICES, DROPDOWN)
    -- ========================================================================

    -- 8.1 Tiêu đề mục (Section)
    function UI.AddSection(page, title)
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 0, 20)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBlack
        lbl.TextSize = 11
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Text = "▸ " .. string.upper(title)
        lbl.ZIndex = 13
        lbl.Parent = page
        Panda.BindTheme(function(t) lbl.TextColor3 = t.Accent end)
        return lbl
    end

    -- 8.2 Thẻ thông tin động (Live Info Card)
    function UI.AddInfoCard(page, title, initialBody)
        local card = Instance.new("Frame")
        card.Size = UDim2.new(1, 0, 0, 56)
        card.ZIndex = 13
        card.Parent = page
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
        local stroke = Instance.new("UIStroke", card)
        stroke.Thickness = 1.2

        local head = Instance.new("TextLabel")
        head.Size = UDim2.new(1, -18, 0, 18)
        head.Position = UDim2.new(0, 10, 0, 6)
        head.BackgroundTransparency = 1
        head.Font = Enum.Font.GothamBlack
        head.TextSize = 12
        head.TextXAlignment = Enum.TextXAlignment.Left
        head.Text = title
        head.ZIndex = 14
        head.Parent = card

        local body = Instance.new("TextLabel")
        body.Size = UDim2.new(1, -18, 0, 28)
        body.Position = UDim2.new(0, 10, 0, 24)
        body.BackgroundTransparency = 1
        body.Font = Enum.Font.GothamMedium
        body.TextSize = 11
        body.TextXAlignment = Enum.TextXAlignment.Left
        body.TextWrapped = true
        body.Text = initialBody or ""
        body.ZIndex = 14
        body.Parent = card

        Panda.BindTheme(function(t)
            card.BackgroundColor3 = t.CardAlt
            stroke.Color = t.Accent
            head.TextColor3 = t.Accent
            body.TextColor3 = t.Text
        end)

        return {
            Card = card,
            SetText = function(newBody)
                if body and body.Parent then body.Text = tostring(newBody) end
            end,
            SetTitle = function(newTitle)
                if head and head.Parent then head.Text = tostring(newTitle) end
            end,
        }
    end

    -- 8.3 Công tắc bật/tắt (Toggle) có tự lưu Config
    function UI.AddToggle(page, title, desc, configKey, callback)
        local val = (configKey and Panda.Config[configKey]) or false
        local card = Instance.new("Frame")
        card.Size = UDim2.new(1, 0, 0, desc and 50 or 40)
        card.ZIndex = 13
        card.Parent = page
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
        local stroke = Instance.new("UIStroke", card)
        stroke.Thickness = 1

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -68, 0, 18)
        lbl.Position = UDim2.new(0, 10, 0, desc and 7 or 11)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 12
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Text = title
        lbl.ZIndex = 14
        lbl.Parent = card

        local sub
        if desc then
            sub = Instance.new("TextLabel")
            sub.Size = UDim2.new(1, -68, 0, 16)
            sub.Position = UDim2.new(0, 10, 0, 27)
            sub.BackgroundTransparency = 1
            sub.Font = Enum.Font.Gotham
            sub.TextSize = 10
            sub.TextXAlignment = Enum.TextXAlignment.Left
            sub.Text = desc
            sub.ZIndex = 14
            sub.Parent = card
        end

        local switch = Instance.new("TextButton")
        switch.Size = UDim2.new(0, 48, 0, 24)
        switch.Position = UDim2.new(1, -58, 0.5, -12)
        switch.Text = ""
        switch.AutoButtonColor = false
        switch.ZIndex = 14
        switch.Parent = card
        Instance.new("UICorner", switch).CornerRadius = UDim.new(1, 0)

        local knob = Instance.new("Frame")
        knob.Size = UDim2.new(0, 18, 0, 18)
        knob.Position = val and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
        knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        knob.ZIndex = 15
        knob.Parent = switch
        Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

        local function refresh()
            local t = Panda.GetTheme()
            card.BackgroundColor3 = t.Card
            stroke.Color = val and t.Accent or t.Stroke
            lbl.TextColor3 = t.Text
            if sub then sub.TextColor3 = t.SubText end
            switch.BackgroundColor3 = val and t.Accent or t.AccentOff
            S.TweenService:Create(knob, TweenInfo.new(0.16), {
                Position = val and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
            }):Play()
        end

        Panda.BindTheme(refresh)
        registerSearch(card, title .. " " .. (desc or ""))

        local function setVal(newVal, silent)
            val = newVal and true or false
            if configKey then
                Panda.Config[configKey] = val
                Panda.SaveConfig()
            end
            refresh()
            if not silent and callback then
                task.spawn(callback, val)
            end
        end

        switch.MouseButton1Click:Connect(function()
            setVal(not val, false)
        end)

        return {Set = setVal, Get = function() return val end, Card = card}
    end

    -- 8.4 Bộ tăng giảm nút (−) / (+) siêu tiện trên cảm ứng điện thoại
    function UI.AddStepper(page, title, minV, maxV, step, configKey, suffix, callback)
        local val = (configKey and Panda.Config[configKey]) or minV
        local card = Instance.new("Frame")
        card.Size = UDim2.new(1, 0, 0, 42)
        card.ZIndex = 13
        card.Parent = page
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
        local stroke = Instance.new("UIStroke", card)
        stroke.Thickness = 1

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -142, 1, 0)
        lbl.Position = UDim2.new(0, 10, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 12
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Text = title
        lbl.ZIndex = 14
        lbl.Parent = card

        local minus = Instance.new("TextButton")
        minus.Size = UDim2.new(0, 30, 0, 26)
        minus.Position = UDim2.new(1, -130, 0.5, -13)
        minus.Font = Enum.Font.GothamBlack
        minus.TextSize = 16
        minus.Text = "−"
        minus.ZIndex = 14
        minus.Parent = card
        Instance.new("UICorner", minus).CornerRadius = UDim.new(0, 7)

        local valLbl = Instance.new("TextLabel")
        valLbl.Size = UDim2.new(0, 60, 0, 26)
        valLbl.Position = UDim2.new(1, -98, 0.5, -13)
        valLbl.BackgroundTransparency = 1
        valLbl.Font = Enum.Font.GothamBlack
        valLbl.TextSize = 12
        valLbl.Text = tostring(val) .. (suffix or "")
        valLbl.ZIndex = 14
        valLbl.Parent = card

        local plus = Instance.new("TextButton")
        plus.Size = UDim2.new(0, 30, 0, 26)
        plus.Position = UDim2.new(1, -38, 0.5, -13)
        plus.Font = Enum.Font.GothamBlack
        plus.TextSize = 16
        plus.Text = "+"
        plus.ZIndex = 14
        plus.Parent = card
        Instance.new("UICorner", plus).CornerRadius = UDim.new(0, 7)

        Panda.BindTheme(function(t)
            card.BackgroundColor3 = t.Card
            stroke.Color = t.Stroke
            lbl.TextColor3 = t.Text
            valLbl.TextColor3 = t.Accent
            minus.BackgroundColor3 = t.Top
            minus.TextColor3 = t.Text
            plus.BackgroundColor3 = t.Accent
            plus.TextColor3 = t.BtnText
        end)

        registerSearch(card, title)

        local function setVal(newV)
            val = math.clamp(math.floor(newV * 100 + 0.5) / 100, minV, maxV)
            valLbl.Text = tostring(val) .. (suffix or "")
            if configKey then
                Panda.Config[configKey] = val
                Panda.SaveConfig()
            end
            if callback then task.spawn(callback, val) end
        end

        minus.MouseButton1Click:Connect(function() setVal(val - step) end)
        plus.MouseButton1Click:Connect(function() setVal(val + step) end)

        return {Set = setVal, Get = function() return val end}
    end

    -- 8.5 Thanh kéo trượt mượt (Touch Slider)
    function UI.AddSlider(page, title, minV, maxV, configKey, suffix, callback)
        local val = (configKey and Panda.Config[configKey]) or minV
        local card = Instance.new("Frame")
        card.Size = UDim2.new(1, 0, 0, 54)
        card.ZIndex = 13
        card.Parent = page
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
        local stroke = Instance.new("UIStroke", card)
        stroke.Thickness = 1

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -80, 0, 18)
        lbl.Position = UDim2.new(0, 10, 0, 6)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 12
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Text = title
        lbl.ZIndex = 14
        lbl.Parent = card

        local valLbl = Instance.new("TextLabel")
        valLbl.Size = UDim2.new(0, 66, 0, 18)
        valLbl.Position = UDim2.new(1, -76, 0, 6)
        valLbl.BackgroundTransparency = 1
        valLbl.Font = Enum.Font.GothamBlack
        valLbl.TextSize = 12
        valLbl.TextXAlignment = Enum.TextXAlignment.Right
        valLbl.Text = tostring(val) .. (suffix or "")
        valLbl.ZIndex = 14
        valLbl.Parent = card

        local track = Instance.new("Frame")
        track.Size = UDim2.new(1, -24, 0, 10)
        track.Position = UDim2.new(0, 12, 0, 32)
        track.ZIndex = 14
        track.Parent = card
        Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

        local fill = Instance.new("Frame")
        local pct0 = math.clamp((val - minV) / math.max(maxV - minV, 0.001), 0, 1)
        fill.Size = UDim2.new(pct0, 0, 1, 0)
        fill.ZIndex = 15
        fill.Parent = track
        Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

        local dragging = false
        local function updateFromX(absX)
            local rel = math.clamp((absX - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
            local newV = math.floor(minV + (maxV - minV) * rel + 0.5)
            val = math.clamp(newV, minV, maxV)
            fill.Size = UDim2.new(rel, 0, 1, 0)
            valLbl.Text = tostring(val) .. (suffix or "")
            if configKey then Panda.Config[configKey] = val end
            if callback then callback(val) end
        end

        Panda.AddConn(track.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                updateFromX(input.Position.X)
            end
        end))

        Panda.AddConn(S.UserInputService.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch) then
                updateFromX(input.Position.X)
            end
        end))

        Panda.AddConn(S.UserInputService.InputEnded:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch) then
                dragging = false
                Panda.SaveConfig()
            end
        end))

        Panda.BindTheme(function(t)
            card.BackgroundColor3 = t.Card
            stroke.Color = t.Stroke
            lbl.TextColor3 = t.Text
            valLbl.TextColor3 = t.Accent
            track.BackgroundColor3 = t.AccentOff
            fill.BackgroundColor3 = t.Accent
        end)

        registerSearch(card, title)
    end

    -- 8.6 Nút bấm hành động (Action Button)
    function UI.AddButton(page, title, callback, style)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 36)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 12
        btn.Text = title
        btn.ZIndex = 13
        btn.Parent = page
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

        Panda.BindTheme(function(t)
            if style == "danger" then
                btn.BackgroundColor3 = t.Danger
                btn.TextColor3 = t.BtnText
            elseif style == "success" then
                btn.BackgroundColor3 = t.Success
                btn.TextColor3 = t.BtnText
            elseif style == "soft" then
                btn.BackgroundColor3 = t.Top
                btn.TextColor3 = t.Text
            else
                btn.BackgroundColor3 = t.Accent
                btn.TextColor3 = t.BtnText
            end
        end)

        registerSearch(btn, title)
        btn.MouseButton1Click:Connect(function()
            if callback then task.spawn(callback) end
        end)
        return btn
    end

    -- 8.7 Bộ chọn ngang (Segmented Choices)
    function UI.AddChoices(page, title, options, configKey, callback)
        local selected = (configKey and Panda.Config[configKey]) or options[1]
        local card = Instance.new("Frame")
        card.Size = UDim2.new(1, 0, 0, 64)
        card.ZIndex = 13
        card.Parent = page
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
        local stroke = Instance.new("UIStroke", card)
        stroke.Thickness = 1

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -20, 0, 18)
        lbl.Position = UDim2.new(0, 10, 0, 6)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 12
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Text = title
        lbl.ZIndex = 14
        lbl.Parent = card

        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, -20, 0, 28)
        row.Position = UDim2.new(0, 10, 0, 28)
        row.BackgroundTransparency = 1
        row.ZIndex = 14
        row.Parent = card

        local rl = Instance.new("UIListLayout", row)
        rl.FillDirection = Enum.FillDirection.Horizontal
        rl.Padding = UDim.new(0, 5)

        local btns = {}
        local function refresh()
            local t = Panda.GetTheme()
            card.BackgroundColor3 = t.Card
            stroke.Color = t.Stroke
            lbl.TextColor3 = t.Text
            for _, info in ipairs(btns) do
                local on = (info.Opt == selected)
                info.Btn.BackgroundColor3 = on and t.Accent or t.Top
                info.Btn.TextColor3 = on and t.BtnText or t.Text
            end
        end

        for _, opt in ipairs(options) do
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(1 / #options, -4, 1, 0)
            b.Font = Enum.Font.GothamBold
            b.TextSize = 11
            b.Text = opt
            b.ZIndex = 15
            b.Parent = row
            Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
            table.insert(btns, {Opt = opt, Btn = b})
            b.MouseButton1Click:Connect(function()
                selected = opt
                if configKey then
                    Panda.Config[configKey] = opt
                    Panda.SaveConfig()
                end
                refresh()
                if callback then task.spawn(callback, opt) end
            end)
        end

        Panda.BindTheme(refresh)
        registerSearch(card, title)
    end

    -- 8.8 Danh sách xổ xuống tối ưu cảm ứng (Expandable Dropdown)
    function UI.AddDropdown(page, title, options, defaultVal, callback)
        local current = defaultVal or (options and options[1]) or "Chưa chọn"
        local expanded = false

        local wrapper = Instance.new("Frame")
        wrapper.Size = UDim2.new(1, 0, 0, 42)
        wrapper.ClipsDescendants = true
        wrapper.ZIndex = 13
        wrapper.Parent = page
        Instance.new("UICorner", wrapper).CornerRadius = UDim.new(0, 10)
        local stroke = Instance.new("UIStroke", wrapper)
        stroke.Thickness = 1

        local headBtn = Instance.new("TextButton")
        headBtn.Size = UDim2.new(1, 0, 0, 42)
        headBtn.BackgroundTransparency = 1
        headBtn.Text = ""
        headBtn.ZIndex = 14
        headBtn.Parent = wrapper

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -36, 0, 16)
        lbl.Position = UDim2.new(0, 10, 0, 4)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 11
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Text = title
        lbl.ZIndex = 14
        lbl.Parent = headBtn

        local valLbl = Instance.new("TextLabel")
        valLbl.Size = UDim2.new(1, -36, 0, 16)
        valLbl.Position = UDim2.new(0, 10, 0, 21)
        valLbl.BackgroundTransparency = 1
        valLbl.Font = Enum.Font.GothamSemibold
        valLbl.TextSize = 11
        valLbl.TextXAlignment = Enum.TextXAlignment.Left
        valLbl.Text = "▸ " .. tostring(current)
        valLbl.ZIndex = 14
        valLbl.Parent = headBtn

        local arrow = Instance.new("TextLabel")
        arrow.Size = UDim2.new(0, 24, 0, 24)
        arrow.Position = UDim2.new(1, -30, 0.5, -12)
        arrow.BackgroundTransparency = 1
        arrow.Font = Enum.Font.GothamBlack
        arrow.TextSize = 14
        arrow.Text = "▾"
        arrow.ZIndex = 14
        arrow.Parent = headBtn

        local listFrame = Instance.new("ScrollingFrame")
        listFrame.Size = UDim2.new(1, -16, 0, 130)
        listFrame.Position = UDim2.new(0, 8, 0, 44)
        listFrame.BackgroundTransparency = 1
        listFrame.BorderSizePixel = 0
        listFrame.ScrollBarThickness = 3
        listFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
        listFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
        listFrame.ZIndex = 14
        listFrame.Parent = wrapper

        local ll = Instance.new("UIListLayout", listFrame)
        ll.Padding = UDim.new(0, 4)

        local function rebuild(newOpts)
            for _, ch in ipairs(listFrame:GetChildren()) do
                if ch:IsA("TextButton") then ch:Destroy() end
            end
            local t = Panda.GetTheme()
            for _, opt in ipairs(newOpts or {}) do
                local item = Instance.new("TextButton")
                item.Size = UDim2.new(1, -4, 0, 28)
                item.Font = Enum.Font.GothamSemibold
                item.TextSize = 11
                item.Text = tostring(opt)
                item.TextXAlignment = Enum.TextXAlignment.Left
                item.BackgroundColor3 = (opt == current) and t.Accent or t.Top
                item.TextColor3 = (opt == current) and t.BtnText or t.Text
                item.ZIndex = 15
                item.Parent = listFrame
                Instance.new("UICorner", item).CornerRadius = UDim.new(0, 7)
                local p = Instance.new("UIPadding", item)
                p.PaddingLeft = UDim.new(0, 9)

                item.MouseButton1Click:Connect(function()
                    current = opt
                    valLbl.Text = "▸ " .. tostring(current)
                    expanded = false
                    arrow.Text = "▾"
                    wrapper.Size = UDim2.new(1, 0, 0, 42)
                    rebuild(newOpts)
                    if callback then task.spawn(callback, opt) end
                end)
            end
        end

        local curOpts = options or {}
        headBtn.MouseButton1Click:Connect(function()
            expanded = not expanded
            arrow.Text = expanded and "▴" or "▾"
            local listH = math.min(#curOpts * 32 + 10, 140)
            wrapper.Size = UDim2.new(1, 0, 0, expanded and (46 + listH) or 42)
            listFrame.Size = UDim2.new(1, -16, 0, listH)
        end)

        Panda.BindTheme(function(t)
            wrapper.BackgroundColor3 = t.Card
            stroke.Color = expanded and t.Accent or t.Stroke
            lbl.TextColor3 = t.Text
            valLbl.TextColor3 = t.Accent
            arrow.TextColor3 = t.SubText
            rebuild(curOpts)
        end)

        registerSearch(wrapper, title)

        return {
            Refresh = function(nextOpts)
                curOpts = nextOpts or {}
                rebuild(curOpts)
            end,
            Get = function() return current end,
        }
    end
end

-- ===== HẾT PHẦN 2 / 4 (DÁN PHẦN 3 NGAY DƯỚI DÒNG NÀY — CHƯA BẤM COMMIT NHA) =====
