-- ============================================================
-- 🐼 PANDA HUB VN | BẢN NOEL 2026 KEYLESS ĐỘC QUYỀN 🎄
-- Thiết kế riêng cho Ba Panda & Panda Con (Tối ưu Delta Mobile)
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")

local LP = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Xóa bản cũ nếu bấm chạy lại để khỏi trùng UI
local GUI_NAME = "PandaHubVN_Noel2026"
local function getGuiParent()
    local ok, res = pcall(function() return gethui and gethui() end)
    if ok and res then return res end
    local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok2 and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end

local GuiParent = getGuiParent()
if GuiParent:FindFirstChild(GUI_NAME) then
    GuiParent[GUI_NAME]:Destroy()
end

-- ============================================================
-- TRẠNG THÁI & CẤU HÌNH
-- ============================================================
local State = {
    Alive = true,
    Theme = "Beige", -- "Beige" hoặc "Dark"
    UIScale = 1.0,
    WeaponType = "Melee", -- Melee / Sword / Blox Fruit

    -- Farm & Chiến đấu
    AutoFarmLevel = false,
    AutoFarmNearest = false,
    BringMob = true,
    FastAttack = false,
    AutoHaki = true,
    FarmHeight = 12,
    TweenSpeed = 300,

    -- PvP
    AutoPvP = false,
    AimlockPvP = false,
    ESPPlayer = false,

    -- Nhân vật
    CustomSpeed = false,
    WalkSpeed = 60,
    CustomJump = false,
    JumpPower = 90,
    InfJump = false,
    Noclip = false,
    WalkOnWater = false,

    -- Trái & Quà & Map
    AutoCollectFruit = false,
    AutoCollectGift = false,
    AutoCollectChest = false,
    ESPFruit = false,

    -- Tối ưu & Hệ thống
    NoFogFPS = false,
    FullBright = false,
    AntiAFK = true,
}

local Connections = {}
local ActiveTween = nil
local WaterPart = nil
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "PandaHub_ESP"
ESPFolder.Parent = GuiParent

local FunnyLines = {
    "Panda con bật mode đại ca biển cả rồi nè! 🐼⚔️",
    "Quái ơi đừng chạy, anh Panda tới phát kẹo đây! 🍬💥",
    "Trái xịn ở đâu, Panda con hốt sạch tới đó! 🍎🚀",
    "Lag là cái gì? Ăn được hông? Xóa sương mù phát mượt liền! 🧈",
    "Chạy trên nước như ninja làng Lá luôn á trời! 🌊🥷",
    "Acc 15k của Ba Panda mà quẩy như acc 15 triệu! 😎👑",
    "Noel 2026 không có gấu? Có Panda con cân hết! 🎄🎁",
    "Ai PvP với Panda con coi chừng rớt nón nha! 🎩🔥",
}

local function addConn(conn)
    table.insert(Connections, conn)
    return conn
end

local function getChar()
    local c = LP.Character
    if c and c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildOfClass("Humanoid") then
        return c, c.HumanoidRootPart, c:FindFirstChildOfClass("Humanoid")
    end
    return nil, nil, nil
end

-- ============================================================
-- BẢNG MÀU (KEM SỮA SANG CHẢNH & ĐÊM TỐI HUYỀN BÍ)
-- ============================================================
local Themes = {
    Beige = {
        Bg = Color3.fromRGB(249, 245, 238),
        Top = Color3.fromRGB(241, 233, 220),
        Side = Color3.fromRGB(244, 238, 227),
        Card = Color3.fromRGB(255, 253, 249),
        Stroke = Color3.fromRGB(218, 206, 188),
        Text = Color3.fromRGB(48, 41, 35),
        SubText = Color3.fromRGB(122, 110, 96),
        Accent = Color3.fromRGB(224, 118, 62),
        AccentOff = Color3.fromRGB(205, 194, 178),
        Danger = Color3.fromRGB(217, 78, 78),
        BtnText = Color3.fromRGB(255, 255, 255),
    },
    Dark = {
        Bg = Color3.fromRGB(24, 24, 30),
        Top = Color3.fromRGB(32, 32, 41),
        Side = Color3.fromRGB(28, 28, 36),
        Card = Color3.fromRGB(38, 38, 48),
        Stroke = Color3.fromRGB(64, 64, 80),
        Text = Color3.fromRGB(244, 242, 238),
        SubText = Color3.fromRGB(165, 165, 180),
        Accent = Color3.fromRGB(255, 136, 77),
        AccentOff = Color3.fromRGB(72, 72, 88),
        Danger = Color3.fromRGB(230, 82, 82),
        BtnText = Color3.fromRGB(255, 255, 255),
    },
}

local ThemeHooks = {}
local function bindTheme(fn)
    table.insert(ThemeHooks, fn)
    fn(Themes[State.Theme])
end

local function applyTheme(name)
    State.Theme = name
    local t = Themes[name]
    for _, fn in ipairs(ThemeHooks) do
        pcall(fn, t)
    end
end

-- ============================================================
-- TẠO SCREEN GUI & HỆ THỐNG THÔNG BÁO LẦY LỘI
-- ============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = GUI_NAME
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GuiParent

local ToastHolder = Instance.new("Frame")
ToastHolder.Size = UDim2.new(0, 290, 0, 180)
ToastHolder.Position = UDim2.new(1, -305, 1, -195)
ToastHolder.BackgroundTransparency = 1
ToastHolder.Parent = ScreenGui

local ToastList = Instance.new("UIListLayout")
ToastList.VerticalAlignment = Enum.VerticalAlignment.Bottom
ToastList.Padding = UDim.new(0, 6)
ToastList.Parent = ToastHolder

local function Notify(msg)
    local t = Themes[State.Theme]
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, 38)
    card.BackgroundColor3 = t.Card
    card.BackgroundTransparency = 0.05
    card.Parent = ToastHolder

    local corner = Instance.new("UICorner", card)
    corner.CornerRadius = UDim.new(0, 10)
    local stroke = Instance.new("UIStroke", card)
    stroke.Color = t.Accent
    stroke.Thickness = 1.4

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -16, 1, 0)
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 12
    lbl.TextColor3 = t.Text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextWrapped = true
    lbl.Text = "🐼 " .. msg
    lbl.Parent = card

    task.delay(2.8, function()
        if card and card.Parent then
            local tw = TweenService:Create(card, TweenInfo.new(0.28), {BackgroundTransparency = 1})
            TweenService:Create(lbl, TweenInfo.new(0.28), {TextTransparency = 1}):Play()
            tw:Play()
            tw.Completed:Wait()
            if card then card:Destroy() end
        end
    end)
