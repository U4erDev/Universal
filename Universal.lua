local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local localPlayer = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- ==================== SHARED STATE ====================
_G.U4ER = _G.U4ER or {}
local U4ER = _G.U4ER

U4ER.states = U4ER.states or {
	fly = false,
	infiniteJump = false,
	noclip = false,
	freeCam = false,
	tpWalk = false,
	wallTp = false,
	brutalMode = false,
	playerESP = false,
	infiniteSpeed = false,
	shoflock = false,
}

U4ER.flySpeed = U4ER.flySpeed or 50
U4ER.savedCamCF = U4ER.savedCamCF
U4ER.noclipConn = U4ER.noclipConn
U4ER.flyBodyGyro = U4ER.flyBodyGyro
U4ER.flyBodyVel = U4ER.flyBodyVel
U4ER.espParts = U4ER.espParts or {}
U4ER.targetNames = U4ER.targetNames or {}
U4ER.activeThreads = U4ER.activeThreads or {}

U4ER.getLocalPlayer = function() return localPlayer end
U4ER.getCamera = function() return camera end
U4ER.getCharacter = function()
	return localPlayer.Character
end
U4ER.getRoot = function()
	local char = U4ER.getCharacter()
	return char and char:FindFirstChild("HumanoidRootPart")
end
U4ER.getHumanoid = function()
	local char = U4ER.getCharacter()
	return char and char:FindFirstChildOfClass("Humanoid")
end

-- ==================== SCREEN GUI ====================
if screenGui and screenGui.Destroy then screenGui:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "U4erDevUniversal"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 999
screenGui.Parent = game:GetService("CoreGui")

-- ==================== MINI BUTTON ====================
local miniBtn = Instance.new("TextButton")
miniBtn.Name = "MiniBtn"
miniBtn.Size = UDim2.new(0, 45, 0, 45)
miniBtn.Position = UDim2.new(0, 15, 0.5, -22)
miniBtn.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
miniBtn.BorderSizePixel = 0
miniBtn.Text = "U"
miniBtn.TextColor3 = Color3.fromRGB(0, 255, 150)
miniBtn.TextSize = 22
miniBtn.Font = Enum.Font.GothamBlack
miniBtn.Visible = false
miniBtn.Active = true
miniBtn.Draggable = true
miniBtn.Parent = screenGui

local miniCorner = Instance.new("UICorner")
miniCorner.CornerRadius = UDim.new(1, 0)
miniCorner.Parent = miniBtn

local miniStroke = Instance.new("UIStroke")
miniStroke.Color = Color3.fromRGB(0, 255, 150)
miniStroke.Thickness = 2
miniStroke.Parent = miniBtn

-- ==================== MAIN TAB ====================
local mainTab = Instance.new("Frame")
mainTab.Name = "MainTab"
mainTab.Size = UDim2.new(0.85, 0, 0.85, 0)
mainTab.Position = UDim2.new(0.075, 0, 0.075, 0)
mainTab.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
mainTab.BorderSizePixel = 0
mainTab.Active = true
mainTab.Draggable = true
mainTab.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 16)
mainCorner.Parent = mainTab

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(0, 255, 150)
mainStroke.Thickness = 2
mainStroke.Parent = mainTab

-- ==================== HEADER ====================
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 60)
header.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
header.BorderSizePixel = 0
header.Parent = mainTab

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 16, 0)
headerCorner.Parent = header

local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(1, -80, 1, 0)
titleText.Position = UDim2.new(0, 15, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "U4erDev Universal"
titleText.TextColor3 = Color3.fromRGB(0, 255, 150)
titleText.TextSize = 24
titleText.Font = Enum.Font.GothamBlack
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseBtn"
closeBtn.Size = UDim2.new(0, 40, 0, 40)
closeBtn.Position = UDim2.new(1, -50, 0.5, -20)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 20
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = header

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeBtn

-- ==================== SCROLLING FRAME ====================
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Name = "ScrollFrame"
scrollFrame.Size = UDim2.new(1, -20, 1, -80)
scrollFrame.Position = UDim2.new(0, 10, 0, 70)
scrollFrame.BackgroundTransparency = 1
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 6
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 255, 150)
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
scrollFrame.Parent = mainTab

