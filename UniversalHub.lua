
-- UNIVERSAL HUB v1.0
-- Roblox - LocalScript
-- Painel mobile de configurações visuais

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "UniversalHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 360)
frame.Position = UDim2.new(0.5, -150, 0.5, -180)
frame.BackgroundColor3 = Color3.fromRGB(16, 19, 29)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(35, 110, 230)
stroke.Thickness = 1.5
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 48)
title.Position = UDim2.fromOffset(10, 5)
title.BackgroundTransparency = 1
title.Text = "UNIVERSAL HUB"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.Parent = frame

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -20, 0, 20)
subtitle.Position = UDim2.fromOffset(10, 45)
subtitle.BackgroundTransparency = 1
subtitle.Text = "ROBLOX • MOBILE"
subtitle.TextColor3 = Color3.fromRGB(120,150,190)
subtitle.TextSize = 11
subtitle.Font = Enum.Font.Gotham
subtitle.Parent = frame

local function createButton(name, position, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -30, 0, 42)
    button.Position = UDim2.fromOffset(15, position)
    button.BackgroundColor3 = Color3.fromRGB(29, 39, 57)
    button.Text = name
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = frame

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = button

    button.MouseButton1Click:Connect(callback)
    return button
end

local shadows = true
local brightness = true

local function updateButton(button, name, enabled)
    button.Text = name .. (enabled and "  [ON]" or "  [OFF]")
    button.BackgroundColor3 = enabled
        and Color3.fromRGB(25, 95, 175)
        or Color3.fromRGB(29, 39, 57)
end

local shadowButton
shadowButton = createButton("Sombras [ON]", 85, function()
    shadows = not shadows
    Lighting.GlobalShadows = shadows
    updateButton(shadowButton, "Sombras", shadows)
end)

local brightButton
brightButton = createButton("Iluminação [ON]", 137, function()
    brightness = not brightness
    Lighting.Brightness = brightness and 2 or 1
    updateButton(brightButton, "Iluminação", brightness)
end)

local bloom = Instance.new("BloomEffect")
bloom.Intensity = 0.25
bloom.Size = 20
bloom.Parent = Lighting

local bloomEnabled = true

local bloomButton
bloomButton = createButton("Bloom [ON]", 189, function()
    bloomEnabled = not bloomEnabled
    bloom.Enabled = bloomEnabled
    updateButton(bloomButton, "Bloom", bloomEnabled)
end)

createButton("FECHAR PAINEL", 250, function()
    gui:Destroy()
end)

print("UNIVERSAL HUB carregado!")

