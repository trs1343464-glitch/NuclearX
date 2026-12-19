-- ☢️ إمبراطورية الحرب V1

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "NuclearX"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(310, 470)
frame.Position = UDim2.new(0.5, -155, 0.5, -235)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = Color3.fromRGB(130, 15, 15)
title.Text = "☢️ إمبراطورية الحرب V1"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = frame

local features = {
    "🚀 إطلاق الصواريخ",
    "☢️ الضربة النووية",
    "⚡ سرعة الصواريخ",
    "⚡ سرعة النووي",
    "🔄 تعبئة الذخيرة",
    "💰 الدفعات المالية",
    "🎯 اختيار الأهداف",
    "🌪️ وضع الإعصار",
    "📡 رادار الأهداف",
    "💥 مؤثرات الانفجار"
}

for i, name in ipairs(features) do
    local enabled = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.9, 0, 0, 35)
    button.Position = UDim2.new(0.05, 0, 0, 65 + (i-1)*39)
    button.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Text = name .. " : OFF"
    button.Parent = frame

    Instance.new("UICorner", button)

    button.MouseButton1Click:Connect(function()
        enabled = not enabled

        button.Text = name ..
            (enabled and " : ON" or " : OFF")

        button.BackgroundColor3 = enabled
            and Color3.fromRGB(150, 25, 25)
            or Color3.fromRGB(55, 55, 55)
    end)
end

print("NuclearX Loaded!")