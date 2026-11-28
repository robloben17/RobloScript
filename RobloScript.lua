
--====================================================
-- SUNSET HUB MM2 LITE 1.5
-- robloben17 x ChatGPT
-- Interface otimizada
--====================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local OWNER_NAME = "robloben17"

local Theme = {
    Background = Color3.fromRGB(18, 13, 25),
    Panel = Color3.fromRGB(29, 20, 39),
    Button = Color3.fromRGB(42, 30, 51),
    Orange = Color3.fromRGB(255, 145, 65),
    Pink = Color3.fromRGB(220, 100, 150),
    Purple = Color3.fromRGB(145, 75, 220),
    White = Color3.fromRGB(255, 255, 255),
    Gray = Color3.fromRGB(155, 145, 165),
    Green = Color3.fromRGB(80, 210, 130),
    Red = Color3.fromRGB(230, 75, 75)
}

local Tabs = {
    "PAÍSES",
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
    "GUARDIAN",
    "ADMIN"
}

local old = PlayerGui:FindFirstChild("SUNSET_HUB")
if old then
    old:Destroy()
end

-- GUI
local Screen = Instance.new("ScreenGui")
Screen.Name = "SUNSET_HUB"
Screen.ResetOnSpawn = false
Screen.DisplayOrder = 100
Screen.Parent = PlayerGui

-- PAINEL PRINCIPAL
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(520, 350)
Main.Position = UDim2.new(0.5, -260, 0.5, -175)
Main.BackgroundColor3 = Theme.Background
Main.BorderSizePixel = 0
Main.Parent = Screen

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 13)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Theme.Purple
Stroke.Thickness = 2
Stroke.Parent = Main

local BorderGradient = Instance.new("UIGradient")
BorderGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Theme.Orange),
    ColorSequenceKeypoint.new(0.5, Theme.Pink),
    ColorSequenceKeypoint.new(1, Theme.Purple)
})
BorderGradient.Rotation = 90
BorderGradient.Parent = Stroke

-- ESCALA PARA CELULAR
local Scale = Instance.new("UIScale")
Scale.Parent = Main

local function UpdateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local size = camera.ViewportSize
    Scale.Scale = math.min(1, size.X / 550, size.Y / 390)
end

UpdateScale()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal(
        "ViewportSize"
    ):Connect(UpdateScale)
end

-- CABEÇALHO
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Theme.Panel
Header.BorderSizePixel = 0
Header.Parent = Main

Instance.new("UICorner", Header).CornerRadius =
    UDim.new(0, 13)

-- TITULO SUNSET
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 230, 0, 33)
Title.Position = UDim2.fromOffset(15, 2)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 29
Title.Text = "SUNSET"
Title.TextColor3 = Theme.White
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local TitleGradient = Instance.new("UIGradient")
TitleGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255,145,65)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(220,100,150)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(145,75,220))
})
TitleGradient.Parent = Title

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(0, 260, 0, 15)
Subtitle.Position = UDim2.fromOffset(17, 35)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "robloben17 x ChatGPT | MM2"
Subtitle.TextColor3 = Theme.Gray
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextSize = 9
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

-- BOTAO X
local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(25, 25)
Close.Position = UDim2.new(1, -33, 0, 10)
Close.BackgroundColor3 = Theme.Orange
Close.Text = "X"
Close.TextColor3 = Theme.White
Close.Font = Enum.Font.GothamBold
Close.TextSize = 12
Close.Parent = Header

Instance.new("UICorner", Close).CornerRadius =
    UDim.new(0, 7)

-- ICONE FLUTUANTE
local Floating = Instance.new("TextButton")
Floating.Name = "SunsetIcon"
Floating.Size = UDim2.fromOffset(46, 46)
Floating.Position = UDim2.new(0, 15, 0.5, -23)
Floating.BackgroundColor3 = Theme.Purple
Floating.Text = "S"
Floating.TextColor3 = Theme.White
Floating.Font = Enum.Font.GothamBlack
Floating.TextSize = 24
Floating.Visible = false
Floating.Parent = Screen

Instance.new("UICorner", Floating).CornerRadius =
    UDim.new(1, 0)

local FloatStroke = Instance.new("UIStroke")
FloatStroke.Color = Theme.Orange
FloatStroke.Thickness = 2
FloatStroke.Parent = Floating