local layoutList = Instance.new("UIListLayout")
layoutList.Padding = UDim.new(0, 10)
layoutList.SortOrder = Enum.SortOrder.LayoutOrder
layoutList.Parent = scrollFrame

-- ==================== CARD FACTORY ====================
U4ER.createCard = function(name, order, height)
	height = height or 70
	local card = Instance.new("Frame")
	card.Name = name .. "Card"
	card.Size = UDim2.new(1, -10, 0, height)
	card.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	card.BorderSizePixel = 0
	card.LayoutOrder = order
	card.Parent = scrollFrame

	local cardCorner = Instance.new("UICorner")
	cardCorner.CornerRadius = UDim.new(0, 10)
	cardCorner.Parent = card

	local cardStroke = Instance.new("UIStroke")
	cardStroke.Color = Color3.fromRGB(40, 40, 40)
	cardStroke.Thickness = 1
	cardStroke.Parent = card

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.6, 0, 1, 0)
	label.Position = UDim2.new(0, 15, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = name
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextSize = 18
	label.Font = Enum.Font.GothamBold
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = card

	local toggleBtn = Instance.new("TextButton")
	toggleBtn.Name = "ToggleBtn"
	toggleBtn.Size = UDim2.new(0, 100, 0, 40)
	toggleBtn.Position = UDim2.new(1, -115, 0.5, -20)
	toggleBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
	toggleBtn.BorderSizePixel = 0
	toggleBtn.Text = "OFF"
	toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	toggleBtn.TextSize = 14
	toggleBtn.Font = Enum.Font.GothamBold
	toggleBtn.Parent = card

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 8)
	btnCorner.Parent = toggleBtn

	return card, toggleBtn
end

U4ER.scrollFrame = scrollFrame
U4ER.mainTab = mainTab

-- ==================== CLOSE & OPEN ====================
closeBtn.MouseButton1Click:Connect(function()
	mainTab.Visible = false
	miniBtn.Visible = true
end)

miniBtn.MouseButton1Click:Connect(function()
	mainTab.Visible = true
	miniBtn.Visible = false
end)
local U4ER = _G.U4ER
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

local states = U4ER.states

-- ==================== FLY ====================
local flyCard, flyBtn = U4ER.createCard("FLY", 1)

local flyControls = Instance.new("Frame")
flyControls.Name = "FlyControls"
flyControls.Size = UDim2.new(1, -10, 0, 120)
flyControls.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
flyControls.BorderSizePixel = 0
flyControls.LayoutOrder = 2
flyControls.Visible = false
flyControls.Parent = U4ER.scrollFrame

local flyCtrlCorner = Instance.new("UICorner")
flyCtrlCorner.CornerRadius = UDim.new(0, 10)
flyCtrlCorner.Parent = flyControls

local flyCtrlStroke = Instance.new("UIStroke")
flyCtrlStroke.Color = Color3.fromRGB(0, 255, 150)
flyCtrlStroke.Thickness = 1
flyCtrlStroke.Parent = flyControls

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, 0, 0, 30)
speedLabel.Position = UDim2.new(0, 0, 0, 10)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Speed: " .. U4ER.flySpeed
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.TextSize = 16
speedLabel.Font = Enum.Font.GothamBold
speedLabel.Parent = flyControls

local minusBtn = Instance.new("TextButton")
minusBtn.Size = UDim2.new(0.3, -10, 0, 35)
minusBtn.Position = UDim2.new(0, 10, 0, 45)
minusBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
minusBtn.BorderSizePixel = 0
minusBtn.Text = "- SPEED"
minusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minusBtn.TextSize = 14
minusBtn.Font = Enum.Font.GothamBold
minusBtn.Parent = flyControls

local minusCorner = Instance.new("UICorner")
minusCorner.CornerRadius = UDim.new(0, 8)
minusCorner.Parent = minusBtn