end

-- ============================================================
-- KÉO THẢ MƯỢT CHO MOBILE (TOUCH + MOUSE)
-- ============================================================
local function makeDraggable(dragHandle, targetFrame)
    local dragging = false
    local dragStart, startPos

    addConn(dragHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = targetFrame.Position
        end
    end))

    addConn(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            targetFrame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end))

    addConn(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))
end

-- ============================================================
-- KHUNG CHÍNH + BONG BÓNG THU GỌN 🐼
-- ============================================================
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 465, 0, 315)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.Position = UDim2.new(0.5, 0, 0.5, 0)
Main.ClipsDescendants = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner", Main)
MainCorner.CornerRadius = UDim.new(0, 14)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Thickness = 1.6

local MainScale = Instance.new("UIScale", Main)
MainScale.Scale = State.UIScale

bindTheme(function(t)
    Main.BackgroundColor3 = t.Bg
    MainStroke.Color = t.Stroke
end)

-- Bong bóng nổi khi bấm dấu "-"
local Bubble = Instance.new("TextButton")
Bubble.Name = "PandaBubble"
Bubble.Size = UDim2.new(0, 56, 0, 56)
Bubble.Position = UDim2.new(0, 22, 0.35, 0)
Bubble.Text = "🐼"
Bubble.TextSize = 28
Bubble.Font = Enum.Font.GothamBold
Bubble.Visible = false
Bubble.AutoButtonColor = true
Bubble.Parent = ScreenGui

local BubbleCorner = Instance.new("UICorner", Bubble)
BubbleCorner.CornerRadius = UDim.new(1, 0)
local BubbleStroke = Instance.new("UIStroke", Bubble)
BubbleStroke.Thickness = 2

bindTheme(function(t)
    Bubble.BackgroundColor3 = t.Card
    BubbleStroke.Color = t.Accent
end)

makeDraggable(Bubble, Bubble)

Bubble.MouseButton1Click:Connect(function()
    Bubble.Visible = false
    Main.Visible = true
    Notify("Hú òa! Panda Hub quay lại lợi hại hơn xưa! 🐼✨")
end)

-- Thanh tiêu đề (TopBar)
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 46)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main
makeDraggable(TopBar, Main)

local TopTitle = Instance.new("TextLabel")
TopTitle.Size = UDim2.new(1, -105, 0, 22)
TopTitle.Position = UDim2.new(0, 14, 0, 4)
TopTitle.BackgroundTransparency = 1
TopTitle.Font = Enum.Font.GothamBlack
TopTitle.TextSize = 14
TopTitle.TextXAlignment = Enum.TextXAlignment.Left
TopTitle.Text = "🐼 PANDA HUB VN • NOEL 2026 (KEYLESS)"
TopTitle.Parent = TopBar

local TopSub = Instance.new("TextLabel")
TopSub.Size = UDim2.new(1, -105, 0, 16)
TopSub.Position = UDim2.new(0, 14, 0, 25)
TopSub.BackgroundTransparency = 1
TopSub.Font = Enum.Font.GothamMedium
TopSub.TextSize = 11
TopSub.TextXAlignment = Enum.TextXAlignment.Left
TopSub.Text = FunnyLines[1]
TopSub.Parent = TopBar

-- Nút Thu Gọn (-)
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 32, 0, 28)
MinBtn.Position = UDim2.new(1, -76, 0.5, -14)
MinBtn.Font = Enum.Font.GothamBlack
MinBtn.TextSize = 18
MinBtn.Text = "−"
MinBtn.Parent = TopBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 8)

-- Nút Đóng Hẳn (✕)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 32, 0, 28)
CloseBtn.Position = UDim2.new(1, -38, 0.5, -14)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Text = "✕"
CloseBtn.Parent = TopBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

bindTheme(function(t)
    TopBar.BackgroundColor3 = t.Top
    TopTitle.TextColor3 = t.Text
    TopSub.TextColor3 = t.SubText
    MinBtn.BackgroundColor3 = t.Card
    MinBtn.TextColor3 = t.Text
    CloseBtn.BackgroundColor3 = t.Danger
    CloseBtn.TextColor3 = t.BtnText
end)

MinBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    Bubble.Visible = true
    Notify("Thu gọn thành cục bông 🐼! Bấm vô để mở lại nha!")
end)

-- Đổi câu thoại lầy lội mỗi 8 giây cho Panda con đọc vui mắt
task.spawn(function()
    local idx = 1
    while State.Alive do
        task.wait(8)
        if not State.Alive then break end
        idx = (idx % #FunnyLines) + 1
        TopSub.Text = FunnyLines[idx]
    end
end)

-- ============================================================
-- THANH TAB BÊN TRÁI & KHUNG NỘI DUNG BÊN PHẢI
-- ============================================================
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 118, 1, -46)
Sidebar.Position = UDim2.new(0, 0, 0, 46)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local SideLayout = Instance.new("UIListLayout", Sidebar)
SideLayout.Padding = UDim.new(0, 6)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
local SidePad = Instance.new("UIPadding", Sidebar)
SidePad.PaddingTop = UDim.new(0, 10)
SidePad.PaddingLeft = UDim.new(0, 8)
SidePad.PaddingRight = UDim.new(0, 8)

local PageHolder = Instance.new("Frame")
PageHolder.Size = UDim2.new(1, -118, 1, -46)
PageHolder.Position = UDim2.new(0, 118, 0, 46)
PageHolder.BackgroundTransparency = 1
PageHolder.Parent = Main

bindTheme(function(t)
    Sidebar.BackgroundColor3 = t.Side
end)

local Tabs = {}
local ActiveTabName = nil