-- MINIMIZAR
local currentTab = "HOME"

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
    Floating.Visible = true
end)

Floating.MouseButton1Click:Connect(function()
    Main.Visible = true
    Floating.Visible = false
end)

-- MENU LATERAL
local Sidebar = Instance.new("ScrollingFrame")
Sidebar.Size = UDim2.new(0, 140, 1, -65)
Sidebar.Position = UDim2.fromOffset(7, 60)
Sidebar.BackgroundColor3 = Theme.Panel
Sidebar.BorderSizePixel = 0
Sidebar.ScrollBarThickness = 2
Sidebar.ScrollBarImageColor3 = Theme.Purple
Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
Sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
Sidebar.Parent = Main

Instance.new("UICorner", Sidebar).CornerRadius =
    UDim.new(0, 8)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 4)
SideLayout.HorizontalAlignment =
    Enum.HorizontalAlignment.Center
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0, 6)
SidePadding.Parent = Sidebar

-- CONTEUDO
local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, -158, 1, -65)
Content.Position = UDim2.fromOffset(153, 60)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 2
Content.ScrollBarImageColor3 = Theme.Purple
Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.Parent = Main

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 7)
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.Parent = Content

local ContentPadding = Instance.new("UIPadding")
ContentPadding.PaddingTop = UDim.new(0, 5)
ContentPadding.PaddingLeft = UDim.new(0, 5)
ContentPadding.PaddingRight = UDim.new(0, 5)
ContentPadding.Parent = Content

-- ESTADOS
local ActiveTasks = 0
local MenuButtons = {}

local function ClearContent()
    for _, child in ipairs(Content:GetChildren()) do
        if child ~= ContentLayout
        and child ~= ContentPadding then
            child:Destroy()
        end
    end
end

local function AddLabel(text, height, color, size)
    local item = Instance.new("TextLabel")
    item.Size = UDim2.new(1, -10, 0, height or 30)
    item.BackgroundTransparency = 1
    item.Text = text
    item.TextColor3 = color or Theme.White
    item.Font = Enum.Font.GothamSemibold
    item.TextSize = size or 12
    item.TextWrapped = true
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.Parent = Content
    return item
end

local function AddCard(name, description)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -8, 0, 58)
    card.BackgroundColor3 = Theme.Button
    card.BorderSizePixel = 0
    card.Parent = Content

    Instance.new("UICorner", card).CornerRadius =
        UDim.new(0, 7)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -15, 0, 22)
    title.Position = UDim2.fromOffset(9, 4)
    title.BackgroundTransparency = 1
    title.Text = name
    title.TextColor3 = Theme.Pink
    title.Font = Enum.Font.GothamBold
    title.TextSize = 12
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = card

    local desc = Instance.new("TextLabel")
    desc.Size = UDim2.new(1, -15, 0, 22)
    desc.Position = UDim2.fromOffset(9, 27)
    desc.BackgroundTransparency = 1
    desc.Text = description
    desc.TextColor3 = Theme.Gray
    desc.Font = Enum.Font.Gotham
    desc.TextSize = 10
    desc.TextWrapped = true
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.Parent = card
end

local function AddButton(text, callback)
    local item = Instance.new("TextButton")
    item.Size = UDim2.new(1, -8, 0, 32)
    item.BackgroundColor3 = Theme.Button
    item.BorderSizePixel = 0
    item.Text = text
    item.TextColor3 = Theme.White
    item.Font = Enum.Font.GothamBold
    item.TextSize = 11
    item.Parent = Content

    Instance.new("UICorner", item).CornerRadius =
        UDim.new(0, 7)

    item.MouseButton1Click:Connect(callback)
end

