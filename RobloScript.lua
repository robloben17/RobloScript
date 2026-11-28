-- ROBLOSCRIPT MM2 HUB
-- Criador: robloben17
-- Versão: 1.0

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "RobloScript"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 180)
frame.Position = UDim2.new(0.5, -150, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "ROBLOSCRIPT"
title.TextColor3 = Color3.fromRGB(170, 90, 255)
title.TextScaled = true
title.Parent = frame

local welcome = Instance.new("TextLabel")
welcome.Position = UDim2.fromOffset(0, 65)
welcome.Size = UDim2.new(1, 0, 0, 40)
welcome.BackgroundTransparency = 1
welcome.Text = "Bem-vindo, " .. player.Name
welcome.TextColor3 = Color3.new(1, 1, 1)
welcome.TextScaled = true
welcome.Parent = frame

gui.Parent = game:GetService("CoreGui")