local plusBtn = Instance.new("TextButton")
plusBtn.Size = UDim2.new(0.3, -10, 0, 35)
plusBtn.Position = UDim2.new(0.35, 0, 0, 45)
plusBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)
plusBtn.BorderSizePixel = 0
plusBtn.Text = "+ SPEED"
plusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
plusBtn.TextSize = 14
plusBtn.Font = Enum.Font.GothamBold
plusBtn.Parent = flyControls

local plusCorner = Instance.new("UICorner")
plusCorner.CornerRadius = UDim.new(0, 8)
plusCorner.Parent = plusBtn

local closeFlyBtn = Instance.new("TextButton")
closeFlyBtn.Size = UDim2.new(0.25, -10, 0, 35)
closeFlyBtn.Position = UDim2.new(0.7, 0, 0, 45)
closeFlyBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
closeFlyBtn.BorderSizePixel = 0
closeFlyBtn.Text = "X CLOSE"
closeFlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeFlyBtn.TextSize = 12
closeFlyBtn.Font = Enum.Font.GothamBold
closeFlyBtn.Parent = flyControls

local closeFlyCorner = Instance.new("UICorner")
closeFlyCorner.CornerRadius = UDim.new(0, 8)
closeFlyCorner.Parent = closeFlyBtn

local function startFly()
	local char = U4ER.getCharacter()
	local root = U4ER.getRoot()
	if not char or not root then return end

	U4ER.flyBodyGyro = Instance.new("BodyGyro")
	U4ER.flyBodyGyro.P = 9e4
	U4ER.flyBodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
	U4ER.flyBodyGyro.CFrame = root.CFrame
	U4ER.flyBodyGyro.Parent = root

	U4ER.flyBodyVel = Instance.new("BodyVelocity")
	U4ER.flyBodyVel.Velocity = Vector3.zero
	U4ER.flyBodyVel.MaxForce = Vector3.new(9e9, 9e9, 9e9)
	U4ER.flyBodyVel.Parent = root

	states.fly = true
	flyBtn.Text = "ON"
	flyBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)
	flyControls.Visible = true
end

local function stopFly()
	states.fly = false
	flyBtn.Text = "OFF"
	flyBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
	flyControls.Visible = false

	if U4ER.flyBodyGyro then
		U4ER.flyBodyGyro:Destroy()
		U4ER.flyBodyGyro = nil
	end
	if U4ER.flyBodyVel then
		U4ER.flyBodyVel:Destroy()
		U4ER.flyBodyVel = nil
	end
end

flyBtn.MouseButton1Click:Connect(function()
	if states.fly then
		stopFly()
	else
		startFly()
	end
end)

closeFlyBtn.MouseButton1Click:Connect(function()
	stopFly()
end)

minusBtn.MouseButton1Click:Connect(function()
	U4ER.flySpeed = math.max(10, U4ER.flySpeed - 10)
	speedLabel.Text = "Speed: " .. U4ER.flySpeed
end)

plusBtn.MouseButton1Click:Connect(function()
	U4ER.flySpeed = math.min(500, U4ER.flySpeed + 10)
	speedLabel.Text = "Speed: " .. U4ER.flySpeed
end)

-- Fly movement loop
RunService.Heartbeat:Connect(function()
	if not states.fly then return end

	local root = U4ER.getRoot()
	if not root then
		stopFly()
		return
	end

	local cam = U4ER.getCamera()
	local moveDir = Vector3.zero

	if UserInputService:IsKeyDown(Enum.KeyCode.W) then
		moveDir = moveDir + cam.LookVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.S) then
		moveDir = moveDir - cam.LookVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.A) then
		moveDir = moveDir - cam.RightVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.D) then
		moveDir = moveDir + cam.RightVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
		moveDir = moveDir + Vector3.new(0, 1, 0)
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
		moveDir = moveDir - Vector3.new(0, 1, 0)
	end

	if U4ER.flyBodyVel then
		U4ER.flyBodyVel.Velocity = moveDir * U4ER.flySpeed
	end
	if U4ER.flyBodyGyro then
		U4ER.flyBodyGyro.CFrame = cam.CFrame
	end
end)

-- ==================== INFINITE JUMP ====================
local infJumpCard, infJumpBtn = U4ER.createCard("INFINITE JUMP", 3)

