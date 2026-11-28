
-- SUNSET HUB V1
-- Interface visual para Roblox Studio
-- Administrador: Robloben17

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local ADMIN = "Robloben17"
local IsAdmin = Player.Name:lower() == ADMIN:lower()

local Old = PlayerGui:FindFirstChild("SUNSET_HUB")
if Old then Old:Destroy() end

local Screen = Instance.new("ScreenGui")
Screen.Name = "SUNSET_HUB"
Screen.ResetOnSpawn = false
Screen.Parent = PlayerGui

local function New(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Round(obj, radius)
    New("UICorner", {
        CornerRadius = UDim.new(0, radius)
    }, obj)
end

local Main = New("Frame", {
    Size = UDim2.fromOffset(350,430),
    Position = UDim2.new(0.5,-175,0.5,-215),
    BackgroundColor3 = Color3.fromRGB(16,15,22),
    BorderSizePixel = 0
}, Screen)
Round(Main,14)

local Border = New("UIStroke", {
    Thickness = 1.5,
    Color = Color3.fromRGB(255,120,70)
}, Main)

New("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(255,125,55)),
        ColorSequenceKeypoint.new(0.5,Color3.fromRGB(210,65,100)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(100,55,160))
    }),
    Rotation = 90
}, Border)

local Header = New("Frame", {
    Size = UDim2.new(1,0,0,65),
    BackgroundColor3 = Color3.fromRGB(25,21,32),
    BorderSizePixel = 0
}, Main)
Round(Header,14)

