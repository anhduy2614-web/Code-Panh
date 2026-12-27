local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")

-- ⚡ KHÓA CỨNG TỐC ĐỘ 150 (GAME KHÔNG ĐÈ LẠI ĐƯỢC)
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

-- 💥 TẠO BANNER "CORRECT" NỔ GIỮA MÀN HÌNH SIÊU BÁ CHÁY
local sg = Instance.new("ScreenGui")
sg.Name = "PandaCorrectFX"
sg.Parent = guiParent
sg.ResetOnSpawn = false

local box = Instance.new("Frame")
box.Parent = sg
box.AnchorPoint = Vector2.new(0.5, 0.5)
box.Position = UDim2.new(0.5, 0, 0.25, 0)
box.Size = UDim2.new(0, 0, 0, 0)
box.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
box.BorderSizePixel = 0

local corner = Instance.new("UICorner", box)
corner.CornerRadius = UDim.new(0, 18)

local stroke = Instance.new("UIStroke", box)
stroke.Color = Color3.fromRGB(60, 255, 130)
stroke.Thickness = 3

local title = Instance.new("TextLabel", box)
title.Size = UDim2.new(1, 0, 0.6, 0)
title.Position = UDim2.new(0, 0, 0.08, 0)
title.BackgroundTransparency = 1
title.Text = "⚡ CORRECT ✅"
title.TextColor3 = Color3.fromRGB(70, 255, 140)
title.TextScaled = true
title.Font = Enum.Font.FredokaOne

local sub = Instance.new("TextLabel", box)
sub.Size = UDim