infJumpBtn.MouseButton1Click:Connect(function()
	states.infiniteJump = not states.infiniteJump
	if states.infiniteJump then
		infJumpBtn.Text = "ON"
		infJumpBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)
	else
		infJumpBtn.Text = "OFF"
		infJumpBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
	end
end)

local function infJumpLoop()
	if not states.infiniteJump then return end
	local hum = U4ER.getHumanoid()
	if hum and hum:GetState() == Enum.HumanoidStateType.Freefall then
		hum:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end

-- ==================== NOCLIP ====================
local noclipCard, noclipBtn = U4ER.createCard("NO CLIP", 4)

noclipBtn.MouseButton1Click:Connect(function()
	states.noclip = not states.noclip
	if states.noclip then
		noclipBtn.Text = "ON"
		noclipBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)

		if U4ER.noclipConn then U4ER.noclipConn:Disconnect() end
		U4ER.noclipConn = RunService.Stepped:Connect(function()
			local char = U4ER.getCharacter()
			if not char then return end
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
				end
			end
		end)
	else
		noclipBtn.Text = "OFF"
		noclipBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)

		if U4ER.noclipConn then
			U4ER.noclipConn:Disconnect()
			U4ER.noclipConn = nil
		end

		local char = U4ER.getCharacter()
		if char then
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = true
				end
			end
		end
	end
end)

-- ==================== FREE CAM ====================
local freeCamCard, freeCamBtn = U4ER.createCard("FREE CAM", 5)

freeCamBtn.MouseButton1Click:Connect(function()
	states.freeCam = not states.freeCam
	if states.freeCam then
		freeCamBtn.Text = "ON"
		freeCamBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)
		U4ER.savedCamCF = U4ER.getCamera().CFrame
	else
		freeCamBtn.Text = "OFF"
		freeCamBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
		if U4ER.savedCamCF then
			U4ER.getCamera().CFrame = U4ER.savedCamCF
		end
	end
end)

RunService.RenderStepped:Connect(function()
	if not states.freeCam then return end

	local cam = U4ER.getCamera()
	local moveDir = Vector3.zero

	if UserInputService:IsKeyDown(Enum.KeyCode.W) then
		moveDir = moveDir + cam.LookVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.S) then
		moveDir = moveDir - cam.LookVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.A) then
		moveDir = moveDir - cam.RightVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.D) then
		moveDir = moveDir + cam.RightVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
		moveDir = moveDir + Vector3.new(0, 1, 0)
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
		moveDir = moveDir - Vector3.new(0, 1, 0)
	end

	cam.CFrame = cam.CFrame + moveDir * 2
end)

-- ==================== TP WALK ====================
local tpWalkCard, tpWalkBtn = U4ER.createCard("TP WALK", 6)

tpWalkBtn.MouseButton1Click:Connect(function()
	states.tpWalk = not states.tpWalk
	if states.tpWalk then
		tpWalkBtn.Text = "ON"
		tpWalkBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)
	else
		tpWalkBtn.Text = "OFF"
		tpWalkBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
	end
end)

-- ==================== WALL TP ====================
local wallTpCard, wallTpBtn = U4ER.createCard("WALL TP", 7)

wallTpBtn.MouseButton1Click:Connect(function()
	states.wallTp = not states.wallTp
	if states.wallTp then
		wallTpBtn.Text = "ON"
		wallTpBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)
	else
		wallTpBtn.Text = "OFF"
		wallTpBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
	end
end)

-- ==================== SHOFLOCK ====================
local shoflockCard, shoflockBtn = U4ER.createCard("SHOFLOCK", 8)

shoflockBtn.MouseButton1Click:Connect(function()
	states.shoflock = not states.shoflock
	if states.shoflock then
		shoflockBtn.Text = "ON"
		shoflockBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)
	else
		shoflockBtn.Text = "OFF"
		shoflockBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
	end
end)

-- ==================== INFINITE SPEED ====================
local infSpeedCard, infSpeedBtn = U4ER.createCard("INFINITE SPEED", 9)

