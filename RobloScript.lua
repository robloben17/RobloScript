
--[[
    SUNSET HUB MM2
    robloben17 x ChatGPT
    Versao 1.0 - Interface
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local OWNER_NAME = "robloben17"

local Theme = {
    Background = Color3.fromRGB(18, 13, 25),
    Panel = Color3.fromRGB(29, 20, 39),
    Orange = Color3.fromRGB(240, 120, 40),
    Pink = Color3.fromRGB(179, 75, 156),
    Purple = Color3.fromRGB(85, 33, 140),
    White = Color3.fromRGB(245, 240, 250),
    Gray = Color3.fromRGB(155, 145, 165)
}

local Tabs = {
    "HOME",
    "COMBAT",
    "TEXTURAS DE LUZES",
    "ESP",
    "AURAS",
    "ROLES",
    "PLAYER",
    "VISUAL",
    "KEY SYSTEM",
    "SETTINGS",
    "ADMIN"
}

local old = PlayerGui:FindFirstChild("SUNSET_HUB")
if old then old:Destroy() end

local Screen = Instance.new("ScreenGui")
Screen.Name = "SUNSET_HUB"
Screen.ResetOnSpawn = false
Screen.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(700, 440)
Main.Position = UDim2.new(0.5, -350, 0.5, -220)
Main.BackgroundColor3 = Theme.Background
Main.BorderSizePixel = 0
Main.Parent = Screen

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Theme.Purple
Stroke.Thickness = 2
Stroke.Parent = Main

local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Theme.Orange),
    ColorSequenceKeypoint.new(0.45, Theme.Pink),
    ColorSequenceKeypoint.new(1, Theme.Purple)
})
Gradient.Rotation = 90
Gradient.Parent = Stroke

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 65)
Header.BackgroundColor3 = Theme.Panel
Header.BorderSizePixel = 0
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -70, 0, 35)
Title.Position = UDim2.fromOffset(18, 5)
Title.BackgroundTransparency = 1
Title.Text = "SUNSET"
Title.TextColor3 = Theme.White
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 25
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -70, 0, 20)
Subtitle.Position = UDim2.fromOffset(20, 38)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "robloben17 x ChatGPT | MM2"
Subtitle.TextColor3 = Theme.Gray
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextSize = 11
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(40, 40)
Close.Position = UDim2.new(1, -50, 0, 12)
Close.BackgroundColor3 = Theme.Orange
Close.Text = "X"
Close.TextColor3 = Theme.White
Close.Font = Enum.Font.GothamBold
Close.TextSize = 18
Close.Parent = Header
Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 10)

local Sidebar = Instance.new("ScrollingFrame")
Sidebar.Size = UDim2.new(0, 165, 1, -75)
Sidebar.Position = UDim2.fromOffset(10, 70)
Sidebar.BackgroundColor3 = Theme.Panel
Sidebar.BorderSizePixel = 0
Sidebar.ScrollBarThickness = 3
Sidebar.CanvasSize = UDim2.fromOffset(0, 500)
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 5)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.Parent = Sidebar

local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, -190, 1, -85)
Content.Position = UDim2.fromOffset(180, 75)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 3
Content.CanvasSize = UDim2.fromOffset(0, 600)
Content.Parent = Main

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 10)
ContentLayout.Parent = Content

local currentTab = "HOME"
local minimized = false

local function clearContent()
    for _, child in ipairs(Content:GetChildren()) do
        if child ~= ContentLayout then child:Destroy() end
    end
end

local function label(text, size)
    local item = Instance.new("TextLabel")
    item.Size = UDim2.new(1, -15, 0, size or 35)
    item.BackgroundTransparency = 1
    item.Text = text
    item.TextColor3 = Theme.White
    item.Font = Enum.Font.GothamBold
    item.TextSize = 15
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.TextWrapped = true
    item.Parent = Content
    return item
end

