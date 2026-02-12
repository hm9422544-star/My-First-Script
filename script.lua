local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")

-- GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,260,0,140)
frame.Position = UDim2.new(0.5,-130,0.6,-70)
frame.BackgroundColor3 = Color3.new(0,0,0)
frame.BackgroundTransparency = 0.3
frame.BorderSizePixel = 0
Instance.new("UICorner",frame).CornerRadius = UDim.new(0,12)

-- عنوان
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,-70,0,40)
title.Position = UDim2.new(0,10,0,0)
title.BackgroundTransparency = 1
title.Text = "Verx Booster"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold

-- زر تشغيل
local toggle = Instance.new("TextButton", frame)
toggle.Size = UDim2.new(0,50,0,25)
toggle.Position = UDim2.new(1,-60,0,8)
toggle.BackgroundColor3 = Color3.fromRGB(80,80,80)
toggle.Text = ""
Instance.new("UICorner",toggle)

local enabled = false
toggle.MouseButton1Click:Connect(function()
	enabled = not enabled
	toggle.BackgroundColor3 = enabled and Color3.fromRGB(0,255,120) or Color3.fromRGB(80,80,80)
end)

-- Speed
local speedBox = Instance.new("TextBox", frame)
speedBox.Size = UDim2.new(0,100,0,30)
speedBox.Position = UDim2.new(0,140,0,50)
speedBox.Text = "28"
speedBox.BackgroundColor3 = Color3.fromRGB(30,30,30)
speedBox.TextColor3 = Color3.new(1,1,1)

local speedLabel = Instance.new("TextLabel", frame)
speedLabel.Size = UDim2.new(0,120,0,30)
speedLabel.Position = UDim2.new(0,10,0,50)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Speed"
speedLabel.TextColor3 = Color3.new(1,1,1)
speedLabel.TextScaled = true

-- Jump
local jumpBox = Instance.new("TextBox", frame)
jumpBox.Size = UDim2.new(0,100,0,30)
jumpBox.Position = UDim2.new(0,140,0,90)
jumpBox.Text = "35"
jumpBox.BackgroundColor3 = Color3.fromRGB(30,30,30)
jumpBox.TextColor3 = Color3.new(1,1,1)

local jumpLabel = Instance.new("TextLabel", frame)
jumpLabel.Size = UDim2.new(0,120,0,30)
jumpLabel.Position = UDim2.new(0,10,0,90)
jumpLabel.BackgroundTransparency = 1
jumpLabel.Text = "Jump"
jumpLabel.TextColor3 = Color3.new(1,1,1)
jumpLabel.TextScaled = true

-- تطبيق القيم
RunService.RenderStepped:Connect(function()
	if enabled and humanoid then
		humanoid.WalkSpeed = tonumber(speedBox.Text) or 16
		humanoid.JumpPower = tonumber(jumpBox.Text) or 50
	end
end)

player.CharacterAdded:Connect(function(c)
	char = c
	humanoid = c:WaitForChild("Humanoid")
end)

-- 🧲 تحريك الواجهة بالسحب
local dragging = false
local dragInput
local dragStart
local startPos

local function update(input)
	local delta = input.Position - dragStart
	frame.Position = UDim2.new(
		startPos.X.Scale,
		startPos.X.Offset + delta.X,
		startPos.Y.Scale,
		startPos.Y.Offset + delta.Y
	)
end

frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = frame.Position
		
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

frame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UIS.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		update(input)
	end
end)