-- TROCAR DE ABA
local function ShowTab(tab)
    currentTab = tab
    ClearContent()

    AddLabel("SUNSET / " .. tab, 30, Theme.Orange, 16)

    if tab == "HOME" then
        AddCard("BEM-VINDO", "SUNSET HUB MM2")
        AddCard("VERSAO", "1.5 LITE")
        AddCard("PROPRIETARIO", OWNER_NAME)
        AddCard("STATUS", "Interface carregada")
        AddCard("TAREFAS ATIVAS", tostring(ActiveTasks))
        AddButton("ABRIR GUARDIAN", function()
            ShowTab("GUARDIAN")
        end)

    elseif tab == "GUARDIAN" then
        AddLabel("🛡 GUARDIAN", 35, Theme.Pink, 16)
        AddCard("PROTECAO", "Monitoramento local da interface")
        AddCard("TAREFAS ATIVAS", tostring(ActiveTasks))
        AddCard("LIMITE PLANEJADO", "20 tarefas")
        AddCard("TEMPO DE ALERTA", "30 segundos")
        AddLabel("A protecao automatica ainda precisa ser implementada.", 45, Theme.Gray, 10)

    elseif tab == "ADMIN" then
        if Player.Name ~= OWNER_NAME then
            AddLabel("🔒 ACESSO RESTRITO", 40, Theme.Red, 17)
            AddCard("SUNSET ADMIN", "Painel bloqueado")
            AddLabel("Somente o proprietario autorizado pode acessar.", 45, Theme.Gray, 11)
        else
            AddLabel("PAINEL DO PROPRIETARIO", 35, Theme.Orange, 15)
            AddCard("ADMINISTRADOR", OWNER_NAME)
            AddCard("STATUS", "Painel visual aberto")
            AddCard("SEGURANCA", "Validacao real no servidor pendente")
        end

    elseif tab == "PAÍSES" then
        AddCard("IDIOMA", "Selecao de idioma")
        AddLabel("Traducao completa ainda em desenvolvimento.", 40, Theme.Gray, 11)

    elseif tab == "KEY SYSTEM" then
        AddCard("SUNSET KEY SYSTEM", "Sistema em desenvolvimento")
        AddLabel("Validacao real exige servidor seguro.", 40, Theme.Gray, 11)

    elseif tab == "SETTINGS" then
        AddCard("CONFIGURACOES", "Preferencias da interface")
        AddCard("TEMA", "SUNSET PURPLE")
        AddLabel("Configuracoes adicionais ainda em desenvolvimento.", 40, Theme.Gray, 11)

    elseif tab == "COMBAT" then
        AddCard("COMBAT", "Painel de recursos visuais")
        AddLabel("Sem automacao de ataque ou vantagem competitiva.", 45, Theme.Gray, 11)

    elseif tab == "ESP" then
        AddCard("ESP", "Painel visual")
        AddLabel("Somente informacoes legitimamente disponiveis no jogo.", 45, Theme.Gray, 11)

    elseif tab == "AURAS" then
        AddCard("AURAS", "Efeitos cosmeticos locais")
        AddLabel("Presets visuais planejados.", 40, Theme.Gray, 11)

    elseif tab == "TEXTURAS DE LUZES" then
        AddCard("ILUMINACAO", "Presets visuais")
        AddLabel("Amanhecer, dia, por do sol e noite.", 40, Theme.Gray, 11)

    elseif tab == "ROLES" then
        AddCard("ROLES", "Informacoes de rodada")
        AddLabel("Exibicao limitada a dados legitimamente disponiveis.", 45, Theme.Gray, 11)

    elseif tab == "PLAYER" then
        AddCard("PLAYER", "Configuracoes do personagem")
        AddLabel("Recursos especiais apenas em ambientes autorizados.", 45, Theme.Gray, 11)

    elseif tab == "VISUAL" then
        AddCard("VISUAL", "Personalizacao")
        AddCard("TEMA ATUAL", "SUNSET PURPLE")
    end

    Content.CanvasPosition = Vector2.new(0, 0)

    for name, item in pairs(MenuButtons) do
        item.BackgroundColor3 =
            name == tab and Theme.Purple or Theme.Button
    end
end

-- CRIAR MENU
for index, tab in ipairs(Tabs) do
    local item = Instance.new("TextButton")
    item.Size = UDim2.new(1, -10, 0, 30)
    item.BackgroundColor3 = Theme.Button
    item.BorderSizePixel = 0
    item.Text = "  " .. tab
    item.TextColor3 = Theme.White
    item.Font = Enum.Font.GothamSemibold
    item.TextSize = 10
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.LayoutOrder = index
    item.Parent = Sidebar

    Instance.new("UICorner", item).CornerRadius =
        UDim.new(0, 6)

    MenuButtons[tab] = item

    item.MouseButton1Click:Connect(function()
        ShowTab(tab)
    end)
end

-- ARRASTAR PAINEL
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- INICIAR
ShowTab("HOME")

print("SUNSET HUB LITE 1.5 carregado")