local function selectTab(name)
    ActiveTabName = name
    local t = Themes[State.Theme]
    for tabName, data in pairs(Tabs) do
        local isSel = (tabName == name)
        data.Page.Visible = isSel
        data.Btn.BackgroundColor3 = isSel and t.Accent or t.Card
        data.Btn.TextColor3 = isSel and t.BtnText or t.Text
    end
end

bindTheme(function()
    if ActiveTabName then selectTab(ActiveTabName) end
end)

local function createTab(name, iconLabel)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.Text = iconLabel
    btn.AutoButtonColor = false
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Visible = false
    page.Parent = PageHolder

    local layout = Instance.new("UIListLayout", page)
    layout.Padding = UDim.new(0, 7)
    local pad = Instance.new("UIPadding", page)
    pad.PaddingTop = UDim.new(0, 10)
    pad.PaddingBottom = UDim.new(0, 14)
    pad.PaddingLeft = UDim.new(0, 10)
    pad.PaddingRight = UDim.new(0, 12)

    Tabs[name] = {Btn = btn, Page = page}
    btn.MouseButton1Click:Connect(function() selectTab(name) end)
    return page
end

-- ============================================================
-- BỘ TẠO NÚT BẤM SIÊU TO RÕ DỄ CHỌT TRÊN ĐIỆN THOẠI
-- ============================================================
local function addSection(page, title)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 20)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBlack
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Text = "▸ " .. string.upper(title)
    lbl.Parent = page
    bindTheme(function(t) lbl.TextColor3 = t.Accent end)
end

local function addToggle(page, title, desc, defaultVal, callback)
    local val = defaultVal or false
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, desc and 48 or 38)
    card.Parent = page
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
    local stroke = Instance.new("UIStroke", card)
    stroke.Thickness = 1

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -68, 0, 18)
    lbl.Position = UDim2.new(0, 10, 0, desc and 6 or 10)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Text = title
    lbl.Parent = card

    local sub
    if desc then
        sub = Instance.new("TextLabel")
        sub.Size = UDim2.new(1, -68, 0, 15)
        sub.Position = UDim2.new(0, 10, 0, 26)
        sub.BackgroundTransparency = 1
        sub.Font = Enum.Font.Gotham
        sub.TextSize = 10
        sub.TextXAlignment = Enum.TextXAlignment.Left
        sub.Text = desc
        sub.Parent = card
    end

    local switch = Instance.new("TextButton")
    switch.Size = UDim2.new(0, 46, 0, 24)
    switch.Position = UDim2.new(1, -56, 0.5, -12)
    switch.Text = ""
    switch.AutoButtonColor = false
    switch.Parent = card
    Instance.new("UICorner", switch).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 18, 0, 18)
    knob.Position = val and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.Parent = switch
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local function refresh()
        local t = Themes[State.Theme]
        card.BackgroundColor3 = t.Card
        stroke.Color = val and t.Accent or t.Stroke
        lbl.TextColor3 = t.Text
        if sub then sub.TextColor3 = t.SubText end
        switch.BackgroundColor3 = val and t.Accent or t.AccentOff
        TweenService:Create(knob, TweenInfo.new(0.16), {
            Position = val and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
        }):Play()
    end

    bindTheme(refresh)
    switch.MouseButton1Click:Connect(function()
        val = not val
        refresh()
        if callback then task.spawn(callback, val) end
    end)
end

-- Nút tăng giảm (-) / (+) siêu dễ bấm trên cảm ứng điện thoại
local function addStepper(page, title, minV, maxV, step, defaultVal, suffix, callback)
    local val = defaultVal
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, 40)
    card.Parent = page
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
    local stroke = Instance.new("UIStroke", card)
    stroke.Thickness = 1

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -135, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Text = title
    lbl.Parent = card

    local minus = Instance.new("TextButton")
    minus.Size = UDim2.new(0, 28, 0, 26)
    minus.Position = UDim2.new(1, -124, 0.5, -13)
    minus.Font = Enum.Font.GothamBlack
    minus.TextSize = 16
    minus.Text = "−"
    minus.Parent = card
    Instance.new("UICorner", minus).CornerRadius = UDim.new(0, 7)

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0, 56, 0, 26)
    valLbl.Position = UDim2.new(1, -94, 0.5, -13)
    valLbl.BackgroundTransparency = 1
    valLbl.Font = Enum.Font.GothamBold
    valLbl.TextSize = 12
    valLbl.Text = tostring(val) .. (suffix or "")
    valLbl.Parent = card

    local plus = Instance.new("TextButton")
    plus.Size = UDim2.new(0, 28, 0, 26)
    plus.Position = UDim2.new(1, -36, 0.5, -13)
    plus.Font = Enum.Font.GothamBlack
    plus.TextSize = 16
    plus.Text = "+"
    plus.Parent = card
    Instance.new("UICorner", plus).CornerRadius = UDim.new(0, 7)

    bindTheme(function(t)
        card.BackgroundColor3 = t.Card
        stroke.Color = t.Stroke
        lbl.TextColor3 = t.Text
        valLbl.TextColor3 = t.Accent
        minus.BackgroundColor3 = t.Top
        minus.TextColor3 = t.Text
        plus.BackgroundColor3 = t.Accent
        plus.TextColor3 = t.BtnText
    end)

    local function updateVal(newV)
        val = math.clamp(math.floor(newV * 100 + 0.5) / 100, minV, maxV)
        valLbl.Text = tostring(val) .. (suffix or "")
        if callback then callback(val) end
    end

    minus.MouseButton1Click:Connect(function() updateVal(val - step) end)
    plus.MouseButton1Click:Connect(function() updateVal(val + step) end)
end

