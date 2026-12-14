
-- UNIVERSAL HUB ULTRA v2.0
-- Roblox Studio | LocalScript

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "UniversalHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 390)
frame.Position = UDim2.new(0.5, -150, 0.5, -195)
frame.BackgroundColor3 = Color3.fromRGB(13, 17, 28)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local border = Instance.new("UIStroke", frame)
border.Color = Color3.fromRGB(30, 115, 255)
border.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 48)
title.BackgroundTransparency = 1
title.Text = "UNIVERSAL HUB"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 21
title.Parent = frame

local subtitle = Instance.new("TextLabel")
subtitle.Position = UDim2.fromOffset(0, 39)
subtitle.Size = UDim2.new(1, 0, 0, 22)
subtitle.BackgroundTransparency = 1
subtitle.Text = "ULTRA GRAPHICS"
subtitle.TextColor3 = Color3.fromRGB(80,160,255)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 11
subtitle.Parent = frame

local function button(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -30, 0, 43)
    b.Position = UDim2.fromOffset(15, y)
    b.BackgroundColor3 = Color3.fromRGB(28, 43, 67)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = text
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.Parent = frame

    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 9)

    b.MouseButton1Click:Connect(callback)
    return b
end

local shadows = Lighting.GlobalShadows
local ultra = false
local bloomEnabled = false

local bloom = Instance.new("BloomEffect")
bloom.Name = "UniversalHubBloom"
bloom.Intensity = 0.35
bloom.Size = 24
bloom.Enabled = false
bloom.Parent = Lighting

local originalBrightness = Lighting.Brightness

local function toggle(b, name, value)
    b.Text = name .. (value and " [ON]" or " [OFF]")
    b.BackgroundColor3 = value
        and Color3.fromRGB(20, 100, 190)
        or Color3.fromRGB(28, 43, 67)
end

local b1
b1 = button("ULTRA GRAPHICS [OFF]", 82, function()
    ultra = not ultra
    Lighting.GlobalShadows = ultra
    Lighting.Brightness = ultra and 3 or originalBrightness
    Lighting.EnvironmentDiffuseScale = ultra and 1 or 0.5
    Lighting.EnvironmentSpecularScale = ultra and 1 or 0.5
    toggle(b1, "ULTRA GRAPHICS", ultra)
end)

local b2
b2 = button("SHADOWS [ON]", 135, function()
    shadows = not shadows
    Lighting.GlobalShadows = shadows
    toggle(b2, "SHADOWS", shadows)
end)

local b3
b3 = button("BLOOM [OFF]", 188, function()
    bloomEnabled = not bloomEnabled
    bloom.Enabled = bloomEnabled
    toggle(b3, "BLOOM", bloomEnabled)
end)

local b4
b4 = button("MAP INFORMATION", 241, function()
    print("O mapa depende dos dados disponibilizados pela experiência.")
end)

button("CLOSE PANEL", 300, function()
    bloom:Destroy()
    gui:Destroy()
end)

print("UNIVERSAL HUB ULTRA carregado!")
-- UNIVERSAL HUB ULTRA v2.0
-- Roblox Studio | LocalScript

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "UniversalHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 390)
frame.Position = UDim2.new(0.5, -150, 0.5, -195)
frame.BackgroundColor3 = Color3.fromRGB(13, 17, 28)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local border = Instance.new("UIStroke", frame)
border.Color = Color3.fromRGB(30, 115, 255)
border.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 48)
title.BackgroundTransparency = 1
title.Text = "UNIVERSAL HUB"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 21
title.Parent = frame

local subtitle = Instance.new("TextLabel")
subtitle.Position = UDim2.fromOffset(0, 39)
subtitle.Size = UDim2.new(1, 0, 0, 22)
subtitle.BackgroundTransparency = 1
subtitle.Text = "ULTRA GRAPHICS"
subtitle.TextColor3 = Color3.fromRGB(80,160,255)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 11
subtitle.Parent = frame

local function button(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -30, 0, 43)
    b.Position = UDim2.fromOffset(15, y)
    b.BackgroundColor3 = Color3.fromRGB(28, 43, 67)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = text
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.Parent = frame

    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 9)

    b.MouseButton1Click:Connect(callback)
    return b
end

local shadows = Lighting.GlobalShadows
local ultra = false
local bloomEnabled = false

local bloom = Instance.new("BloomEffect")
bloom.Name = "UniversalHubBloom"
bloom.Intensity = 0.35
bloom.Size = 24
bloom.Enabled = false
bloom.Parent = Lighting

local originalBrightness = Lighting.Brightness

local function toggle(b, name, value)
    b.Text = name .. (value and " [ON]" or " [OFF]")
    b.BackgroundColor3 = value
        and Color3.fromRGB(20, 100, 190)
        or Color3.fromRGB(28, 43, 67)
end

local b1
b1 = button("ULTRA GRAPHICS [OFF]", 82, function()
    ultra = not ultra
    Lighting.GlobalShadows = ultra
    Lighting.Brightness = ultra and 3 or originalBrightness
    Lighting.EnvironmentDiffuseScale = ultra and 1 or 0.5
    Lighting.EnvironmentSpecularScale = ultra and 1 or 0.5
    toggle(b1, "ULTRA GRAPHICS", ultra)
end)

local b2
b2 = button("SHADOWS [ON]", 135, function()
    shadows = not shadows
    Lighting.GlobalShadows = shadows
    toggle(b2, "SHADOWS", shadows)
end)

local b3
b3 = button("BLOOM [OFF]", 188, function()
    bloomEnabled = not bloomEnabled
    bloom.Enabled = bloomEnabled
    toggle(b3, "BLOOM", bloomEnabled)
end)

local b4
b4 = button("MAP INFORMATION", 241, function()
    print("O mapa depende dos dados disponibilizados pela experiência.")
end)

button("CLOSE PANEL", 300, function()
    bloom:Destroy()
    gui:Destroy()
end)

print("UNIVERSAL HUB ULTRA carregado!")
