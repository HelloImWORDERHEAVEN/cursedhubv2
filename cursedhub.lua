-- CURSED HUB COMPACT - БЕЗ ЧЕРНОГО ФОНА
-- Только меню, без космоса на весь экран

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local ButtonsFrame = Instance.new("ScrollingFrame")
local CloseButton = Instance.new("TextButton")
local MinimizeButton = Instance.new("TextButton")
local OpenButton = Instance.new("TextButton")

-- Защита от дублирования
if game.CoreGui:FindFirstChild("CursedHubCompact") then
    game.CoreGui:FindFirstChild("CursedHubCompact"):Destroy()
end

ScreenGui.Name = "CursedHubCompact"
ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ГЛАВНОЕ ОКНО С КОСМОСОМ ВНУТРИ
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 8)
MainFrame.BackgroundTransparency = 0.05
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -200)
MainFrame.Size = UDim2.new(0, 360, 0, 400)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true  -- Важно! Звезды не выходят за границы

-- ЗВЕЗДЫ ТОЛЬКО ВНУТРИ МЕНЮ
local function CreateStar()
    local star = Instance.new("Frame")
    star.Size = UDim2.new(0, math.random(1, 3), 0, math.random(1, 3))
    star.Position = UDim2.new(math.random(0, 100) / 100, 0, math.random(0, 100) / 100, 0)
    star.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    star.BorderSizePixel = 0
    star.BackgroundTransparency = math.random(30, 80) / 100
    star.Parent = MainFrame
    star.ZIndex = 0
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = star
    
    -- Мерцание
    spawn(function()
        while star.Parent do
            star.BackgroundTransparency = math.random(30, 90) / 100
            wait(math.random(5, 20) / 10)
        end
    end)
end

-- Создаем звезды внутри меню
for i = 1, 30 do
    CreateStar()
end

-- ЛЕТАЮЩИЕ ЧАСТИЦЫ ВНУТРИ МЕНЮ
local function CreateParticle()
    local particle = Instance.new("Frame")
    particle.Size = UDim2.new(0, math.random(2, 4), 0, math.random(2, 4))
    particle.Position = UDim2.new(math.random(0, 100) / 100, 0, -0.1, 0)
    particle.BackgroundColor3 = Color3.fromRGB(100, 50, 150)
    particle.BorderSizePixel = 0
    particle.BackgroundTransparency = 0.7
    particle.Parent = MainFrame
    particle.ZIndex = 0
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = particle
    
    -- Падение частиц
    spawn(function()
        local speed = math.random(10, 20)
        while particle.Parent do
            particle:TweenPosition(
                UDim2.new(particle.Position.X.Scale, 0, 1.1, 0),
                "Linear",
                "Linear",
                speed,
                false
            )
            wait(speed)
            particle.Position = UDim2.new(math.random(0, 100) / 100, 0, -0.1, 0)
        end
    end)
end

-- Создаем частицы
for i = 1, 10 do
    spawn(function()
        wait(math.random() * 3)
        CreateParticle()
    end)
end

-- Рамка с красным свечением
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(25, 0, 0)
UIStroke.Thickness = 2
UIStroke.Parent = MainFrame

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

-- Тень окна
local Shadow = Instance.new("ImageLabel")
Shadow.Size = UDim2.new(1.1, 0, 1.1, 0)
Shadow.Position = UDim2.new(-0.05, 0, -0.05, 0)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://1316045217"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.4
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(10, 10, 118, 118)
Shadow.Parent = MainFrame
Shadow.ZIndex = -1

-- ЗАГОЛОВОК
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
Title.BackgroundTransparency = 0.3
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Font = Enum.Font.Gotham
Title.Text = "CURSED HUB"
Title.TextColor3 = Color3.fromRGB(200, 200, 200)
Title.TextSize = 22
Title.TextStrokeTransparency = 0.8
Title.TextStrokeColor3 = Color3.fromRGB(40, 0, 0)
Title.ZIndex = 2

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 15)
TitleCorner.Parent = Title

-- Линия под заголовком
local Line = Instance.new("Frame")
Line.Parent = MainFrame
Line.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
Line.Position = UDim2.new(0.1, 0, 0, 50)
Line.Size = UDim2.new(0.8, 0, 0, 1)
Line.BorderSizePixel = 0
Line.ZIndex = 2

-- КНОПКА ЗАКРЫТИЯ
CloseButton.Name = "CloseButton"
CloseButton.Parent = MainFrame
CloseButton.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
CloseButton.Position = UDim2.new(0.89, 0, 0.015, 0)
CloseButton.Size = UDim2.new(0, 35, 0, 35)
CloseButton.Font = Enum.Font.Gotham
CloseButton.Text = "✕"
CloseButton.TextColor3 = Color3.fromRGB(150, 150, 150)
CloseButton.TextSize = 16
CloseButton.ZIndex = 3

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseButton

-- КНОПКА МИНИМИЗАЦИИ
MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Parent = MainFrame
MinimizeButton.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MinimizeButton.Position = UDim2.new(0.77, 0, 0.015, 0)
MinimizeButton.Size = UDim2.new(0, 35, 0, 35)
MinimizeButton.Font = Enum.Font.Gotham
MinimizeButton.Text = "—"
MinimizeButton.TextColor3 = Color3.fromRGB(150, 150, 150)
MinimizeButton.TextSize = 16
MinimizeButton.ZIndex = 3

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 8)
MinCorner.Parent = MinimizeButton

