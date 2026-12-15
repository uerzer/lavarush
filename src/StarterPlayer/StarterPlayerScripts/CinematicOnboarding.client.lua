--!strict
-- CinematicOnboarding.client.lua
-- Gray-screen overlay with spotlight that highlights tutorial targets.
-- Step-by-step guided demo with camera pans. Player still controls character.
-- Not a cutscene — an interactive spotlight tutorial.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local camera = Workspace.CurrentCamera

local RoundEvent = ReplicatedStorage:WaitForChild("RoundEvent") :: RemoteEvent

-- Destroy old overlay if reloading
local old = playerGui:FindFirstChild("CinematicOnboarding")
if old then old:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CinematicOnboarding"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 100
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

-- Gray overlay (dims everything except spotlight)
local overlay = Instance.new("Frame")
overlay.Name = "Overlay"
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = Color3.new(0, 0, 0)
overlay.BackgroundTransparency = 0.55
overlay.BorderSizePixel = 0
overlay.ZIndex = 10
overlay.Parent = screenGui

-- Spotlight: circular cutout that follows the tutorial target
local spotlight = Instance.new("ImageLabel")
spotlight.Name = "Spotlight"
spotlight.Size = UDim2.new(0, 260, 0, 260)
spotlight.BackgroundTransparency = 1
spotlight.Image = "rbxassetid://5598284397" -- soft circular spotlight mask
spotlight.ImageTransparency = 0
spotlight.ZIndex = 11
spotlight.Visible = false
spotlight.Parent = screenGui

-- Tutorial text inside spotlight
local tutorialText = Instance.new("TextLabel")
tutorialText.Name = "TutorialText"
tutorialText.Size = UDim2.new(0, 500, 0, 120)
tutorialText.Position = UDim2.new(0.5, -250, 0.5, 140)
tutorialText.BackgroundTransparency = 1
tutorialText.TextColor3 = Color3.new(1, 1, 1)
tutorialText.TextScaled = true
tutorialText.Font = Enum.Font.GothamBlack
tutorialText.Text = ""
tutorialText.ZIndex = 12
tutorialText.Visible = false
tutorialText.Parent = screenGui

-- Instruction hint (WASD / Space / etc)
local hintLabel = Instance.new("TextLabel")
hintLabel.Name = "HintLabel"
hintLabel.Size = UDim2.new(0, 400, 0, 40)
hintLabel.Position = UDim2.new(0.5, -200, 0.5, 280)
hintLabel.BackgroundTransparency = 1
hintLabel.TextColor3 = Color3.new(0.9, 0.9, 0.9)
hintLabel.TextScaled = true
hintLabel.Font = Enum.Font.GothamMedium
hintLabel.Text = ""
hintLabel.ZIndex = 12
hintLabel.Visible = false
hintLabel.Parent = screenGui

-- Skip button (top right)
local skipButton = Instance.new("TextButton")
skipButton.Name = "SkipButton"
skipButton.Size = UDim2.new(0, 80, 0, 30)
skipButton.Position = UDim2.new(1, -95, 0, 10)
skipButton.BackgroundTransparency = 0.6
skipButton.BackgroundColor3 = Color3.new(0, 0, 0)
skipButton.BorderSizePixel = 0
skipButton.TextColor3 = Color3.new(1, 1, 1)
skipButton.TextScaled = true
skipButton.Font = Enum.Font.GothamBold
skipButton.Text = "SKIP"
skipButton.ZIndex = 13
skipButton.Visible = false
skipButton.Parent = screenGui

local skipStroke = Instance.new("UIStroke")
skipStroke.Color = Color3.new(1, 1, 1)
skipStroke.Thickness = 1.5
skipStroke.Parent = skipButton

-- Tutorial steps: each highlights a target in the world
-- targetPart: optional BasePart in Workspace to spotlight
-- cameraCFrame: where to move the camera
-- text: what to show
-- hint: control hint to show
local steps = {
	{
		text = "Welcome to Lava Rush",
		hint = "",
		delay = 2,
	},
	{
		text = "Move with WASD or the joystick",
		hint = "W • A • S • D",
		delay = 3,
		targetName = "SpawnLocation",
		cameraOffset = Vector3.new(0, 15, 20),
	},
	{
		text = "Jump with Space",
		hint = "SPACE",
		delay = 3,
		targetName = "SpawnLocation",
		cameraOffset = Vector3.new(0, 15, 20),
	},
	{
		text = "Don't touch the red lava — it kills you",
		hint = "",
		delay = 3,
		targetName = "Lava",
		cameraOffset = Vector3.new(0, 10, 25),
	},
	{
		text = "Touch a green checkpoint to set your respawn",
		hint = "",
		delay = 3,
		targetName = "Checkpoint1",
		cameraOffset = Vector3.new(0, 10, 25),
	},
	{
		text = "Climb higher as the lava rises",
		hint = "",
		delay = 3,
		targetName = "DisappearingPlatforms",
		cameraOffset = Vector3.new(0, 20, 30),
	},
	{
		text = "Last survivor wins the round",
		hint = "",
		delay = 2,
		targetName = "Lava",
		cameraOffset = Vector3.new(0, 30, 40),
	},
	{
		text = "Good luck!",
		hint = "",
		delay = 2,
	},
}

local stepIndex = 0
local active = false
local tweenConn: RBXScriptConnection?
local cameraConn: RBXScriptConnection?

local function findTarget(name: string): BasePart?
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Name == name then
			return obj
		end
	end
	return nil
end

local function setSpotlight(part: BasePart?, offset: Vector3?)
	if not part then
		spotlight.Visible = false
		return
	end
	local screenPos, onScreen = camera:WorldToViewportPoint(part.Position)
	spotlight.Position = UDim2.new(0, screenPos.X - 130, 0, screenPos.Y - 130)
	spotlight.Visible = true

	-- Camera: look at the target from offset
	if offset then
		local targetCFrame = CFrame.lookAt(part.Position + offset, part.Position)
		camera.CFrame = targetCFrame
	end
end

local function showStep(index: number)
	if index > #steps then
		-- Tutorial complete
		active = false
		screenGui:Destroy()
		RoundEvent:FireServer("TUTORIAL_DONE")
		return
	end

	local step = steps[index]
	tutorialText.Text = step.text
	tutorialText.Visible = true
	hintLabel.Text = step.hint
	hintLabel.Visible = step.hint ~= ""
	skipButton.Visible = true

	if step.targetName then
		local target = findTarget(step.targetName)
		setSpotlight(target, step.cameraOffset)
	else
		setSpotlight(nil, nil)
	end

	task.delay(step.delay, function()
		showStep(index + 1)
	end)
end

local function start()
	active = true
	showStep(1)
end

skipButton.MouseButton1Click:Connect(function()
	active = false
	screenGui:Destroy()
	RoundEvent:FireServer("TUTORIAL_DONE")
end)

-- Start automatically when character loads
local function onCharacterAdded()
	if not active then
		task.wait(1)
		start()
	end
end

player.CharacterAdded:Connect(onCharacterAdded)

-- Auto-start if character already loaded
if player.Character then
	task.wait(1)
	start()
end
