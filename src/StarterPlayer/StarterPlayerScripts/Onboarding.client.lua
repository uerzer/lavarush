--!strict
-- Onboarding.client.lua
-- 30-second tutorial: move, jump, avoid lava. Shows before first round.
-- Plays once per session, then unlocks the share button.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local RoundEvent = ReplicatedStorage:WaitForChild("RoundEvent") :: RemoteEvent

-- Destroy old onboarding GUI if reloading
local old = playerGui:FindFirstChild("OnboardingGui")
if old then old:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "OnboardingGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.new(0, 0, 0)
bg.BackgroundTransparency = 0.4
bg.BorderSizePixel = 0
bg.Parent = screenGui

local textBox = Instance.new("TextLabel")
textBox.Size = UDim2.new(0, 600, 0, 200)
textBox.Position = UDim2.new(0.5, -300, 0.4, -100)
textBox.BackgroundTransparency = 0.2
textBox.BackgroundColor3 = Color3.new(0, 0, 0)
textBox.BorderSizePixel = 0
textBox.TextColor3 = Color3.new(1, 1, 1)
textBox.TextScaled = true
textBox.Font = Enum.Font.GothamBlack
textBox.Text = ""
textBox.Parent = screenGui

local steps = {
	{ text = "Welcome to Lava Rush", delay = 2 },
	{ text = "Use WASD or the joystick to move.", delay = 3 },
	{ text = "Press Space to jump.", delay = 3 },
	{ text = "Don't touch the red lava — it kills you.", delay = 3 },
	{ text = "Climb higher as the lava rises.", delay = 3 },
	{ text = "Last survivor wins the round.", delay = 3 },
	{ text = "Good luck!", delay = 2 },
}

local stepIndex = 0
local active = true

local function nextStep()
	stepIndex += 1
	if stepIndex > #steps then
		active = false
		screenGui:Destroy()
		-- Tell server tutorial is done, enable share
		RoundEvent:FireServer("TUTORIAL_DONE")
		return
	end
	textBox.Text = steps[stepIndex].text
	task.delay(steps[stepIndex].delay, nextStep)
end

-- Start tutorial
nextStep()

-- If player respawns mid-tutorial, keep showing
player.CharacterAdded:Connect(function()
	if active then
		task.wait(1)
		nextStep()
	end
end)