local function addButton(page, title, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.Text = title
    btn.Parent = page
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
    bindTheme(function(t)
        btn.BackgroundColor3 = t.Accent
        btn.TextColor3 = t.BtnText
    end)
    btn.MouseButton1Click:Connect(function()
        if callback then task.spawn(callback) end
    end)
end

local function addChoices(page, title, options, defaultIdx, callback)
    local selected = options[defaultIdx]
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, 62)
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
    lbl.Parent = card

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -20, 0, 26)
    row.Position = UDim2.new(0, 10, 0, 28)
    row.BackgroundTransparency = 1
    row.Parent = card

    local rl = Instance.new("UIListLayout", row)
    rl.FillDirection = Enum.FillDirection.Horizontal
    rl.Padding = UDim.new(0, 6)

    local btns = {}
    local function refresh()
        local t = Themes[State.Theme]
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
        b.Size = UDim2.new(1 / #options, -5, 1, 0)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 11
        b.Text = opt
        b.Parent = row
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
        table.insert(btns, {Opt = opt, Btn = b})
        b.MouseButton1Click:Connect(function()
            selected = opt
            refresh()
            if callback then callback(opt) end
        end)
    end
    bindTheme(refresh)
end

-- ============================================================
-- CÁC HÀM LÕI BLOX FRUITS (FARM, ĐÁNH NHANH, BAY, QUÀ, NƯỚC)
-- ============================================================
local function stopTween()
    if ActiveTween then
        pcall(function() ActiveTween:Cancel() end)
        ActiveTween = nil
    end
end

local function tweenTo(targetCF)
    local _, hrp = getChar()
    if not hrp then return end
    local dist = (hrp.Position - targetCF.Position).Magnitude
    if dist < 5 then
        hrp.CFrame = targetCF
        return
    end
    stopTween()
    local duration = math.clamp(dist / math.max(State.TweenSpeed, 100), 0.08, 20)
    ActiveTween = TweenService:Create(hrp, TweenInfo.new(duration, Enum.EasingStyle.Linear), {CFrame = targetCF})
    ActiveTween:Play()
end

local function equipWeapon()
    local char, _, hum = getChar()
    if not char or not hum then return end
    local bp = LP:FindFirstChild("Backpack")
    if not bp then return end
    for _, tool in ipairs(bp:GetChildren()) do
        if tool:IsA("Tool") and (tool.ToolTip == State.WeaponType or State.WeaponType == "Bất Kỳ") then
            pcall(function() hum:EquipTool(tool) end)
            return
        end
    end
end

local function ensureBusoHaki()
    if not State.AutoHaki then return end
    local char = LP.Character
    if char and not char:FindFirstChild("HasBuso") then
        pcall(function()
            ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
        end)
    end
end

-- Fast Attack chuẩn Blox Fruits 2026 (RE/RegisterAttack + RE/RegisterHit + Fallback)
local NetModule = nil
pcall(function()
    NetModule = ReplicatedStorage:WaitForChild("Modules", 2):WaitForChild("Net", 2)
end)

local function doFastAttack(targetList)
    local char = LP.Character
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then
        pcall(function() tool:Activate() end)
    end
    if NetModule and targetList and #targetList > 0 then
        local regAtk = NetModule:FindFirstChild("RE/RegisterAttack")
        local regHit = NetModule:FindFirstChild("RE/RegisterHit")
        if regAtk and regHit then
            pcall(function()
                regAtk:FireServer(0)
                local mainPart = targetList[1]:FindFirstChild("Head") or targetList[1]:FindFirstChild("HumanoidRootPart")
                local hits = {}
                for _, mob in ipairs(targetList) do
                    local part = mob:FindFirstChild("HumanoidRootPart") or mob:FindFirstChild("Head")
                    if part then
                        table.insert(hits, {mob, part})
                    end
                end
                if mainPart then
                    regHit:FireServer(mainPart, hits)
                end
            end)
        end
    end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:Button1Down(Vector2.new(1280, 672))
    end)
end

local function getNearbyEnemies(maxDist, filterName)
    local _, hrp = getChar()
    local folder = workspace:FindFirstChild("Enemies")
    if not hrp or not folder then return {} end
    local list = {}
    for _, mob in ipairs(folder:GetChildren()) do
        local mHrp = mob:FindFirstChild("HumanoidRootPart")
        local mHum = mob:FindFirstChildOfClass("Humanoid")
        if mHrp and mHum and mHum.Health > 0 then
            if (not filterName) or string.find(mob.Name, filterName) then
                local d = (hrp.Position - mHrp.Position).Magnitude
                if d <= maxDist then
                    table.insert(list, {Mob = mob, Dist = d, Hrp = mHrp})
                end
            end
        end
    end
    table.sort(list, function(a, b) return a.Dist < b.Dist end)
    return list
end

-- Bảng nhiệm vụ mẫu nhanh cho các mốc phổ biến (tự chuyển Farm Gần Nhất nếu đang đảo mới 2026)
local function getQuestInfo()
    local lvl = 1
    pcall(function() lvl = LP.Data.Level.Value end)
    local pid = game.PlaceId
    if pid == 2753915549 then -- Sea 1
        if lvl < 15 then return "BanditQuest1", 1, "Bandit", CFrame.new(1059, 15, 1550)
        elseif lvl < 60 then return "JungleQuest", 1, "Monkey", CFrame.new(-1598, 35, 153)
        elseif lvl < 120 then return "BuggyQuest1", 1, "Pirate", CFrame.new(-1141, 4, 3831)
        elseif lvl < 300 then return "SnowQuest", 1, "Snow Bandit", CFrame.new(1389, 88, -1298)
        else return "FountainQuest", 1, "Galley Pirate", CFrame.new(5259, 38, 4050) end
    elseif pid == 4442272183 then -- Sea 2
        if lvl < 875 then return "Area1Quest", 1, "Raider", CFrame.new(-429, 73, 1836)
        elseif lvl < 1100 then return "Area2Quest", 1, "Swan Pirate", CFrame.new(632, 73, 918)
        else return "ForgottenQuest", 1, "Sea Soldier", CFrame.new(-3054, 236, -10142) end
    elseif pid == 7449423635 then -- Sea 3
        if lvl < 1775 then return "PiratePortQuest", 1, "Pirate Millionaire", CFrame.new(-290, 44, 5580)
        elseif lvl < 2100 then return "HauntedQuest1", 1, "Reborn Skeleton", CFrame.new(-9480, 142, 5566)
        elseif lvl < 2450 then return "ChocQuest1", 1, "Cocoa Warrior", CFrame.new(233, 29, -12201)
        else return "TikiQuest1", 1, "Isle Outlaw", CFrame.new(-16547, 55, -173) end
    end
    return nil
end

local function hasActiveQuest()
    local ok, visible = pcall(function()
        return LP.PlayerGui.Main.Quest.Visible
    end)
    return ok and visible
