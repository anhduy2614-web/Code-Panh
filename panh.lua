local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")

-- ⚡ KHÓA CỨNG TỐC ĐỘ 150
hum.WalkSpeed = 150
RunService.Heartbeat:Connect(function()
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.WalkSpeed = 150
    end
end)

-- 🎨 XÓA BANNER CŨ NẾU CÓ
local guiParent = (typeof(gethui) == "function" and gethui()) or game:GetService("CoreGui")
if guiParent:FindFirstChild("PandaCorrectFX") then
    guiParent.PandaCorrectFX:Destroy()
end

-- 💥 TẠO BANNER (GÁN HẾT THUỘC TÍNH RỒI MỚI .Parent)
local sg = Instance.new("ScreenGui")
sg.Name = "PandaCorrectFX"
sg.ResetOnSpawn = false
sg.Parent = guiParent

local box = Instance.new("Frame")
box.AnchorPoint = Vector2.new(0.5, 0.5)
box.Position = UDim2.new(0.5, 0, 0.25, 0)
box.Size = UDim2.new(0, 0, 0, 0)
box.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
box.BorderSizePixel = 0
box.Parent = sg

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 18)
corner.Parent = box

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(60, 255, 130)
stroke.Thickness = 3
stroke.Parent = box

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.6, 0)
title.Position = UDim2.new(0, 0, 0.08, 0)
title.BackgroundTransparency = 1
title.Text = "CORRECT"
title.TextColor3 = Color3.fromRGB(70, 255, 140)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = box

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, -16, 0.3, 0)
sub.Position = UDim2.new(0, 8, 0.64, 0)
sub.BackgroundTransparency = 1
sub.Text = "SPEED 150 ON! CHAY BAY MAU DAO"
sub.TextColor3 = Color3.fromRGB(255, 245, 230)
sub.TextScaled = true
sub.Font = Enum.Font.GothamBold
sub.Parent = box

-- 🎵 ÂM THANH
local sfx = Instance.new("Sound")
sfx.SoundId = "rbxassetid://4590657391"
sfx.Volume = 1.5
sfx.Parent = sg
sfx:Play()

-- 🚀 HIỆU ỨNG PHÓNG TO -> THU NHỎ
TweenService:Create(box, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 320, 0, 105)
}):Play()

task.delay(3, function()
    local out = TweenService:Create(box, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0)
    })
    out:Play()
    out.Completed:Wait()
    sg:Destroy()
end)
