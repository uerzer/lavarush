--!strict
-- RoundUI.client.lua
-- Ultra-minimal HUD: small timer top-left, brief announcements, share button hidden until tutorial done.
-- Zero clutter.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local RoundEvent = ReplicatedStorage:WaitForChild("RoundEvent") :: RemoteEvent

local old = playerGui:FindFirstChild("RoundGui")
if old then old:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RoundGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

-- Timer: small, top-left corner
local timerLabel = Instance.new("TextLabel")
timerLabel.Name = "TimerLabel"
timerLabel.Size = UDim2.new(0, 120, 0, 24)
timerLabel.Position = UDim2.new(0, 10, 0, 6)
timerLabel.BackgroundTransparency = 0.7
timerLabel.BackgroundColor3 = Color3.new(0, 0, 0)
timerLabel.BorderSizePixel = 0
timerLabel.TextColor3 = Color3.new(1, 1, 1)
timerLabel.TextScaled = true
timerLabel.Font = Enum.Font.GothamBlack
timerLabel.Text = "0:00"
timerLabel.Parent = screenGui

local timerStroke = Instance.new("UIStroke")
timerStroke.Color = Color3.new(0, 0, 0)
timerStroke.Thickness = 2
timerStroke.Parent = timerLabel

-- Announcement: small, top center, brief
local announceLabel = Instance.new("TextLabel")
announceLabel.Name = "AnnounceLabel"
announceLabel.Size = UDim2.new(0, 300, 0, 28)
announceLabel.Position = UDim2.new(0.5, -150, 0.1, -14)
announceLabel.BackgroundTransparency = 0.6
announceLabel.BackgroundColor3 = Color3.new(0, 0, 0)
announceLabel.BorderSizePixel = 0
announceLabel.TextColor3 = Color3.new(1, 0.9, 0.4)
announceLabel.TextScaled = true
announceLabel.Font = Enum.Font.GothamBlack
announceLabel.Text = ""
announceLabel.Visible = false
announceLabel.Parent = screenGui

local announceStroke = Instance.new("UIStroke")
announceStroke.Color = Color3.new(0, 0, 0)
announceStroke.Thickness = 1.5
announceStroke.Parent = announceLabel

-- Share button: hidden until tutorial done, small bottom right
local shareButton = Instance.new("TextButton")
shareButton.Name = "ShareButton"
shareButton.Size = UDim2.new(0, 80, 0, 28)
shareButton.Position = UDim2.new(1, -95, 1, -40)
shareButton.AnchorPoint = Vector2.new(1, 1)
shareButton.BackgroundTransparency = 0.4
shareButton.BackgroundColor3 = Color3.new(1, 0.8, 0)
shareButton.BorderSizePixel = 0
shareButton.TextColor3 = Color3.new(0, 0, 0)
shareButton.TextScaled = true
shareButton.Font = Enum.Font.GothamBold
shareButton.Text = "SHARE"
shareButton.Visible = false
shareButton.Parent = screenGui

local announceConn: RBXScriptConnection?

local function showAnnounce(text: string, duration: number?)
	announceLabel.Text = text
	announceLabel.Visible = true
	if announceConn then announceConn:Disconnect() end
	if duration then
		announceConn = task.delay(duration, function()
			announceLabel.Visible = false
			announceLabel.Text = ""
		end)
	end
end

RoundEvent.OnClientEvent:Connect(function(kind: string, message: string)
	if kind == "ANNOUNCE" then
		showAnnounce(message, 2.5)
	elseif kind == "TIMER" then
		timerLabel.Text = message
	elseif kind == "SHOW_SHARE" then
		shareButton.Visible = true
		showAnnounce("Share", 2.5)
	end
end)

shareButton.MouseButton1Click:Connect(function()
	local success, err = pcall(function()
		local socialService = game:GetService("SocialService")
		if socialService and socialService:CanSendGameInvite() then
			socialService:PromptGameInvite(player)
		end
	end)
	if not success then
		local placeId = tostring(game.GameId)
		setclipboard(placeId)
		showAnnounce("Copied", 2.5)
	end
end)
