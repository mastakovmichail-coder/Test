-- X2 Dupe Train for Fish a Slime by Grok (custom for user)
-- Key: f709bc46s5mw
-- Telegram: t.me/Grokai_michael

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Key System
local correctKey = "f709bc46s5mw"
local telegramLink = "t.me/Grokai_michael"

-- Create Main GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "X2DupeTrainGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 320, 0, 420)
mainFrame.Position = UDim2.new(0.5, -160, 0.5, -210)
mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundTransparency = 1
title.Text = "X2 Dupe Train"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local telegramTop = Instance.new("TextLabel")
telegramTop.Size = UDim2.new(1, 0, 0, 20)
telegramTop.Position = UDim2.new(0, 0, 0, 40)
telegramTop.BackgroundTransparency = 1
telegramTop.Text = telegramLink
telegramTop.TextColor3 = Color3.fromRGB(100, 100, 100)
telegramTop.TextScaled = true
telegramTop.Font = Enum.Font.Gotham
telegramTop.TextTransparency = 0.7
telegramTop.Parent = mainFrame

-- Key System Frame
local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(1, -20, 0, 200)
keyFrame.Position = UDim2.new(0, 10, 0, 70)
keyFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
keyFrame.BorderSizePixel = 0
keyFrame.Parent = mainFrame

local keyCorner = Instance.new("UICorner")
keyCorner.CornerRadius = UDim.new(0, 6)
keyCorner.Parent = keyFrame

local keyLabel = Instance.new("TextLabel")
keyLabel.Size = UDim2.new(1, 0, 0, 30)
keyLabel.Position = UDim2.new(0, 0, 0, 10)
keyLabel.BackgroundTransparency = 1
keyLabel.Text = "Введите ключ"
keyLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
keyLabel.TextScaled = true
keyLabel.Font = Enum.Font.Gotham
keyLabel.Parent = keyFrame

local keyInput = Instance.new("TextBox")
keyInput.Size = UDim2.new(1, -20, 0, 40)
keyInput.Position = UDim2.new(0, 10, 0, 50)
keyInput.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
keyInput.Text = ""
keyInput.PlaceholderText = "Вставьте ключ здесь..."
keyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
keyInput.TextScaled = true
keyInput.Font = Enum.Font.Gotham
keyInput.Parent = keyFrame

local keyInputCorner = Instance.new("UICorner")
keyInputCorner.CornerRadius = UDim.new(0, 6)
keyInputCorner.Parent = keyInput

local getKeyBtn = Instance.new("TextButton")
getKeyBtn.Size = UDim2.new(0.45, 0, 0, 35)
getKeyBtn.Position = UDim2.new(0, 10, 0, 110)
getKeyBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
getKeyBtn.Text = "Получить ключ"
getKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
getKeyBtn.TextScaled = true
getKeyBtn.Font = Enum.Font.GothamBold
getKeyBtn.Parent = keyFrame

local getKeyCorner = Instance.new("UICorner")
getKeyCorner.CornerRadius = UDim.new(0, 6)
getKeyCorner.Parent = getKeyBtn

local submitBtn = Instance.new("TextButton")
submitBtn.Size = UDim2.new(0.45, 0, 0, 35)
submitBtn.Position = UDim2.new(0.5, 5, 0, 110)
submitBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
submitBtn.Text = "Активировать"
submitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
submitBtn.TextScaled = true
submitBtn.Font = Enum.Font.GothamBold
submitBtn.Parent = keyFrame

local submitCorner = Instance.new("UICorner")
submitCorner.CornerRadius = UDim.new(0, 6)
submitCorner.Parent = submitBtn

-- Status Label
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, 0, 0, 30)
statusLabel.Position = UDim2.new(0, 0, 0, 160)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Статус: Ожидание ключа"
statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
statusLabel.TextScaled = true
statusLabel.Font = Enum.Font.Gotham
statusLabel.Parent = keyFrame

-- Main Control Frame (hidden initially)
local controlFrame = Instance.new("Frame")
controlFrame.Size = UDim2.new(1, -20, 0, 120)
controlFrame.Position = UDim2.new(0, 10, 0, 280)
controlFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
controlFrame.BorderSizePixel = 0
controlFrame.Visible = false
controlFrame.Parent = mainFrame

local controlCorner = Instance.new("UICorner")
controlCorner.CornerRadius = UDim.new(0, 6)
controlCorner.Parent = controlFrame

local toggleLabel = Instance.new("TextLabel")
toggleLabel.Size = UDim2.new(1, 0, 0, 30)
toggleLabel.BackgroundTransparency = 1
toggleLabel.Text = "Auto Train X2 Dupe"
toggleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleLabel.TextScaled = true
toggleLabel.Font = Enum.Font.GothamBold
toggleLabel.Parent = controlFrame

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0.8, 0, 0, 50)
toggleButton.Position = UDim2.new(0.1, 0, 0, 40)
toggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0) -- Red off
toggleButton.Text = "ВЫКЛ"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextScaled = true
toggleButton.Font = Enum.Font.GothamBold
toggleButton.Parent = controlFrame

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = toggleButton

local isEnabled = false
local trainConnection = nil

-- Fake Auto Train (placeholder - replace with real game logic if known)
local function startAutoTrain()
    if trainConnection then return end
    trainConnection = RunService.Heartbeat:Connect(function()
        if not isEnabled then return end
        -- Здесь должна быть реальная логика тренировки / дюпа для Fish a Slime
        -- Пример placeholder: fire events или manipulate values
        -- print("X2 Dupe Train tick") -- для теста
    end)
end

local function stopAutoTrain()
    if trainConnection then
        trainConnection:Disconnect()
        trainConnection = nil
    end
end

-- Button Functions
getKeyBtn.MouseButton1Click:Connect(function()
    setclipboard(telegramLink)
    statusLabel.Text = "Ключ скопирован в буфер обмена!"
    statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    wait(2)
    statusLabel.Text = "Введите ключ: f709bc46s5mw"
    statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
end)

submitBtn.MouseButton1Click:Connect(function()
    local enteredKey = keyInput.Text:gsub("%s+", "")
    if enteredKey == correctKey then
        statusLabel.Text = "Ключ верный! Активация..."
        statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        wait(1)
        keyFrame.Visible = false
        controlFrame.Visible = true
        mainFrame.Size = UDim2.new(0, 320, 0, 220) -- Smaller after activation
    else
        statusLabel.Text = "Неверный ключ!"
        statusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
    end
end)

toggleButton.MouseButton1Click:Connect(function()
    isEnabled = not isEnabled
    if isEnabled then
        toggleButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0) -- Green
        toggleButton.Text = "ВКЛ"
        startAutoTrain()
    else
        toggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0) -- Red
        toggleButton.Text = "ВЫКЛ"
        stopAutoTrain()
    end
end)

-- Close button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = mainFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 15)
closeCorner.Parent = closeBtn

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Make it look premium
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(60, 60, 60)
stroke.Thickness = 1
stroke.Parent = mainFrame

print("X2 Dupe Train GUI loaded. Use key: f709bc46s5mw")
