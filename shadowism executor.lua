--[[
	SHADOW EXECUTOR TRUE VERSION
	Key: shadow666 → Unlocks Tools
	Discord: https://discord.gg/WtCzRURf
	Features: Script Executor + Tools (ClickTP, Fly, Noclip, Spin) + Discord Tab
	All tools work even when GUI is closed | Respawn-proof
--]]

--// Services
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local mouse = player:GetMouse()
local camera = Workspace.CurrentCamera

--// Config
local KEY = "shadow666"
local DISCORD_LINK = "https://discord.gg/WtCzRURf"
local toolsUnlocked = false

--// Tool States
local Tools = {
	clickTp = false,
	fly = false,
	noclip = false,
	spin = false,
	spinSpeed = 10
}

--// GUI Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ShadowExecutor"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 460, 0, 380)
MainFrame.Position = UDim2.new(0.5, -230, 0.5, -190)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = MainFrame

-- Title Bar
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 44)
Title.BackgroundColor3 = Color3.fromRGB(28, 28, 35)
Title.Text = "Shadow Executor v1.0"
Title.TextColor3 = Color3.fromRGB(230, 230, 230)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 19
Title.TextXAlignment = Enum.TextXAlignment.Center
Title.Parent = MainFrame
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 14)

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 36, 0, 36)
CloseBtn.Position = UDim2.new(1, -44, 0, 4)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 18
CloseBtn.Parent = Title
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 10)

-- Tab Container
local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(0, 120, 1, -44)
TabContainer.Position = UDim2.new(0, 0, 0, 44)
TabContainer.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
TabContainer.Parent = MainFrame

-- Content Area
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -120, 1, -44)
ContentArea.Position = UDim2.new(0, 120, 0, 44)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

--// Tab Buttons
local function createTab(name, posY)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -16, 0, 44)
	btn.Position = UDim2.new(0, 8, 0, posY)
	btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
	btn.Text = name
	btn.TextColor3 = Color3.fromRGB(200, 200, 200)
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 15
	btn.Parent = TabContainer
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
	return btn
end

local ScriptTabBtn = createTab("Script", 10)
local ToolsTabBtn = createTab("Tools (Locked)", 64)
local DiscordTabBtn = createTab("Discord", 118)

--// Content Frames
local ScriptContent = Instance.new("Frame")
ScriptContent.Size = UDim2.new(1, 0, 1, 0)
ScriptContent.BackgroundTransparency = 1
ScriptContent.Visible = true
ScriptContent.Parent = ContentArea

local ToolsContent = Instance.new("ScrollingFrame")
ToolsContent.Size = UDim2.new(1, 0, 1, 0)
ToolsContent.BackgroundTransparency = 1
ToolsContent.ScrollBarThickness = 5
ToolsContent.Visible = false
ToolsContent.Parent = ContentArea

local DiscordContent = Instance.new("Frame")
DiscordContent.Size = UDim2.new(1, 0, 1, 0)
DiscordContent.BackgroundTransparency = 1
DiscordContent.Visible = false
DiscordContent.Parent = ContentArea

--// SCRIPT TAB
local function createLabel(parent, pos, text, size)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0.9, 0, 0, size or 30)
	lbl.Position = pos
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
	lbl.Font = Enum.Font.Gotham
	lbl.TextSize = 15
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = parent
	return lbl
end

local function createTextBox(parent, pos, sizeY, placeholder)
	local box = Instance.new("TextBox")
	box.Size = UDim2.new(0.9, 0, 0, sizeY)
	box.Position = pos
	box.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
	box.PlaceholderText = placeholder
	box.Text = ""
	box.TextColor3 = Color3.fromRGB(200, 255, 200)
	box.Font = Enum.Font.Code
	box.TextSize = 13
	box.MultiLine = true
	box.Parent = parent
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 10)
	return box
end

local function createButton(parent, pos, text, color)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.43, 0, 0, 38)
	btn.Position = pos
	btn.BackgroundColor3 = color
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 14
	btn.Parent = parent
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
	return btn
end

createLabel(ScriptContent, UDim2.new(0.05, 0, 0, 20), "Script:")
local ScriptBox = createTextBox(ScriptContent, UDim2.new(0.05, 0, 0, 55), 140, "Enter Lua script...")
local ExecuteBtn = createButton(ScriptContent, UDim2.new(0.05, 0, 0, 210), "Execute", Color3.fromRGB(0, 170, 0))
local ClearBtn = createButton(ScriptContent, UDim2.new(0.52, 0, 0, 210), "Clear", Color3.fromRGB(80, 80, 80))

--// TOOLS TAB (Locked)
local KeyInputFrame = Instance.new("Frame")
KeyInputFrame.Size = UDim2.new(1, 0, 1, 0)
KeyInputFrame.BackgroundTransparency = 1
KeyInputFrame.Visible = true
KeyInputFrame.Parent = ToolsContent