end

-- ============================================================
-- ĐỨNG TRÊN NƯỚC (3 LỚP BẢO VỆ SIÊU CHẮC)
-- ============================================================
local function setWalkOnWater(enabled)
    State.WalkOnWater = enabled
    local char = LP.Character
    if char then
        pcall(function() char:SetAttribute("WaterWalking", enabled) end)
    end
    pcall(function()
        local wb = workspace.Map:FindFirstChild("WaterBase-Plane")
        if wb then
            wb.Size = enabled and Vector3.new(1000, 112, 1000) or Vector3.new(1000, 80, 1000)
            wb.CanCollide = enabled
        end
    end)
    if enabled then
        if not WaterPart or not WaterPart.Parent then
            WaterPart = Instance.new("Part")
            WaterPart.Name = "PandaWaterPad"
            WaterPart.Size = Vector3.new(28, 1, 28)
            WaterPart.Anchored = true
            WaterPart.Transparency = 1
            WaterPart.CanCollide = true
            WaterPart.Parent = workspace
        end
    else
        if WaterPart then
            WaterPart:Destroy()
            WaterPart = nil
        end
    end
end

-- ============================================================
-- XÓA SƯƠNG MÙ + GIẢM LAG FPS BOOST + SÁNG TOÀN MAP
-- ============================================================
local function applyFPSBoost(on)
    State.NoFogFPS = on
    if on then
        Lighting.FogEnd = 9e9
        Lighting.FogStart = 9e9
        Lighting.GlobalShadows = false
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("Atmosphere") then
                pcall(function() v.Density = 0; v.Haze = 0; v.Glare = 0 end)
            elseif v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") then
                pcall(function() v.Enabled = false end)
            end
        end
        pcall(function()
            workspace.Terrain.WaterWaveSize = 0
            workspace.Terrain.WaterWaveSpeed = 0
            workspace.Terrain.WaterReflectance = 0
            workspace.Terrain.WaterTransparency = 0
        end)
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") then
                pcall(function() obj.Enabled = false end)
            elseif obj:IsA("BasePart") and not obj:IsDescendantOf(LP.Character or workspace) then
                pcall(function() obj.Material = Enum.Material.SmoothPlastic; obj.CastShadow = false end)
            end
        end
        Notify("Xóa sạch sương mù & lag! Máy mượt như bơ luôn! 🧈⚡")
    else
        Lighting.FogEnd = 2500
        Lighting.GlobalShadows = true
        Notify("Đã bật lại đồ họa mặc định nha Panda con! 🌤️")
    end
end

local function applyFullBright(on)
    State.FullBright = on
    if on then
        Lighting.Brightness = 2.2
        Lighting.ClockTime = 14
        Lighting.Ambient = Color3.fromRGB(185, 185, 185)
        Lighting.OutdoorAmbient = Color3.fromRGB(185, 185, 185)
        Notify("Bật đèn pha 1000W soi sáng cả bản đồ! ☀️😎")
    else
        Lighting.Brightness = 1
        Lighting.Ambient = Color3.fromRGB(70, 70, 70)
    end
end

-- ============================================================
-- TẠO 5 TAB MENU CHÍNH
-- ============================================================
local TabFarm = createTab("Farm", "⚔️ Farm & Quái")
local TabPvP  = createTab("PvP",  "🔥 PvP & Chiêu")
local TabChar = createTab("Char", "🏃 Nhân Vật")
local TabItem = createTab("Item", "🍎 Trái & Quà")
local TabSet  = createTab("Set",  "⚙️ Cài Đặt")

-- TAB 1: FARM & QUÁI
addSection(TabFarm, "Tự Động Cày Cấp & Đánh Quái")
addChoices(TabFarm, "Chọn Vũ Khí Cày Chính:", {"Melee", "Sword", "Blox Fruit"}, 1, function(v)
    State.WeaponType = v
    Notify("Đã rút hàng nóng: " .. v .. "! ⚔️🔥")
end)
addToggle(TabFarm, "Auto Farm Cấp (Tự Nhận NV)", "Tự chạy nhận nhiệm vụ + bay đánh quái cực mượt", false, function(v)
    State.AutoFarmLevel = v
    if not v then stopTween() end
    Notify(v and "Lên đồ đi cày cấp thôi Panda con ơi! 🚀🐼" or "Tạm nghỉ xả hơi uống matcha latte nha! 🍵")
end)
addToggle(TabFarm, "Farm Quái Gần Nhất", "Quái nào đứng gần là xử đẹp hết không tha!", false, function(v)
    State.AutoFarmNearest = v
    if not v then stopTween() end
    Notify(v and "Bật radar săn quái gần nhất! 🎯💥" or "Tắt Farm gần nhất rồi nè!")
end)
addToggle(TabFarm, "Auto Đánh Nhanh (Fast Attack)", "Chém gió tốc độ bàn thờ (Update 12/2026)", false, function(v)
    State.FastAttack = v
    Notify(v and "Tốc độ đánh x100! Quái chưa kịp ngáp! ⚡⚔️" or "Đã giảm tay xuống rồi nha!")
end)
addToggle(TabFarm, "Gom Quái (Bring Mob)", "Hút hết quái lại 1 cục đánh cho sướng tay", true, function(v)
    State.BringMob = v
end)
addToggle(TabFarm, "Tự Bật Haki Vũ Trang (Buso)", "Luôn bọc giáp đen ngầu lòi khỏi quên", true, function(v)
    State.AutoHaki = v
end)
addStepper(TabFarm, "Độ Cao Bay Trên Đầu Quái:", 6, 30, 2, 12, " m", function(v)
    State.FarmHeight = v
end)
addStepper(TabFarm, "Tốc Độ Bay (Tween Speed):", 150, 450, 25, 300, "", function(v)
    State.TweenSpeed = v
end)