infSpeedBtn.MouseButton1Click:Connect(function()
	states.infiniteSpeed = not states.infiniteSpeed
	if states.infiniteSpeed then
		infSpeedBtn.Text = "ON"
		infSpeedBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)
		local hum = U4ER.getHumanoid()
		if hum then
			hum.WalkSpeed = 500
		end
	else
		infSpeedBtn.Text = "OFF"
		infSpeedBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
		local hum = U4ER.getHumanoid()
		if hum then
			hum.WalkSpeed = 16
		end
	end
end)

-- ==================== HEARTBEAT LOOPS ====================
RunService.Heartbeat:Connect(function()
	-- Infinite Jump
	if states.infiniteJump then
		infJumpLoop()
	end

	-- TP Walk
	if states.tpWalk then
		local root = U4ER.getRoot()
		local cam = U4ER.getCamera()
		if root then
			local ray = workspace:Raycast(root.Position, cam.LookVector * 10, nil)
			if ray then
				root.CFrame = CFrame.new(ray.Position + cam.LookVector * 2)
			end
		end
	end

	-- Wall TP
	if states.wallTp then
		local root = U4ER.getRoot()
		if root then
			local velocity = root.AssemblyLinearVelocity
			if velocity.Magnitude > 5 then
				local newPos = root.Position + velocity * 0.1
				local ray = workspace:Raycast(root.Position, velocity.Unit * 5, nil)
				if ray then
					root.CFrame = CFrame.new(newPos)
				end
			end
		end
	end

	-- Shoflock (lock camera to nearest player)
	if states.shoflock then
		local players = Players:GetPlayers()
		local root = U4ER.getRoot()
		if root then
			local closest = nil
			local closestDist = math.huge
			for _, p in ipairs(players) do
				if p ~= U4ER.getLocalPlayer() and p.Character then
					local pRoot = p.Character:FindFirstChild("HumanoidRootPart")
					if pRoot then
						local dist = (pRoot.Position - root.Position).Magnitude
						if dist < closestDist then
							closestDist = dist
							closest = pRoot
						end
					end
				end
			end
			if closest then
				U4ER.getCamera().CFrame = CFrame.new(U4ER.getCamera().CFrame.Position, closest.Position)
			end
		end
	end

	-- Infinite Speed maintain
	if states.infiniteSpeed then
		local hum = U4ER.getHumanoid()
		if hum then
			hum.WalkSpeed = 500
		end
	end
end)
local U4ER = _G.U4ER
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local states = U4ER.states
local localPlayer = U4ER.getLocalPlayer()

-- ==================== CONSTANTS ====================
local DAMAGE_INTERVAL = 0.5
local DAMAGE_PER_TICK = 25
local VOID_Y_POSITION = -500
local MIN_NAME_LENGTH = 3

-- ==================== BRUTAL VOID MODE ====================
local brutalCard, brutalBtn = U4ER.createCard("BRUTAL VOID MODE", 13, 130)

local brutalInput = Instance.new("TextBox")
brutalInput.Size = UDim2.new(1, -140, 0, 35)
brutalInput.Position = UDim2.new(0, 15, 0, 17)
brutalInput.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
brutalInput.BorderSizePixel = 0
brutalInput.Text = ""
brutalInput.PlaceholderText = "nama player (pisahkan koma)..."
brutalInput.TextColor3 = Color3.fromRGB(255, 255, 255)
brutalInput.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
brutalInput.TextSize = 14
brutalInput.Font = Enum.Font.Gotham
brutalInput.ClearTextOnFocus = false
brutalInput.Parent = brutalCard

local brutalInputCorner = Instance.new("UICorner")
brutalInputCorner.CornerRadius = UDim.new(0, 8)
brutalInputCorner.Parent = brutalInput

brutalInput:GetPropertyChangedSignal("Text"):Connect(function()
	U4ER.targetNames = {}
	local txt = brutalInput.Text

	if #txt >= MIN_NAME_LENGTH then
		for name in string.gmatch(txt, "[^,%s]+") do
			if #name >= MIN_NAME_LENGTH then
				U4ER.targetNames[string.lower(name)] = true
			end
		end
	end
end)