createLabel(KeyInputFrame, UDim2.new(0.05, 0, 0, 50), "Enter Key to Unlock Tools:")
local KeyBox = createTextBox(KeyInputFrame, UDim2.new(0.05, 0, 0, 90), 40, "shadow666")
local UnlockBtn = createButton(KeyInputFrame, UDim2.new(0.05, 0, 0, 145), "UNLOCK TOOLS", Color3.fromRGB(200, 40, 40))
local KeyStatus = createLabel(KeyInputFrame, UDim2.new(0.05, 0, 0, 195), "", 25)
KeyStatus.TextColor3 = Color3.fromRGB(255, 100, 100)

-- Tool Buttons (Hidden until unlocked)
local ToolButtonsFrame = Instance.new("Frame")
ToolButtonsFrame.Size = UDim2.new(1, 0, 1, 0)
ToolButtonsFrame.BackgroundTransparency = 1
ToolButtonsFrame.Visible = false
ToolButtonsFrame.Parent = ToolsContent

local function createToolBtn(text, color, y)
	return createButton(ToolButtonsFrame, UDim2.new(0.05, 0, 0, y), text, color)
end

local ClickTpBtn = createToolBtn("Click TP: OFF", Color3.fromRGB(60, 140, 255), 20)
local FlyBtn = createToolBtn("Fly: OFF", Color3.fromRGB(80, 200, 80), 70)
local NoclipBtn = createToolBtn("Noclip: OFF", Color3.fromRGB(220, 80, 80), 120)
local SpinBtn = createToolBtn("Spin: OFF", Color3.fromRGB(255, 160, 50), 170)

local SpinSpeedLbl = createLabel(ToolButtonsFrame, UDim2.new(0.05, 0, 0, 220), "Spin Speed: 10", 28)

-- Spin Slider
local SliderBg = Instance.new("Frame")
SliderBg.Size = UDim2.new(0.9, 0, 0, 22)
SliderBg.Position = UDim2.new(0.05, 0, 0, 250)
SliderBg.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
SliderBg.Parent = ToolButtonsFrame
Instance.new("UICorner", SliderBg).CornerRadius = UDim.new(0, 11)

local Fill = Instance.new("Frame")
Fill.Size = UDim2.new(0.1, 0, 1, 0)
Fill.BackgroundColor3 = Color3.fromRGB(255, 160, 50)
Fill.Parent = SliderBg
Instance.new("UICorner", Fill).CornerRadius = UDim.new(0, 11)

local Knob = Instance.new("Frame")
Knob.Size = UDim2.new(0, 26, 0, 26)
Knob.Position = UDim2.new(0.1, -13, 0, -2)
Knob.BackgroundColor3 = Color3.fromRGB(255, 200, 100)
Knob.Parent = SliderBg
Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

--// DISCORD TAB
createLabel(DiscordContent, UDim2.new(0.05, 0, 0, 40), "Join Our Community!", 40)
local LinkBox = createTextBox(DiscordContent, UDim2.new(0.05, 0, 0, 90), 50, "")
LinkBox.Text = "  " .. DISCORD_LINK
LinkBox.TextEditable = false
LinkBox.BackgroundColor3 = Color3.fromRGB(40, 40, 50)

local CopyBtn = createButton(DiscordContent, UDim2.new(0.05, 0, 0, 155), "COPY INVITE", Color3.fromRGB(88, 101, 242))
local CopyStatus = createLabel(DiscordContent, UDim2.new(0.05, 0, 0, 205), "", 25)
CopyStatus.TextColor3 = Color3.fromRGB(100, 255, 100)

-- BLOODY "REAL"
local RealLabel = Instance.new("TextLabel")
RealLabel.Size = UDim2.new(1, 0, 0, 36)
RealLabel.Position = UDim2.new(0, 0, 1, -36)
RealLabel.BackgroundTransparency = 1
RealLabel.Text = "REAL"
RealLabel.TextColor3 = Color3.fromRGB(220, 0, 0)
RealLabel.TextStrokeTransparency = 0.65
RealLabel.TextStrokeColor3 = Color3.fromRGB(120, 0, 0)
RealLabel.Font = Enum.Font.Creepster
RealLabel.TextSize = 34
RealLabel.TextXAlignment = Enum.TextXAlignment.Center
RealLabel.ZIndex = 10
RealLabel.Parent = MainFrame

--// Tab Switching
local function switchTab(tab)
	ScriptContent.Visible = tab == "script"
	ToolsContent.Visible = tab == "tools"
	DiscordContent.Visible = tab == "discord"

	ScriptTabBtn.BackgroundColor3 = tab == "script" and Color3.fromRGB(45, 45, 55) or Color3.fromRGB(35, 35, 45)
	ToolsTabBtn.BackgroundColor3 = (tab == "tools" and Color3.fromRGB(45, 45, 55)) or (toolsUnlocked and Color3.fromRGB(35, 35, 45) or Color3.fromRGB(55, 25, 25))
	DiscordTabBtn.BackgroundColor3 = tab == "discord" and Color3.fromRGB(45, 45, 55) or Color3.fromRGB(35, 35, 45)
end

ScriptTabBtn.MouseButton1Click:Connect(function() switchTab("script") end)
ToolsTabBtn.MouseButton1Click:Connect(function() switchTab("tools") end)
DiscordTabBtn.MouseButton1Click:Connect(function() switchTab("discord") end)

