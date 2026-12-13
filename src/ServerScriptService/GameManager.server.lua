--!strict
-- GameManager.server.lua
-- Runs the round loop: intermission -> 90s round -> award wins to survivors -> repeat.
-- Fires RoundEvent to clients so the UI can show announcements and a timer.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RoundEvent = ReplicatedStorage:WaitForChild("RoundEvent") :: RemoteEvent

local tutorialDone: { [Player]: boolean } = {}

local ROUND_TIME = 90 -- seconds
local INTERMISSION = 5 -- seconds between rounds

local roundActive = false
local roundTimer = 0
local survivors: { Player } = {}

local function announce(text: string)
	RoundEvent:FireAllClients("ANNOUNCE", text)
end

local function setTimer(text: string)
	RoundEvent:FireAllClients("TIMER", text)
end

local function getAliveSurvivors(): { Player }
	local alive: { Player } = {}
	for _, player in ipairs(Players:GetPlayers()) do
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.Health > 0 then
			table.insert(alive, player)
		end
	end
	return alive
end

local function awardWins(players: { Player })
	for _, player in ipairs(players) do
		local leaderstats = player:FindFirstChild("leaderstats")
		if leaderstats then
			local wins = leaderstats:FindFirstChild("Wins")
			if wins then
				wins.Value += 1
			end
		end
	end
end

local function endRound()
	roundActive = false
	awardWins(survivors)
	announce("Round over! Survivors: " .. #survivors)
	task.wait(INTERMISSION)
	startRound()
end

local function startRound()
	roundActive = true
	roundTimer = ROUND_TIME
	survivors = getAliveSurvivors()

	-- Wait for all players to finish tutorial before starting
	repeat
		announce("Waiting for players to finish tutorial...")
		task.wait(1)
	until #getAliveSurvivors() == 0 or #survivors == #getAliveSurvivors()

	announce("Round starting! Climb before the lava rises!")
	task.wait(2)
	announce("GO!")

	while roundActive and roundTimer > 0 do
		setTimer(string.format("Time: %ds", roundTimer))
		task.wait(1)
		roundTimer -= 1
		survivors = getAliveSurvivors()
		if #survivors <= 1 then
			break
		end
	end

	if roundActive then
		endRound()
	end
end

-- Handle tutorial completion from client
RoundEvent.OnServerEvent:Connect(function(player: Player, message: string)
	if message == "TUTORIAL_DONE" then
		tutorialDone[player] = true
		RoundEvent:FireClient(player, "SHOW_SHARE", "")
	end
end)

-- Remove players who leave mid-round so they don't block the "last survivor" check.
Players.PlayerRemoving:Connect(function(player: Player)
	for i, p in ipairs(survivors) do
		if p == player then
			table.remove(survivors, i)
			break
		end
	end
end)

task.spawn(startRound)