local function isPlayerTargeted(playerName)
	local lower = string.lower(playerName)

	if U4ER.targetNames[lower] then
		return true
	end

	for targetName in pairs(U4ER.targetNames) do
		if string.find(lower, targetName, 1, true) then
			return true
		end
	end

	return false
end

local function brutalizeAndVoid(targetPlayer)
	if U4ER.activeThreads[targetPlayer] then
		task.cancel(U4ER.activeThreads[targetPlayer])
	end

	U4ER.activeThreads[targetPlayer] = task.spawn(function()
		while states.brutalMode do
			local character = targetPlayer.Character
			if not character then break end

			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if not humanoid or humanoid.Health <= 0 then break end

			humanoid:TakeDamage(DAMAGE_PER_TICK)
			task.wait(DAMAGE_INTERVAL)
		end

		if states.brutalMode then
			task.wait(0.1)

			local deadChar = targetPlayer.Character
			if deadChar and deadChar.PrimaryPart then
				deadChar:SetPrimaryPartCFrame(CFrame.new(0, VOID_Y_POSITION, 0))

				local explosion = Instance.new("Explosion")
				explosion.Position = Vector3.new(0, VOID_Y_POSITION, 0)
				explosion.BlastRadius = 15
				explosion.Parent = workspace

				local humanoid = deadChar:FindFirstChildOfClass("Humanoid")
				if humanoid then
					humanoid.Health = 0
				end
			end
		end
	end)
end

local function updateBrutalTargets()
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= localPlayer then
			if states.brutalMode and isPlayerTargeted(player.Name) then
				brutalizeAndVoid(player)
			else
				if U4ER.activeThreads[player] then
					task.cancel(U4ER.activeThreads[player])
					U4ER.activeThreads[player] = nil
				end
			end
		end
	end
end

brutalBtn.MouseButton1Click:Connect(function()
	states.brutalMode = not states.brutalMode
	if states.brutalMode then
		brutalBtn.Text = "ON"
		brutalBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)
	else
		brutalBtn.Text = "OFF"
		brutalBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
	end
	updateBrutalTargets()
end)

Players.PlayerAdded:Connect(function(player)
	if player ~= localPlayer then
		player.CharacterAdded:Connect(function()
			if states.brutalMode and isPlayerTargeted(player.Name) then
				task.wait(1)
				brutalizeAndVoid(player)
			end
		end)
	end
end)

Players.PlayerRemoving:Connect(function(player)
	if U4ER.activeThreads[player] then
		task.cancel(U4ER.activeThreads[player])
		U4ER.activeThreads[player] = nil
	end
end)

-- ==================== PLAYER ESP ====================
local espCard, espBtn = U4ER.createCard("PLAYER ESP", 10)

local function clearESP()
	for _, obj in pairs(U4ER.espParts) do
		if obj and typeof(obj) == "Instance" and obj.Parent then
			obj:Destroy()
		end
	end
	U4ER.espParts = {}
end

local function createESP(player)
	if player == localPlayer then return end

	local char = player.Character
	if not char then return end

	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	-- Clear old ESP for this player
	if U4ER.espParts[player] then
		U4ER.espParts[player]:Destroy()
	end
	if U4ER.espParts[player .. "_bb"] then
		U4ER.espParts[player .. "_bb"]:Destroy()
	end

	local highlight = Instance.new("Highlight")
	highlight.FillColor = Color3.fromRGB(100, 200, 255)
	highlight.OutlineColor = Color3.fromRGB(50, 150, 200)
	highlight.FillTransparency = 0.5
	highlight.OutlineTransparency = 0
	highlight.Adornee = char
	highlight.Parent = game:GetService("CoreGui")
	espParts[player] = highlight

	local billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.new(0, 100, 0, 30)
	billboard.StudsOffset = Vector3.new(0, 3, 0)
	billboard.AlwaysOnTop = true
	billboard.Adornee = root
	billboard.Parent = root
	U4ER.espParts[player .. "_bb"] = billboard

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.new(1, 0, 1, 0)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Text = player.Name
	nameLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
	nameLabel.TextSize = 16
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.TextStrokeTransparency = 0.5
	nameLabel.Parent = billboard
	U4ER.espParts[player .. "_label"] = nameLabel
