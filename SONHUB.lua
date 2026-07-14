--[[
    ==================================================
                       SON HUB                        
             [ PREMIUM CONTENT EDITION ]            
             Developed by Son (Official)       
    ==================================================
--]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- กำหนดค่าปรับแต่งสำหรับฟังก์ชันต่างๆ
local speedMultiplier = 4.5    -- ค่าตัวคูณความเร็ววิ่ง
local customJumpPower = 120    -- ค่าแรงกระโดดสูง

-- สถานะการเปิด-ปิดใช้งานของแต่ละฟังก์ชัน
local isSpeedEnabled = false
local isJumpEnabled = false
local isInfiniteJumpEnabled = false

-- 1. สร้างระบบ ScreenGui หลัก
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SonHub_Premium_TH"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- 2. สร้างหน้าต่างเมนูหลักดีไซน์พรีเมียม (Main Frame)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 240, 0, 220)
mainFrame.Position = UDim2.new(0.05, 0, 0.3, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 12)
frameCorner.Parent = mainFrame

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = Color3.fromRGB(255, 215, 0) -- ขอบทองนีออน
frameStroke.Thickness = 1.5
frameStroke.Parent = mainFrame

-- 3. หัวข้อชื่อค่าย SON HUB (คงภาษาอังกฤษตามสั่ง)
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0, 40)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "⚡ SON HUB [OFFICIAL]"
titleLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
titleLabel.TextSize = 16
titleLabel.Font = Enum.Font.RobotoMono
titleLabel.Parent = mainFrame

-- ฟังก์ชันสร้างปุ่มกด
local function createButton(name, text, yPosition)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(0, 200, 0, 40)
	button.Position = UDim2.new(0.5, -100, 0, yPosition)
	button.BackgroundColor3 = Color3.fromRGB(220, 60, 60) -- สีแดงเริ่มต้น
	button.BorderSizePixel = 0
	button.TextColor3 = Color3.fromRGB(255, 255, 255)
	button.TextSize = 14
	button.Font = Enum.Font.SourceSansBold
	button.Text = text
	button.Parent = mainFrame
	
	local buttonCorner = Instance.new("UICorner")
	buttonCorner.CornerRadius = UDim.new(0, 8)
	buttonCorner.Parent = button
	
	return button
end

-- 4. สร้างปุ่มกดเวอร์ชันภาษาไทย
local speedButton = createButton("SpeedButton", "วิ่งเร็ว: ปิดใช้งาน", 45)
local jumpButton = createButton("JumpButton", "กระโดดสูง: ปิดใช้งาน", 95)
local infJumpButton = createButton("InfJumpButton", "กระโดดไม่จำกัด: ปิดใช้งาน", 145)

-- ==========================================
-- [ระบบที่ 1: วิ่งเร็วแบบปลอดภัย]
-- ==========================================
RunService.RenderStepped:Connect(function()
	if isSpeedEnabled and player.Character then
		local character = player.Character
		local rootPart = character:FindFirstChild("HumanoidRootPart")
		local humanoid = character:FindFirstChild("Humanoid")
		
		if rootPart and humanoid and humanoid.MoveDirection.Magnitude > 0 then
			local moveVelocity = humanoid.MoveDirection * speedMultiplier
			rootPart.CFrame = rootPart.CFrame + Vector3.new(moveVelocity.X, 0, moveVelocity.Z)
		end
	end
end)

speedButton.MouseButton1Click:Connect(function()
	isSpeedEnabled = not isSpeedEnabled
	if isSpeedEnabled then
		speedButton.Text = "วิ่งเร็ว: เปิดใช้งาน"
		speedButton.BackgroundColor3 = Color3.fromRGB(40, 180, 100)
	else
		speedButton.Text = "วิ่งเร็ว: ปิดใช้งาน"
		speedButton.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
	end
end)

-- ==========================================
-- [ระบบที่ 2: กระโดดสูง]
-- ==========================================
local function updateJumpPower(character)
	if not character then return end
	local humanoid = character:WaitForChild("Humanoid", 5)
	if humanoid then
		humanoid.UseJumpPower = true
		if isJumpEnabled then
			humanoid.JumpPower = customJumpPower
		else
			humanoid.JumpPower = 50
		end
	end
end

jumpButton.MouseButton1Click:Connect(function()
	isJumpEnabled = not isJumpEnabled
	if isJumpEnabled then
		jumpButton.Text = "กระโดดสูง: เปิดใช้งาน"
		jumpButton.BackgroundColor3 = Color3.fromRGB(40, 180, 100)
	else
		jumpButton.Text = "กระโดดสูง: ปิดใช้งาน"
		jumpButton.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
	end
	
	if player.Character then
		updateJumpPower(player.Character)
	end
end)

-- ==========================================
-- [ระบบที่ 3: กระโดดไม่จำกัด]
-- ==========================================
UserInputService.JumpRequest:Connect(function()
	if isInfiniteJumpEnabled and player.Character then
		local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)

infJumpButton.MouseButton1Click:Connect(function()
	isInfiniteJumpEnabled = not isInfiniteJumpEnabled
	if isInfiniteJumpEnabled then
		infJumpButton.Text = "กระโดดไม่จำกัด: เปิดใช้งาน"
		infJumpButton.BackgroundColor3 = Color3.fromRGB(40, 180, 100)
	else
		infJumpButton.Text = "กระโดดไม่จำกัด: ปิดใช้งาน"
		infJumpButton.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
	end
end)

-- ==========================================
-- [ระบบรองรับการเกิดใหม่]
-- ==========================================
player.CharacterAdded:Connect(function(newCharacter)
	task.wait(0.5)
	if isJumpEnabled then
		updateJumpPower(newCharacter)
	end
end)