New("TextLabel", {
    Size = UDim2.new(1,-55,0,35),
    Position = UDim2.fromOffset(14,5),
    BackgroundTransparency = 1,
    Text = "SUNSET",
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBlack,
    TextSize = 27,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

New("TextLabel", {
    Size = UDim2.new(1,-55,0,18),
    Position = UDim2.fromOffset(16,39),
    BackgroundTransparency = 1,
    Text = "PREMIUM HUB • V1",
    TextColor3 = Color3.fromRGB(190,145,180),
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Close = New("TextButton", {
    Size = UDim2.fromOffset(27,27),
    Position = UDim2.new(1,-38,0,12),
    BackgroundColor3 = Color3.fromRGB(75,35,48),
    Text = "×",
    TextColor3 = Color3.fromRGB(255,130,100),
    Font = Enum.Font.GothamBold,
    TextSize = 22
}, Header)
Round(Close,8)

local Sidebar = New("Frame", {
    Size = UDim2.new(0,105,1,-80),
    Position = UDim2.fromOffset(10,72),
    BackgroundColor3 = Color3.fromRGB(24,21,32),
    BorderSizePixel = 0
}, Main)
Round(Sidebar,10)

New("UIListLayout", {
    Padding = UDim.new(0,5),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Sidebar)

New("UIPadding", {
    PaddingTop = UDim.new(0,7),
    PaddingLeft = UDim.new(0,5),
    PaddingRight = UDim.new(0,5)
}, Sidebar)

local Content = New("ScrollingFrame", {
    Size = UDim2.new(1,-135,1,-85),
    Position = UDim2.fromOffset(125,75),
    BackgroundColor3 = Color3.fromRGB(24,21,32),
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.new(0,0,0,0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, Main)
Round(Content,10)

local Layout = New("UIListLayout", {
    Padding = UDim.new(0,8),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Content)

New("UIPadding", {
    PaddingTop = UDim.new(0,10),
    PaddingLeft = UDim.new(0,10),
    PaddingRight = UDim.new(0,10),
    PaddingBottom = UDim.new(0,10)
}, Content)

local function Clear()
    for _,v in ipairs(Content:GetChildren()) do
        if v:IsA("GuiObject") and v ~= Layout then
            v:Destroy()
        end
    end
end

local function Label(text,height)
    return New("TextLabel", {
        Size = UDim2.new(1,0,0,height or 30),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = Color3.fromRGB(255,155,95),
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true
    }, Content)
end

local function Button(text,callback)
    local b = New("TextButton", {
        Size = UDim2.new(1,0,0,36),
        BackgroundColor3 = Color3.fromRGB(43,34,51),
        Text = text,
        TextColor3 = Color3.fromRGB(245,235,245),
        Font = Enum.Font.GothamBold,
        TextSize = 12
    }, Content)
    Round(b,8)
    b.MouseButton1Click:Connect(callback or function() end)
    return b
end

local OriginalClock = Lighting.ClockTime
local OriginalBrightness = Lighting.Brightness
local OriginalAmbient = Lighting.Ambient

local ShowPage

local function Dimension(name,clock,brightness,ambient)
    Lighting.ClockTime = clock
    Lighting.Brightness = brightness
    Lighting.Ambient = ambient
    Clear()
    Label("MULTIVERSE")
    Label("Dimensão visual: "..name)
    Button("Voltar ao mundo original",function()
        Lighting.ClockTime = OriginalClock
        Lighting.Brightness = OriginalBrightness
        Lighting.Ambient = OriginalAmbient
        ShowPage("Admin")
    end)
end

ShowPage = function(name)
    Clear()
    Label(name,32)

    if name == "Admin" then
        Label("ADMINISTRADOR")
        Label(IsAdmin and "Robloben17 • ADMIN" or "Acesso administrativo bloqueado")

        if IsAdmin then
            Button("MULTIVERSE",function()
                ShowPage("Multiverse")
            end)
            Label("Painel administrativo SUNSET")
        else
            Label("Funções administrativas restritas.")
        end

    elseif name == "Multiverse" then
        Label("DIMENSÕES PARALELAS")
        Button("Galaxy World",function()
            Dimension("Galaxy",0,1.5,Color3.fromRGB(80,70,140))
        end)
        Button("Inferno World",function()
            Dimension("Inferno",18,1,Color3.fromRGB(150,65,45))
        end)
        Button("Purple World",function()
            Dimension("Purple",22,1.2,Color3.fromRGB(100,50,160))
        end)
        Button("Void World",function()
            Dimension("Void",0,0.5,Color3.fromRGB(15,15,25))
        end)
        Button("Voltar ao mundo original",function()
            Lighting.ClockTime = OriginalClock
            Lighting.Brightness = OriginalBrightness
            Lighting.Ambient = OriginalAmbient
            ShowPage("Admin")
        end)

    elseif name == "Guardian" then
        Label("GUARDIAN SYSTEM")
        Label("Monitoramento visual de tarefas")
        Label("Limite de alerta: 20 tarefas")
        Label("Tempo de aviso: 30 segundos")

    elseif name == "ESP" then
        Label("VISUALIZAÇÃO")
        Button("Abrir Auras",function()
            ShowPage("Auras")
        end)
        Label("Área para recursos visuais autorizados.")

    elseif name == "Auras" then
        Label("AURAS VISUAIS")
        Button("Aura laranja")
        Button("Aura vermelha")
        Button("Aura roxa")

    elseif name == "Texturas" then
        Label("TEXTURAS")
        Button("Remover texturas")
        Button("Restaurar texturas")

    elseif name == "Luzes" then
        Label("TEXTURAS DE LUZES")
        Button("Meio-dia",function()
            Lighting.ClockTime = 12
        end)
        Button("Pôr do sol",function()
            Lighting.ClockTime = 18
        end)
        Button("Meia-noite",function()
            Lighting.ClockTime = 0
        end)
        Button("Restaurar iluminação",function()
            Lighting.ClockTime = OriginalClock
            Lighting.Brightness = OriginalBrightness
            Lighting.Ambient = OriginalAmbient
        end)

    elseif name == "Combat" then
        Label("COMBAT")
        Label("Ferramentas para jogo próprio.")

    elseif name == "Arsenal" then
        Label("ARSENAL")
        Label("Equipamentos autorizados.")
    end
end

local Tabs = {
    "Admin","Guardian","ESP","Auras",
    "Texturas","Luzes","Combat","Arsenal"
}

for i,name in ipairs(Tabs) do
    local b = New("TextButton", {
        Size = UDim2.new(1,0,0,34),
        BackgroundColor3 = Color3.fromRGB(38,31,48),
        Text = name,
        TextColor3 = Color3.fromRGB(235,220,240),
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        LayoutOrder = i
    }, Sidebar)
    Round(b,7)
    b.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
end

local Open = New("TextButton", {
    Size = UDim2.fromOffset(48,48),
    Position = UDim2.new(0,15,0.5,-24),
    BackgroundColor3 = Color3.fromRGB(75,35,90),
    Text = "☀",
    TextColor3 = Color3.fromRGB(255,155,75),
    TextSize = 27,
    Font = Enum.Font.GothamBlack,
    Visible = false
}, Screen)
Round(Open,24)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
    Open.Visible = true
end)

Open.MouseButton1Click:Connect(function()
    Main.Visible = true
    Open.Visible = false
end)

-- Arrastar painel com mouse ou toque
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

Header.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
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

ShowPage("Admin")