-- TAB 2: PVP & CHIÊU
addSection(TabPvP, "Chế Độ Đấu Người Chơi (PvP)")
addToggle(TabPvP, "Auto PvP (Săn Người Gần Nhất)", "Tự bám sau lưng + vung chiêu liên hoàn", false, function(v)
    State.AutoPvP = v
    if not v then stopTween() end
    Notify(v and "Cảnh báo: Panda con đang đi săn Bounty! 💀👑" or "Hòa bình thế giới! Tắt Auto PvP nha 🕊️")
end)
addToggle(TabPvP, "Khóa Camera Mục Tiêu (Aimlock)", "Tự xoay góc nhìn dính chặt đối thủ gần nhất", false, function(v)
    State.AimlockPvP = v
    Notify(v and "Khóa chết mục tiêu! Hết đường chạy! 🎯🔥" or "Thả khóa camera rồi nè!")
end)
addToggle(TabPvP, "ESP Soi Người Chơi & Máu", "Nhìn xuyên tường thấy tên + khoảng cách địch", false, function(v)
    State.ESPPlayer = v
    Notify(v and "Bật mắt thần Byakugan soi hết cả server! 👀✨" or "Tắt soi người chơi rồi!")
end)
addButton(TabPvP, "⚡ Bật Nhanh Tộc V3 (Race Ability)", function()
    pcall(function() ReplicatedStorage.Remotes.CommE:FireServer("ActivateAbility") end)
    Notify("BÙM! Đã kích hoạt kỹ năng Tộc V3! 🔥🐉")
end)

-- TAB 3: NHÂN VẬT
addSection(TabChar, "Tốc Độ, Nhảy & Siêu Năng Lực")
addToggle(TabChar, "Bật Tùy Chỉnh Tốc Chạy", "Chạy nhanh như Flash hít khói cả đảo", false, function(v)
    State.CustomSpeed = v
    if not v then
        local char, _, hum = getChar()
        if hum then hum.WalkSpeed = 16 end
        if char then pcall(function() char:SetAttribute("SpeedMultiplier", 1) end) end
    end
    Notify(v and "Lắp tên lửa vô chân! Vút luôn! 🚀👟" or "Về tốc độ đi bộ bình thường nha!")
end)
addStepper(TabChar, "Chỉnh Tốc Chạy (WalkSpeed):", 16, 250, 10, 60, "", function(v)
    State.WalkSpeed = v
end)
addToggle(TabChar, "Bật Tùy Chỉnh Lực Nhảy", "Bật phát bay vút lên tận mây xanh", false, function(v)
    State.CustomJump = v
    if not v then
        local _, _, hum = getChar()
        if hum then hum.JumpPower = 50 end
    end
end)
addStepper(TabChar, "Chỉnh Lực Nhảy (JumpPower):", 50, 260, 15, 90, "", function(v)
    State.JumpPower = v
end)
addToggle(TabChar, "Nhảy Vô Hạn Trên Không", "Bấm nhảy liên tục như đi bộ trên mây", false, function(v)
    State.InfJump = v
    Notify(v and "Panda con mọc cánh rồi nè! 🪽☁️" or "Hạ cánh an toàn nha!")
end)
addToggle(TabChar, "Xuyên Tường (Noclip)", "Đi xuyên mọi bức tường & núi đá như ma", false, function(v)
    State.Noclip = v
    if not v then
        local char = LP.Character
        if char then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = true end
            end
        end
    end
    Notify(v and "Bật chế độ bóng ma đi xuyên tường! 👻🧱" or "Hóa người thật lại rồi nha!")
end)
addToggle(TabChar, "Đứng & Chạy Trên Mặt Nước", "Ăn trái ác quỷ vẫn chạy phà phà trên biển!", false, function(v)
    setWalkOnWater(v)
    Notify(v and "Khinh công đạp nước như phim kiếm hiệp! 🌊🥷" or "Tắt đi trên nước, cẩn thận ướt đồ nha!")
end)

-- TAB 4: TRÁI ÁC QUỶ & QUÀ NOEL 2026
addSection(TabItem, "Săn Trái Ác Quỷ, Quà Noel & Rương")
addToggle(TabItem, "Tự Động Nhặt Trái Ác Quỷ", "Có trái rơi trên map là bay vèo tới hốt liền!", false, function(v)
    State.AutoCollectFruit = v
    if not v then stopTween() end
    Notify(v and "Bật chế độ máy hút Trái Ác Quỷ! 🍎🐉" or "Tắt tự nhặt trái rồi nè!")
end)
addToggle(TabItem, "ESP Soi Trái Ác Quỷ Khắp Map", "Hiện tên trái + số mét để khỏi bỏ lỡ trái xịn", false, function(v)
    State.ESPFruit = v
    Notify(v and "Mở radar dò Trái Ác Quỷ toàn server! 📡🍏" or "Tắt radar dò trái rồi nha!")
end)
addToggle(TabItem, "Tự Nhặt Quà Giáng Sinh (Noel 2026)", "Thấy hộp quà rơi là Panda con hốt sạch! 🎄", false, function(v)
    State.AutoCollectGift = v
    if not v then stopTween() end
    Notify(v and "Đi lượm quà ông già Noel thôi nào! 🎅🎁" or "Tắt nhặt quà Noel nha!")
end)
addToggle(TabItem, "Tự Động Nhặt Rương Tiền (Beri)", "Bay gom sạch rương vàng rương bạc quanh đảo", false, function(v)
    State.AutoCollectChest = v
    if not v then stopTween() end
    Notify(v and "Đi làm tỷ phú Blox Fruits thôi! 💰✨" or "Tắt nhặt rương rồi nè!")
end)
addButton(TabItem, "🎲 Random Trái Ác Quỷ (Gacha)", function()
    pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "Buy") end)
    Notify("Úm ba la ra Kitsune / Dragon / Venom nha! 🤞🐉")
end)

