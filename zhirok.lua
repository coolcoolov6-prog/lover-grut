-- Проверка среды выполнения
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- Защита от дубликатов
if CoreGui:FindFirstChild("MegaMenuGui") then
	CoreGui.MegaMenuGui:Destroy()
end

-- Создание ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MegaMenuGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = CoreGui

-- Главный фрейм (Меню)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 260, 0, 270)
mainFrame.Position = UDim2.new(0.5, -130, 0.5, -135)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 8)
uiCorner.Parent = mainFrame

-- Шапка меню (Драг-зона)
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, -30, 0, 35)
titleLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Text = "  PRO EXPLOIT MENU"
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 16
titleLabel.BorderSizePixel = 0
titleLabel.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 8)
titleCorner.Parent = titleLabel

-- Кнопка закрытия (X)
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 30, 0, 35)
closeButton.Position = UDim2.new(1, -30, 0, 0)
closeButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.Text = "X"
closeButton.Font = Enum.Font.SourceSansBold
closeButton.TextSize = 16
closeButton.BorderSizePixel = 0
closeButton.Parent = mainFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

-- Текст-подсказка про бинд
local bindLabel = Instance.new("TextLabel")
bindLabel.Size = UDim2.new(1, 0, 0, 15)
bindLabel.Position = UDim2.new(0, 0, 1, -15)
bindLabel.BackgroundTransparency = 1
bindLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
bindLabel.Text = "Нажми [K] чтобы скрыть меню"
bindLabel.Font = Enum.Font.SourceSansItalic
bindLabel.TextSize = 12
bindLabel.Parent = mainFrame

-- Поле ввода скорости (TextBox)
local textBox = Instance.new("TextBox")
textBox.Name = "SpeedInput"
textBox.Size = UDim2.new(0, 220, 0, 35)
textBox.Position = UDim2.new(0.5, -110, 0, 50)
textBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.PlaceholderText = "Введите скорость (например, 60)"
textBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
textBox.Text = ""
textBox.Font = Enum.Font.SourceSans
textBox.TextSize = 15
textBox.BorderSizePixel = 0
textBox.Parent = mainFrame

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 5)
boxCorner.Parent = textBox

-- Кнопка применения скорости
local applyButton = Instance.new("TextButton")
applyButton.Name = "ApplyButton"
applyButton.Size = UDim2.new(0, 220, 0, 35)
applyButton.Position = UDim2.new(0.5, -110, 0, 95)
applyButton.BackgroundColor3 = Color3.fromRGB(45, 125, 45)
applyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
applyButton.Text = "Применить скорость"
applyButton.Font = Enum.Font.SourceSansBold
applyButton.TextSize = 15
applyButton.BorderSizePixel = 0
applyButton.Parent = mainFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 5)
btnCorner.Parent = applyButton

-- Переключатель Noclip
local noclipButton = Instance.new("TextButton")
noclipButton.Size = UDim2.new(0, 220, 0, 35)
noclipButton.Position = UDim2.new(0.5, -110, 0, 145)
noclipButton.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
noclipButton.TextColor3 = Color3.fromRGB(255, 255, 255)
noclipButton.Text = "Noclip: ВЫКЛ"
noclipButton.Font = Enum.Font.SourceSansBold
noclipButton.TextSize = 15
noclipButton.BorderSizePixel = 0
noclipButton.Parent = mainFrame

local ncCorner = Instance.new("UICorner")
ncCorner.CornerRadius = UDim.new(0, 5)
ncCorner.Parent = noclipButton

-- Переключатель Infinite Jump
local infJumpButton = Instance.new("TextButton")
infJumpButton.Size = UDim2.new(0, 220, 0, 35)
infJumpButton.Position = UDim2.new(0.5, -110, 0, 190)
infJumpButton.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
infJumpButton.TextColor3 = Color3.fromRGB(255, 255, 255)
infJumpButton.Text = "Inf Jump: ВЫКЛ"
infJumpButton.Font = Enum.Font.SourceSansBold
infJumpButton.TextSize = 15
infJumpButton.BorderSizePixel = 0
infJumpButton.Parent = mainFrame

local ijCorner = Instance.new("UICorner")
ijCorner.CornerRadius = UDim.new(0, 5)
ijCorner.Parent = infJumpButton

-- Переменные состояний функций
local noclipEnabled = false
local infJumpEnabled = false

-- Логика скрытия/закрытия меню
closeButton.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == Enum.KeyCode.K then
		mainFrame.Visible = not mainFrame.Visible
	end
end)

-- Оптимизированный Драг за шапку
local dragging, dragInput, dragStart, startPos
titleLabel.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true dragStart = input.Position startPos = mainFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)
titleLabel.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

-- Функция изменения WalkSpeed
local function changeWalkSpeed()
	local targetSpeed = tonumber(textBox.Text)
	if targetSpeed and targetSpeed >= 0 then
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if humanoid then humanoid.WalkSpeed = targetSpeed end
	else
		textBox.Text = ""
		textBox.PlaceholderText = "Неверное число!"
	end
end
applyButton.MouseButton1Click:Connect(changeWalkSpeed)

-- Фоновый поток для WalkSpeed и Noclip
RunService.Stepped:Connect(function()
	local character = player.Character
	if not character then return end
	
	-- Удержание скорости
	local targetSpeed = tonumber(textBox.Text)
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if targetSpeed and humanoid and humanoid.WalkSpeed ~= targetSpeed then
		humanoid.WalkSpeed = targetSpeed
	end
	
	-- Работа Noclip
	if noclipEnabled then
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") and part.CanCollide then
				part.CanCollide = false
			end
		end
	end
end)

-- Переключатель Noclip
noclipButton.MouseButton1Click:Connect(function()
	noclipEnabled = not noclipEnabled
	if noclipEnabled then
		noclipButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
		noclipButton.Text = "Noclip: ВКЛ"
	else
		noclipButton.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
		noclipButton.Text = "Noclip: ВЫКЛ"
	end
end)

-- Логика Infinite Jump
UserInputService.JumpRequest:Connect(function()
	if infJumpEnabled then
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)

-- Переключатель Infinite Jump
infJumpButton.MouseButton1Click:Connect(function()
	infJumpEnabled = not infJumpEnabled
	if infJumpEnabled then
		infJumpButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
		infJumpButton.Text = "Inf Jump: ВКЛ"
	else
		infJumpButton.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
		infJumpButton.Text = "Inf Jump: ВЫКЛ"
	end
end)
