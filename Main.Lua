-- NUCLEARX ULTIMATE UI
-- Local interface only

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "NuclearX"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(350, 430)
main.Position = UDim2.new(0.5, -175, 0.5, -215)
main.BackgroundColor3 = Color3.fromRGB(13, 17, 27)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local border = Instance.new("UIStroke", main)
border.Color = Color3.fromRGB(0, 170, 255)
border.Thickness = 1.5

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

local hide = Instance.new("TextButton")
hide.Size = UDim2.fromOffset(35, 30)
hide.Position = UDim2.new(1, -43, 0, 9)
hide.Text = "—"
hide.TextSize = 20
hide.TextColor3 = Color3.new(1, 1, 1)
hide.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
hide.Parent = header

local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.fromOffset(10, 58)
scroll.Size = UDim2.new(1, -20, 1, -68)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 6
scroll.ScrollBarImageColor3 = Color3.fromRGB(0, 180, 255)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollingDirection = Enum.ScrollingDirection.Y
scroll.Active = true
scroll.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = scroll

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 5)
padding.PaddingBottom = UDim.new(0, 10)
padding.PaddingLeft = UDim.new(0, 3)
padding.Parent = scroll

local english = false
local buttons = {}

local features = {
    {"مراقبة الدفاع", "Defense Monitor", false},
    {"تنبيهات الصواريخ", "Missile Alerts", false},
    {"مراقبة الذخيرة", "Ammo Monitor", false},
    {"إحصائيات الجزيرة", "Island Statistics", false},
    {"حاسبة الذخيرة", "Ammo Calculator", true},
    {"مؤقت التعبئة", "Reload Timer", true},
    {"سجل العمليات", "Operation History", true},
    {"إحصائيات الهجوم", "Attack Statistics", false},
    {"إحصائيات الدفعات", "Boost Statistics", true},
    {"مراقبة المباني", "Building Monitor", false},
    {"تنبيهات الإصلاح", "Repair Alerts", false},
    {"معاينة Ghost Missile", "Ghost Missile Preview", true},
    {"التنبيهات الصوتية", "Sound Notifications", true},
    {"مراقبة الأداء", "Performance Monitor", true},
}

local function makeButton(feature)
    local ar, en, localFeature = unpack(feature)
    local enabled = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(29, 37, 53)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = scroll

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    local function update()
        local name = english and en or ar
        local state

        if enabled then
            state = localFeature
                and (english and "ON - ACTIVE" or "يعمل محليًا")
                or (english and "ON - UNVERIFIED" or "غير متحقق")
        else
            state = english and "OFF" or "متوقف"
        end

        button.Text = name .. " | " .. state

        button.BackgroundColor3 = enabled
            and Color3.fromRGB(0, 105, 85)
            or Color3.fromRGB(29, 37, 53)
    end

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        update()
    end)

    table.insert(buttons, update)
    update()
end

for _, feature in ipairs(features) do
    makeButton(feature)
end

local language = Instance.new("TextButton")
language.Size = UDim2.new(1, -5, 0, 40)
language.BackgroundColor3 = Color3.fromRGB(0, 105, 170)
language.TextColor3 = Color3.new(1, 1, 1)
language.Font = Enum.Font.GothamBold
language.TextSize = 14
language.Parent = scroll

Instance.new("UICorner", language).CornerRadius =
    UDim.new(0, 7)

local function updateLanguage()
    title.Text = english and "NUCLEARX ULTIMATE"
        or "NuclearX النهائي"

    language.Text = english
        and "Switch to Arabic"
        or "التحويل إلى الإنجليزية"

    for _, update in ipairs(buttons) do
        update()
    end
end

language.MouseButton1Click:Connect(function()
    english = not english
    updateLanguage()
end)

local openButton = Instance.new("TextButton")
openButton.Size = UDim2.fromOffset(105, 40)
openButton.Position = UDim2.new(0, 15, 0.5, -20)
openButton.Text = "NUCLEARX"
openButton.TextColor3 = Color3.new(1, 1, 1)
openButton.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
openButton.Font = Enum.Font.GothamBold
openButton.TextSize = 13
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

-- Drag window
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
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

updateLanguage()
print("NuclearX Loaded Successfully")