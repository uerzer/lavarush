--!strict
-- RoundUI.client.lua
-- Compact HUD: timer top-center, announcements dismissible, share button.
-- No permanent title. No clutter.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GuiService = game:GetService("GuiService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local RoundEvent = ReplicatedStorage:WaitForChild("RoundEvent") :: RemoteEvent

-- Destroy any old HUD from previous sessions (Studio hot-reload safety)
local old = playerGui:FindFirstChild("RoundGui")
if old then old:Destroy() end

-- Main container
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RoundGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Timer: compact, top center
local timerLabel = Instance.new("TextLabel")
timerLabel.Name = "TimerLabel"
timerLabel.Size = UDim2.new(0, 200, 0, 34)
timerLabel.Position = UDim2.new(0.5, -100, 0, 10)
timerLabel.BackgroundTransparency = 0.5
timerLabel.BackgroundColor3 = Color3.new(0, 0, 0)
timerLabel.BorderSizePixel = 0
timerLabel.TextColor3 = Color3.new(1, 1, 1)
timerLabel.TextScaled = true
timerLabel.Font = Enum.Font.GothamBlack
timerLabel.Text = "0:00"
timerLabel.Parent = screenGui

-- Announcement: centered, auto-dismisses
local announceLabel = Instance.new("TextLabel")
announceLabel.Name = "AnnounceLabel"
announceLabel.Size = UDim2.new(0, 500, 0, 44)
announceLabel.Position = UDim2.new(0.5, -250, 0.45, -22)
announceLabel.BackgroundTransparency = 0.3
announceLabel.BackgroundColor3 = Color3.new(0, 0, 0)
announceLabel.BorderSizePixel = 0
announceLabel.TextColor3 = Color3.new(1, 0.9, 0.4)
announceLabel.TextScaled = true
announceLabel.Font = Enum.Font.GothamBlack
announceLabel.Text = ""
announceLabel.Visible = false
announceLabel.Parent = screenGui

-- Share button: top right, small, uses Roblox built-in share
local shareButton = Instance.new("TextButton")
shareButton.Name = "ShareButton"
shareButton.Size = UDim2.new(0, 70, 0, 28)
shareButton.Position = UDim2.new(1, -80, 0, 10)
shareButton.BackgroundTransparency = 0.2
shareButton.BackgroundColor3 = Color3.new(0.2, 0.6, 1)
shareButton.BorderSizePixel = 0
shareButton.TextColor3 = Color3.new(1, 1, 1)
shareButton.TextScaled = true
shareButton.Font = Enum.Font.GothamBold
shareButton.Text = "Share"
shareButton.Visible = false -- show after tutorial
shareButton.Parent = screenGui

-- State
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
		showAnnounce(message, 4)
	elseif kind == "TIMER" then
		timerLabel.Text = message
	elseif kind == "SHOW_SHARE" then
		shareButton.Visible = true
		showAnnounce("Share with friends!", 3)
	end
end)

-- Share: uses Roblox's built-in social share when available
shareButton.MouseButton1Click:Connect(function()
	local success, err = pcall(function()
		-- Try Roblox native share prompt
		local socialService = game:GetService("SocialService")
		if socialService and socialService:CanSendGameInvite() then
			socialService:PromptGameInvite(player)
		end
	end)
	if not success then
		-- Fallback: copy place ID to clipboard
		local placeId = tostring(game.GameId)
		setclipboard(placeId)
		showAnnounce("Game link copied!", 3)
	end
end)