-- TAB 5: CÀI ĐẶT GIAO DIỆN & MƯỢT MÁY
addSection(TabSet, "Giảm Lag & Tùy Chỉnh Giao Diện")
addToggle(TabSet, "Xóa Sương Mù & Giảm Lag (FPS Boost)", "Tắt hiệu ứng nặng, xóa mù, bao mượt máy!", false, function(v)
    applyFPSBoost(v)
end)
addToggle(TabSet, "Sáng Toàn Bản Đồ (Full Bright)", "Biến đêm thành ngày, nhìn rõ từng con kiến", false, function(v)
    applyFullBright(v)
end)
addStepper(TabSet, "Chỉnh Kích Cỡ Giao Diện (Scale):", 0.70, 1.35, 0.05, 1.0, "x", function(v)
    State.UIScale = v
    MainScale.Scale = v
end)
addChoices(TabSet, "Chọn Nhanh Cỡ Menu:", {"Nhỏ", "Chuẩn", "To", "Siêu To"}, 2, function(opt)
    local map = {["Nhỏ"] = 0.80, ["Chuẩn"] = 1.0, ["To"] = 1.15, ["Siêu To"] = 1.30}
    State.UIScale = map[opt] or 1.0
    MainScale.Scale = State.UIScale
    Notify("Đã chỉnh cỡ menu: " .. opt .. " cho Panda con dễ bấm! 👌")
end)
addChoices(TabSet, "Đổi Màu Giao Diện:", {"Kem Sữa", "Đêm Tối"}, 1, function(opt)
    applyTheme(opt == "Kem Sữa" and "Beige" or "Dark")
    Notify("Đổi áo mới " .. opt .. " siêu mlem luôn! 🎨✨")
end)
addToggle(TabSet, "Chống Văng Treo Máy (Anti-AFK)", "Treo máy 24/7 không lo bị Roblox đá ra", true, function(v)
    State.AntiAFK = v
end)
addButton(TabSet, "🔄 Vào Lại Server Hiện Tại (Rejoin)", function()
    Notify("Đang tải lại server trong 1 nốt nhạc... 🚀")
    pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
end)

selectTab("Farm")

-- ============================================================
-- CÁC VÒNG LẶP XỬ LÝ MƯỢT MÀ KHÔNG GÂY LAG
-- ============================================================

-- 1. Anti-AFK
addConn(LP.Idled:Connect(function()
    if State.AntiAFK then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end))

-- 2. Nhảy Vô Hạn
addConn(UserInputService.JumpRequest:Connect(function()
    if State.InfJump then
        local _, _, hum = getChar()
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end))

-- 3. Noclip + Đứng Trên Nước + Tốc Chạy + Nhảy + Aimlock
addConn(RunService.Stepped:Connect(function()
    if not State.Alive then return end
    local char, hrp, hum = getChar()
    if not char or not hrp or not hum then return end

    -- Xuyên tường & Chống rơi lúc bay Farm
    if State.Noclip or State.AutoFarmLevel or State.AutoFarmNearest or State.AutoCollectFruit or State.AutoCollectChest or State.AutoCollectGift or State.AutoPvP then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
        if State.AutoFarmLevel or State.AutoFarmNearest or State.AutoCollectFruit or State.AutoCollectChest or State.AutoCollectGift or State.AutoPvP then
            hrp.AssemblyLinearVelocity = Vector3.zero
        end
    end

    -- Đứng trên nước mượt mà
    if State.WalkOnWater and WaterPart and WaterPart.Parent then
        WaterPart.CFrame = CFrame.new(hrp.Position.X, -2.6, hrp.Position.Z)
        if hrp.Position.Y < 1.5 and hum:GetState() == Enum.HumanoidStateType.Swimming then
            hum:ChangeState(Enum.HumanoidStateType.Running)
            hrp.CFrame = CFrame.new(hrp.Position.X, 1.8, hrp.Position.Z)
        end
    end

    -- Tốc chạy & Lực nhảy
    if State.CustomSpeed then
        hum.WalkSpeed = State.WalkSpeed
        pcall(function() char:SetAttribute("SpeedMultiplier", math.max(1, State.WalkSpeed / 16)) end)
    end
    if State.CustomJump then
        hum.UseJumpPower = true
        hum.JumpPower = State.JumpPower
    end

    -- Aimlock Camera PvP
    if State.AimlockPvP then
        local bestP, bestD = nil, 250
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local pHum = plr.Character:FindFirstChildOfClass("Humanoid")
                if pHum and pHum.Health > 0 then
                    local d = (hrp.Position - plr.Character.HumanoidRootPart.Position).Magnitude
                    if d < bestD then bestD = d; bestP = plr.Character.HumanoidRootPart end
                end
            end
        end
        if bestP then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, bestP.Position)
        end
    end
end))