local function button(text, callback)
    local item = Instance.new("TextButton")
    item.Size = UDim2.new(1, -15, 0, 38)
    item.BackgroundColor3 = Theme.Panel
    item.Text = text
    item.TextColor3 = Theme.White
    item.Font = Enum.Font.GothamSemibold
    item.TextSize = 13
    item.Parent = Content
    Instance.new("UICorner", item).CornerRadius = UDim.new(0, 8)

    local outline = Instance.new("UIStroke")
    outline.Color = Theme.Purple
    outline.Thickness = 1
    outline.Parent = item

    item.MouseButton1Click:Connect(callback or function() end)
    return item
end

local function showTab(tab)
    currentTab = tab
    clearContent()

    label("SUNSET / " .. tab, 40)

    if tab == "HOME" then
        label("Bem-vindo ao SUNSET HUB MM2!", 35)
        label("Proprietario: " .. OWNER_NAME, 25)
        label("Versao: 1.0 | Interface", 25)
        label("Status: Interface carregada", 25)
        label("Tema: SUNSET PURPLE", 25)
        label("Guardian: Monitoramento visual", 25)
        button("Abrir COMBAT", function() showTab("COMBAT") end)
        button("Abrir ESP", function() showTab("ESP") end)
        button("Abrir AURAS", function() showTab("AURAS") end)

    elseif tab == "ADMIN" then
        if Player.Name ~= OWNER_NAME then
            label("ACESSO RESTRITO", 35)
            label("🔒 SUNSET ADMIN BLOQUEADO", 40)
            label("Esta conta nao possui permissao administrativa.", 55)
            label("Recursos premium nao concedem permissao de administrador.", 50)
        else
            label("PAINEL DO PROPRIETARIO", 30)
            label("Bem-vindo, " .. OWNER_NAME, 25)
            label("Painel visual. Funcoes administrativas precisam de validacao segura no servidor.", 65)
            button("Status do painel", function()
                label("Painel aberto localmente.", 25)
            end)
        end

    elseif tab == "GUARDIAN" then
        label("GUARDIAN - PROTECAO", 30)
        label("Monitoramento visual da interface.", 35)
        label("Limite planejado: 20 tarefas.", 25)
        label("Aviso planejado: 30 segundos.", 25)

    elseif tab == "KEY SYSTEM" then
        label("SUNSET KEY SYSTEM", 30)
        label("Sistema de acesso em desenvolvimento.", 35)
        label("Verificacao real precisa de servidor seguro.", 45)

    elseif tab == "PAÍSES" then
        label("IDIOMA DO HUB", 30)
        label("Selecao de idioma em desenvolvimento.", 35)

    else
        label("Painel " .. tab, 30)
        label("Interface visual preparada.", 30)
        label("Os recursos desta aba ainda precisam ser implementados e testados.", 55)
    end

    Content.CanvasPosition = Vector2.new(0, 0)
end

for _, tab in ipairs(Tabs) do
    local item = Instance.new("TextButton")
    item.Size = UDim2.new(1, -10, 0, 35)
    item.BackgroundColor3 = Theme.Background
    item.Text = tab
    item.TextColor3 = Theme.White
    item.Font = Enum.Font.GothamSemibold
    item.TextSize = 11
    item.Parent = Sidebar

    Instance.new("UICorner", item).CornerRadius = UDim.new(0, 7)

    item.MouseButton1Click:Connect(function()
        showTab(tab)
    end)
end

local Floating = Instance.new("TextButton")
Floating.Size = UDim2.fromOffset(55, 55)
Floating.Position = UDim2.new(0, 20, 0.5, 0)
Floating.BackgroundColor3 = Theme.Purple
Floating.Text = "S"
Floating.TextColor3 = Theme.White
Floating.Font = Enum.Font.GothamBlack
Floating.TextSize = 25
Floating.Visible = false
Floating.Parent = Screen
Instance.new("UICorner", Floating).CornerRadius = UDim.new(1, 0)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
    Floating.Visible = true
    minimized = true
end)

Floating.MouseButton1Click:Connect(function()
    Main.Visible = true
    Floating.Visible = false
    minimized = false
    showTab(currentTab)
end)

-- Arrastar o painel
local dragging = false
local dragStart, startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

showTab("HOME")

print("SUNSET HUB MM2 - Interface carregada")