end

espBtn.MouseButton1Click:Connect(function()
	states.playerESP = not states.playerESP
	if states.playerESP then
		espBtn.Text = "ON"
		espBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)

		for _, player in ipairs(Players:GetPlayers()) do
			createESP(player)
		end
	else
		espBtn.Text = "OFF"
		espBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
		clearESP()
	end
end)

Players.PlayerAdded:Connect(function(player)
	if states.playerESP then
 local U4ER = _G.U4ER
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local states = U4ER.states
local localPlayer = U4ER.getLocalPlayer()

-- ==================== PLAYER ESP ====================
local espCard, espBtn = U4ER.createCard("PLAYER ESP", 10)

local function clearESP()
	for key, obj in pairs(U4ER.espParts) do
		if obj and typeof(obj) == "Instance" and obj.Parent then
			obj:Destroy()
		end
	end
	U4ER.espParts = {}
end

local function createESP(player)
	if player == localPlayer then return end

	local char = player.Character
	if not char then return end

	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	if U4ER.espParts[player] and U4ER.espParts[player].Parent then
		U4ER.espParts[player]:Destroy()
	end
	if U4ER.espParts[player .. "_bb"] and U4ER.espParts[player .. "_bb"].Parent then
		U4ER.espParts[player .. "_bb"]:Destroy()
	end

	local highlight = Instance.new("Highlight")
	highlight.FillColor = Color3.fromRGB(100, 200, 255)
	highlight.OutlineColor = Color3.fromRGB(50, 150, 200)
	highlight.FillTransparency = 0.5
	highlight.OutlineTransparency = 0
	highlight.Adornee = char
	highlight.Parent = game:GetService("CoreGui")
	U4ER.espParts[player] = highlight

	local billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.new(0, 100, 0, 30)
	billboard.StudsOffset = Vector3.new(0, 3, 0)
	billboard.AlwaysOnTop = true
	billboard.Adornee = root
	billboard.Parent = root
	U4ER.espParts[player .. "_bb"] = billboard

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.new(1, 0, 1, 0)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Text = player.Name
	nameLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
	nameLabel.TextSize = 16
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.TextStrokeTransparency = 0.5
	nameLabel.Parent = billboard
	U4ER.espParts[player .. "_label"] = nameLabel
end

espBtn.MouseButton1Click:Connect(function()
	states.playerESP = not states.playerESP
	if states.playerESP then
		espBtn.Text = "ON"
		espBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 80)

		for _, player in ipairs(Players:GetPlayers()) do
			createESP(player)
		end
	else
		espBtn.Text = "OFF"
		espBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
		clearESP()
	end
end)

Players.PlayerAdded:Connect(function(player)
	if player ~= localPlayer then
		player.CharacterAdded:Connect(function()
			if states.playerESP then
				task.wait(1)
				createESP(player)
			end
		end)
	end
end)

-- Re-apply on local respawn
localPlayer.CharacterAdded:Connect(function()
	task.wait(1)
	if states.playerESP then
		for _, player in ipairs(Players:GetPlayers()) do
			createESP(player)
		end
	end
	if states.infiniteSpeed then
		local hum = U4ER.getHumanoid()
		if hum then
			hum.WalkSpeed = 500
		end
	end
end)

-- ==================== REJOIN ====================
local rejoinCard, rejoinBtn = U4ER.createCard("REJOIN", 11)

rejoinBtn.MouseButton1Click:Connect(function()
	local ts = game:GetService("TeleportService")
	ts:Teleport(game.PlaceId, localPlayer)
end)

-- ==================== TELEPORT TO PLAYER ====================
local tpCard, tpBtn = U4ER.createCard("TELEPORT TO PLAYER", 12)

tpBtn.MouseButton1Click:Connect(function()
	local root = U4ER.getRoot()
	if not root then return end

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= localPlayer and player.Character then
			local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
			if targetRoot then
				root.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 5)
				break
			end
		end
	end
end)

print("[U4erDev] Part 4 loaded — ESP + Rejoin + Teleport ready.")