--// Unlock Tools
UnlockBtn.MouseButton1Click:Connect(function()
	if KeyBox.Text == KEY then
		toolsUnlocked = true
		KeyStatus.Text = "Tools Unlocked!"
		KeyStatus.TextColor3 = Color3.fromRGB(100, 255, 100)
		ToolsTabBtn.Text = "Tools"
		KeyInputFrame.Visible = false
		ToolButtonsFrame.Visible = true
	else
		KeyStatus.Text = "Invalid Key!"
		KeyStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
		KeyBox.Text = ""
	end
end)

KeyBox.FocusLost:Connect(function(enter)
	if enter and KeyBox.Text ~= "" then UnlockBtn:Activate() end
end)

--// Tool Toggles
local function toggleTool(btn, tool, onColor, offColor)
	btn.MouseButton1Click:Connect(function()
		Tools[tool] = not Tools[tool]
		btn.Text = btn.Text:gsub("ON", "OFF"):gsub("OFF", "ON")
		btn.BackgroundColor3 = Tools[tool] and onColor or offColor
	end)
end

toggleTool(ClickTpBtn, "clickTp", Color3.fromRGB(80, 200, 80), Color3.fromRGB(60, 140, 255))
toggleTool(FlyBtn, "fly", Color3.fromRGB(100, 255, 100), Color3.fromRGB(80, 200, 80))
toggleTool(NoclipBtn, "noclip", Color3.fromRGB(255, 100, 100), Color3.fromRGB(220, 80, 80))
toggleTool(SpinBtn, "spin", Color3.fromRGB(255, 200, 50), Color3.fromRGB(255, 160, 50))

-- Spin Slider
local sliding = false
SliderBg.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then sliding = true end end)
UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then sliding = false end end)
UserInputService.InputChanged:Connect(function(i)
	if sliding and i.UserInputType == Enum.UserInputType.MouseMovement then
		local rel = math.clamp((i.Position.X - SliderBg.AbsolutePosition.X) / SliderBg.AbsoluteSize.X, 0, 1)
		Fill.Size = UDim2.new(rel, 0, 1, 0)
		Knob.Position = UDim2.new(rel, -13, 0, -2)
		Tools.spinSpeed = math.floor(1 + rel * 99)
		SpinSpeedLbl.Text = "Spin Speed: " .. Tools.spinSpeed
	end
end)

--// Script Execution
ExecuteBtn.MouseButton1Click:Connect(function()
	if ScriptBox.Text == "" then return end
	local success, err = pcall(loadstring, ScriptBox.Text)
	if success then
		spawn(err)
	else
		warn("Script Error: " .. tostring(err))
	end
end)

ClearBtn.MouseButton1Click:Connect(function() ScriptBox.Text = "" end)
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

--// Discord Copy
CopyBtn.MouseButton1Click:Connect(function()
	setclipboard(DISCORD_LINK)
	CopyStatus.Text = "Copied to clipboard!"
	task.wait(2)
	CopyStatus.Text = ""
end)

--// TOOL ENGINE (Persistent)
local bodyGyro, bodyVelocity, spinConn, noclipConn

RunService.Heartbeat:Connect(function()
	if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then return end
	local hrp = player.Character.HumanoidRootPart

	-- Fly
	if Tools.fly then
		if not bodyGyro then
			bodyGyro = Instance.new("BodyGyro")
			bodyGyro.P = 9e4
			bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
			bodyGyro.Parent = hrp
			bodyVelocity = Instance.new("BodyVelocity")
			bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
			bodyVelocity.Parent = hrp
		end
		local move = Vector3.new()
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0,1,0) end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0,1,0) end
		bodyVelocity.Velocity = move.Unit * 50
		bodyGyro.CFrame = camera.CFrame
	else
		if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
		if bodyVelocity then bodyVelocity:Destroy() bodyVelocity = nil end
	end

	-- Spin
	if Tools.spin then
		if not spinConn then
			spinConn = RunService.Heartbeat:Connect(function()
				hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(Tools.spinSpeed), 0)
			end)
		end
	else
		if spinConn then spinConn:Disconnect() spinConn = nil end
	end
end)

-- Click TP
mouse.Button1Down:Connect(function()
	if not Tools.clickTp then return end
	local ray = camera:ScreenPointToRay(mouse.X, mouse.Y)
	local hit, pos = Workspace:FindPartOnRayWithIgnoreList(Ray.new(ray.Origin, ray.Direction * 1000), {player.Character})
	if hit and player.Character then
		local hrp = player.Character:FindFirstChild("HumanoidRootPart")
		if hrp then hrp.CFrame = CFrame.new(pos + Vector3.new(0, 5, 0)) end
	end
end)

-- Noclip on Respawn
player.CharacterAdded:Connect(function(char)
	if Tools.noclip then
		if noclipConn then noclipConn:Disconnect() end
		noclipConn = RunService.Stepped:Connect(function()
			for _, part in char:GetDescendants() do
				if part:IsA("BasePart") then part.CanCollide = false end
			end
		end)
	end
end)

print("Shadow Executor TRUE VERSION Loaded | Key: shadow666")