-- 4. Vòng Lặp Fast Attack độc lập (siêu nhanh nhưng nhẹ máy)
task.spawn(function()
    while State.Alive do
        task.wait(0.12)
        if State.FastAttack or State.AutoFarmLevel or State.AutoFarmNearest or State.AutoPvP then
            local targets = {}
            for _, info in ipairs(getNearbyEnemies(75)) do
                table.insert(targets, info.Mob)
            end
            if State.AutoPvP then
                local _, hrp = getChar()
                if hrp then
                    for _, plr in ipairs(Players:GetPlayers()) do
                        if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                            local pHum = plr.Character:FindFirstChildOfClass("Humanoid")
                            if pHum and pHum.Health > 0 and (hrp.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 65 then
                                table.insert(targets, plr.Character)
                            end
                        end
                    end
                end
            end
            if #targets > 0 then
                doFastAttack(targets)
            end
        end
    end
end)

-- 5. Vòng Lặp Chính: Nhặt Trái -> Quà Noel -> PvP -> Farm Cấp -> Farm Gần Nhất -> Rương
task.spawn(function()
    while State.Alive do
        task.wait(0.22)
        local char, hrp, hum = getChar()
        if not char or not hrp or not hum or hum.Health <= 0 then continue end

        -- Ưu tiên 1: Tự Động Nhặt Trái Ác Quỷ
        if State.AutoCollectFruit then
            local foundFruit = nil
            for _, obj in ipairs(workspace:GetChildren()) do
                if string.find(string.lower(obj.Name), "fruit") then
                    local part = obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart")
                    if part then foundFruit = part; break end
                end
            end
            if foundFruit then
                tweenTo(foundFruit.CFrame)
                continue
            end
        end

        -- Ưu tiên 2: Tự Động Nhặt Quà Giáng Sinh (Noel 2026)
        if State.AutoCollectGift then
            local giftPart = nil
            for _, obj in ipairs(workspace:GetDescendants()) do
                local n = string.lower(obj.Name)
                if (string.find(n, "present") or string.find(n, "gift")) and obj:IsA("BasePart") and obj.Transparency < 1 then
                    giftPart = obj; break
                end
            end
            if giftPart then
                tweenTo(giftPart.CFrame)
                continue
            end
        end

        -- Ưu tiên 3: Auto PvP
        if State.AutoPvP then
            equipWeapon()
            ensureBusoHaki()
            local bestPlr, bestDist = nil, 2500
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    local pHum = plr.Character:FindFirstChildOfClass("Humanoid")
                    if pHum and pHum.Health > 0 then
                        local d = (hrp.Position - plr.Character.HumanoidRootPart.Position).Magnitude
                        if d < bestDist then bestDist = d; bestPlr = plr.Character.HumanoidRootPart end
                    end
                end
            end
            if bestPlr then
                tweenTo(bestPlr.CFrame * CFrame.new(0, 6, 4))
                continue
            end
        end

        -- Ưu tiên 4: Auto Farm Cấp (có tự nhận NV + gom quái)
        if State.AutoFarmLevel then
            equipWeapon()
            ensureBusoHaki()
            local qName, qIdx, mobName, qCF = getQuestInfo()
            if qName and not hasActiveQuest() then
                tweenTo(qCF)
                if (hrp.Position - qCF.Position).Magnitude < 25 then
                    pcall(function()
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", qName, qIdx)
                    end)
                end
                continue
            end
            local mobs = getNearbyEnemies(4000, mobName)
            if #mobs == 0 then mobs = getNearbyEnemies(4000) end
            if #mobs > 0 then
                local mainMob = mobs[1]
                tweenTo(mainMob.Hrp.CFrame * CFrame.new(0, State.FarmHeight, 0))
                if State.BringMob then
                    for i = 2, math.min(#mobs, 6) do
                        if (mobs[i].Hrp.Position - mainMob.Hrp.Position).Magnitude < 240 then
                            pcall(function()
                                mobs[i].Hrp.CFrame = mainMob.Hrp.CFrame
                                mobs[i].Hrp.CanCollide = false
                            end)
                        end
                    end
                end
            elseif qCF then
                tweenTo(qCF * CFrame.new(0, 20, 0))
            end
            continue
        end

        -- Ưu tiên 5: Farm Quái Gần Nhất
        if State.AutoFarmNearest then
            equipWeapon()
            ensureBusoHaki()
            local mobs = getNearbyEnemies(3500)
            if #mobs > 0 then
                local mainMob = mobs[1]
                tweenTo(mainMob.Hrp.CFrame * CFrame.new(0, State.FarmHeight, 0))
                if State.BringMob then
                    for i = 2, math.min(#mobs, 6) do
                        if (mobs[i].Hrp.Position - mainMob.Hrp.Position).Magnitude < 220 then
                            pcall(function()
                                mobs[i].Hrp.CFrame = mainMob.Hrp.CFrame
                                mobs[i].Hrp.CanCollide = false
                            end)
                        end
                    end
                end
            end
            continue
        end

        -- Ưu tiên 6: Tự Động Nhặt Rương
        if State.AutoCollectChest then
            local bestChest, bestDist = nil, 4000
            for _, obj in ipairs(workspace:GetChildren()) do
                if string.find(obj.Name, "Chest") and obj:IsA("BasePart") then
                    local d = (hrp.Position - obj.Position).Magnitude
                    if d < bestDist then bestDist = d; bestChest = obj end
                end
            end
            if bestChest then
                tweenTo(bestChest.CFrame)
            end
        end
    end
end)

-- 6. Hệ thống ESP (Soi Trái + Soi Người Chơi) cập nhật nhẹ 1.2s/lần
local function createESPTag(adornee, text, color)
    local bb = Instance.new("BillboardGui")
    bb.Adornee = adornee
    bb.Size = UDim2.new(0, 160, 0, 32)
    bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.AlwaysOnTop = true
    bb.Parent = ESPFolder

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 1, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBlack
    l.TextSize = 12
    l.TextColor3 = color
    l.TextStrokeTransparency = 0.25
    l.Text = text
    l.Parent = bb
end

task.spawn(function()
    while State.Alive do
        task.wait(1.2)
        ESPFolder:ClearAllChildren()
        local _, hrp = getChar()
        if not hrp then continue end

        if State.ESPFruit then
            for _, obj in ipairs(workspace:GetChildren()) do
                if string.find(string.lower(obj.Name), "fruit") then
                    local part = obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart")
                    if part then
                        local dist = math.floor((hrp.Position - part.Position).Magnitude)
                        createESPTag(part, "🍎 " .. obj.Name .. " [" .. dist .. "m]", Color3.fromRGB(255, 220, 70))
                    end
                end
            end
        end

        if State.ESPPlayer then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LP and plr.Character and plr.Character:FindFirstChild("Head") then
                    local pHum = plr.Character:FindFirstChildOfClass("Humanoid")
                    local pHrp = plr.Character:FindFirstChild("HumanoidRootPart")
                    if pHum and pHum.Health > 0 and pHrp then
                        local dist = math.floor((hrp.Position - pHrp.Position).Magnitude)
                        local hp = math.floor((pHum.Health / math.max(pHum.MaxHealth, 1)) * 100)
                        createESPTag(plr.Character.Head, "👤 " .. plr.DisplayName .. " | " .. hp .. "% [" .. dist .. "m]", Color3.fromRGB(255, 105, 97))
                    end
                end
            end
        end
    end
end)

-- ============================================================
-- NÚT ĐÓNG HẲN (✕) — DỌN SẠCH SẼ 100%
-- ============================================================
CloseBtn.MouseButton1Click:Connect(function()
    State.Alive = false
    stopTween()
    setWalkOnWater(false)
    for _, c in ipairs(Connections) do
        pcall(function() c:Disconnect() end)
    end
    local char, _, hum = getChar()
    if hum then hum.WalkSpeed = 16; hum.JumpPower = 50 end
    if char then pcall(function() char:SetAttribute("SpeedMultiplier", 1) end) end
    if ESPFolder then ESPFolder:Destroy() end
    ScreenGui:Destroy()
end)

Notify("Chào mừng Ba Panda & Panda Con! Lên đồ quẩy Noel 2026 thôi! 🐼🎄🔥")
