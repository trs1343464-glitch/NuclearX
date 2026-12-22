-- NuclearX UI
-- Local interface demo

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "NuclearX"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(340, 390)
main.Position = UDim2.new(0.5, -170, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(15, 18, 27)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(0, 170, 255)
stroke.Thickness = 1.5

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = Color3.fromRGB(22, 29, 43)
header.BorderSizePixel = 0
header.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -100, 1, 0)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "NUCLEARX ULTIMATE"
title.TextColor3 = Color3.fromRGB(0, 190, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = header

-- Hide button
local hide = Instance.new("TextButton")
hide.Size = UDim2.fromOffset(35, 30)
hide.Position = UDim2.new(1, -43, 0, 9)
hide.BackgroundColor3 = Color3.fromRGB(0, 130, 210)
hide.Text = "—"
hide.TextColor3 = Color3.new(1, 1, 1)
hide.Font = Enum.Font.GothamBold
hide.TextSize = 18
hide.Parent = header

Instance.new("UICorner", hide).CornerRadius =
    UDim.new(0, 7)

-- Scroll area
local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.fromOffset(10, 58)
scroll.Size = UDim2.new(1, -20, 1, -68)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 5
scroll.ScrollBarImageColor3 = Color3.fromRGB(0, 170, 255)
scroll.ScrollingDirection = Enum.ScrollingDirection.Y
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = scroll

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 5)
padding.PaddingBottom = UDim.new(0, 10)
padding.PaddingLeft = UDim.new(0, 3)
padding.PaddingRight = UDim.new(0, 3)
padding.Parent = scroll

-- Language
local english = false

local function createButton(ar, en, callback)
    local active = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 39)
    button.BackgroundColor3 = Color3.fromRGB(29, 37, 53)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = scroll

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    local function update()
        button.Text = (english and en or ar)
            .. " : " .. (active and "ON" or "OFF")

        button.BackgroundColor3 = active
            and Color3.fromRGB(0, 115, 95)
            or Color3.fromRGB(29, 37, 53)
    end

    button.MouseButton1Click:Connect(function()
        active = not active
        update()
        if callback then
            callback(active)
        end
    end)

    update()

    return {
        UpdateLanguage = update
    }
end

local buttons = {}

local features = {
    {"مراقبة الدفاع", "Defense Monitor"},
    {"تنبيهات الصواريخ", "Missile Alerts"},
    {"مراقبة الذخيرة", "Ammo Monitor"},
    {"إحصائيات الجزيرة", "Island Statistics"},
    {"حاسبة الذخيرة", "Ammo Calculator"},
    {"مؤقت التعبئة", "Reload Timer"},
    {"سجل العمليات", "Operation History"},
    {"إحصائيات الهجوم", "Attack Statistics"},
    {"إحصائيات الدفعات", "Boost Statistics"},
    {"مراقبة المباني", "Building Monitor"},
    {"تنبيهات الإصلاح", "Repair Alerts"},
    {"معاينة Ghost Missile", "Ghost Missile Preview"},
    {"التنبيهات الصوتية", "Sound Notifications"},
    {"الوضع الليلي", "Dark Mode"},
}

for _, feature in ipairs(features) do
    table.insert(buttons, createButton(
        feature[1],
        feature[2],
        function(enabled)
            print(feature[2], enabled)
        end
    ))
end

-- Language switch
local language = Instance.new("TextButton")
language.Size = UDim2.new(1, -5, 0, 39)
language.BackgroundColor3 = Color3.fromRGB(0, 105, 170)
language.TextColor3 = Color3.new(1, 1, 1)
language.Font = Enum.Font.GothamBold
language.TextSize = 13
language.Parent = scroll

Instance.new("UICorner", language).CornerRadius =
    UDim.new(0, 7)

local function updateLanguage()
    language.Text = english and "Language: English"
        or "اللغة: العربية"

    for _, button in ipairs(buttons) do
        button.UpdateLanguage()
    end
end

language.MouseButton1Click:Connect(function()
    english = not english
    updateLanguage()
end)

-- Hide / Show
local openButton = Instance.new("TextButton")
openButton.Size = UDim2.fromOffset(100, 38)
openButton.Position = UDim2.new(0, 15, 0.5, -19)
openButton.BackgroundColor3 = Color3.fromRGB(0, 130, 210)
openButton.Text = "NuclearX"
openButton.TextColor3 = Color3.new(1, 1, 1)
openButton.Font = Enum.Font.GothamBold
openButton.TextSize = 14
openButton.Visible = false
openButton.Parent = gui

Instance.new("UICorner", openButton).CornerRadius =
    UDim.new(0, 8)

hide.MouseButton1Click:Connect(function()
    main.Visible = false
    openButton.Visible = true
end)

openButton.MouseButton1Click:Connect(function()
    main.Visible = true
    openButton.Visible = false
end)

print("NuclearX UI Loaded")