-- КОНТЕЙНЕР КНОПОК
ButtonsFrame.Name = "ButtonsFrame"
ButtonsFrame.Parent = MainFrame
ButtonsFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
ButtonsFrame.BackgroundTransparency = 0.5
ButtonsFrame.BorderSizePixel = 0
ButtonsFrame.Position = UDim2.new(0.05, 0, 0.15, 0)
ButtonsFrame.Size = UDim2.new(0.9, 0, 0.8, 0)
ButtonsFrame.CanvasSize = UDim2.new(0, 0, 1.5, 0)
ButtonsFrame.ScrollBarThickness = 4
ButtonsFrame.ScrollBarImageColor3 = Color3.fromRGB(40, 0, 0)
ButtonsFrame.ZIndex = 1

local BtnFrameCorner = Instance.new("UICorner")
BtnFrameCorner.CornerRadius = UDim.new(0, 12)
BtnFrameCorner.Parent = ButtonsFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = ButtonsFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local UIPadding = Instance.new("UIPadding")
UIPadding.PaddingTop = UDim.new(0, 8)
UIPadding.Parent = ButtonsFrame

-- КНОПКА ОТКРЫТИЯ
OpenButton.Name = "OpenButton"
OpenButton.Parent = ScreenGui
OpenButton.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
OpenButton.Position = UDim2.new(0.02, 0, 0.45, 0)
OpenButton.Size = UDim2.new(0, 120, 0, 40)
OpenButton.Font = Enum.Font.Gotham
OpenButton.Text = "CURSED"
OpenButton.TextColor3 = Color3.fromRGB(200, 200, 200)
OpenButton.TextSize = 14
OpenButton.Visible = false

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius = UDim.new(0, 12)
OpenCorner.Parent = OpenButton

local OpenStroke = Instance.new("UIStroke")
OpenStroke.Color = Color3.fromRGB(40, 0, 0)
OpenStroke.Thickness = 2
OpenStroke.Parent = OpenButton

-- ФУНКЦИЯ СОЗДАНИЯ КНОПКИ
local buttonCount = 0
local function CreateButton(name, scriptUrl, icon)
    buttonCount = buttonCount + 1
    
    local Button = Instance.new("TextButton")
    Button.Name = name
    Button.Parent = ButtonsFrame
    Button.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
    Button.BackgroundTransparency = 0.3
    Button.BorderSizePixel = 0
    Button.Size = UDim2.new(0.95, 0, 0, 45)
    Button.Font = Enum.Font.Gotham
    Button.Text = icon .. "  " .. name
    Button.TextColor3 = Color3.fromRGB(180, 180, 180)
    Button.TextSize = 14
    Button.ZIndex = 2
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 10)
    BtnCorner.Parent = Button
    
    local BtnStroke = Instance.new("UIStroke")
    BtnStroke.Color = Color3.fromRGB(20, 20, 25)
    BtnStroke.Thickness = 1
    BtnStroke.Parent = Button
    
    -- Анимация появления
    Button.BackgroundTransparency = 1
    Button.TextTransparency = 1
    
    wait(buttonCount * 0.05)
    
    for i = 1, 0.3, -0.1 do
        Button.BackgroundTransparency = i
        Button.TextTransparency = i - 0.3
        wait(0.02)
    end
    
    -- Клик
    Button.MouseButton1Click:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(30, 0, 0)
        wait(0.1)
        Button.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
        
        pcall(function()
            loadstring(game:HttpGet(scriptUrl))()
        end)
    end)
    
    -- Наведение
    Button.MouseEnter:Connect(function()
        Button.BackgroundTransparency = 0.1
        BtnStroke.Color = Color3.fromRGB(40, 0, 0)
        Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)
    
    Button.MouseLeave:Connect(function()
        Button.BackgroundTransparency = 0.3
        BtnStroke.Color = Color3.fromRGB(20, 20, 25)
        Button.TextColor3 = Color3.fromRGB(180, 180, 180)
    end)
end

-- СОЗДАНИЕ КНОПОК
CreateButton("SPEED HACK", "https://raw.githubusercontent.com/HelloImWORDERHEAVEN/spidka-and-mustard/refs/heads/main/speed.lua", "⚡")
CreateButton("ALLOW/DISALLOW", "https://pastebin.com/raw/aipXbhpf", "🔓")
CreateButton("AP SPAMMER", "https://pastefy.app/vpQxgvp2/raw", "💥")
CreateButton("ESP OPEN", "https://raw.githubusercontent.com/Tokinu/Disallow-Allow/refs/heads/main/Esp", "👁")
CreateButton("EXIT GAME", "https://pastebin.com/raw/yWZSqK7X", "🚪")

-- УПРАВЛЕНИЕ ОКНОМ
CloseButton.MouseButton1Click:Connect(function()
    MainFrame:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Back", 0.3, true)
    wait(0.3)
    ScreenGui:Destroy()
end)

MinimizeButton.MouseButton1Click:Connect(function()
    MainFrame:TweenPosition(UDim2.new(0.5, -180, -1, 0), "Out", "Back", 0.3, true)
    wait(0.3)
    MainFrame.Visible = false
    OpenButton.Visible = true
end)

OpenButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    MainFrame:TweenPosition(UDim2.new(0.5, -180, 0.5, -200), "Out", "Back", 0.3, true)
    OpenButton.Visible = false
end)

-- УВЕДОМЛЕНИЕ
game.StarterGui:SetCore("SendNotification", {
    Title = "CURSED HUB";
    Text = "Loaded Successfully";
    Duration = 3;
})

print("🌌 CURSED HUB - LOADED 🌌")
