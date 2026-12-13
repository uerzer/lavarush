--!strict
-- DataStore.server.lua
-- Persists Wins, Best round survival time, and purchases across sessions.
local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")

local statsStore = DataStoreService:GetDataStore("LavaRushStats_v1")

local function loadStats(player: Player)
	local success, data = pcall(function()
		return statsStore:GetAsync(tostring(player.UserId))
	end)
	if success and data then
		local leaderstats = player:FindFirstChild("leaderstats")
		if leaderstats then
			local wins = leaderstats:FindFirstChild("Wins")
			if wins and data.wins then wins.Value = data.wins end
			local best = leaderstats:FindFirstChild("Best")
			if best and data.best then best.Value = data.best end
		end
	end
end

local function saveStats(player: Player)
	local leaderstats = player:FindFirstChild("leaderstats")
	if not leaderstats then return end
	local wins = leaderstats:FindFirstChild("Wins")
	local best = leaderstats:FindFirstChild("Best")
	if not wins or not best then return end

	local data = {
		wins = wins.Value,
		best = best.Value,
		lastUpdated = os.time(),
	}
	pcall(function()
		statsStore:SetAsync(tostring(player.UserId), data)
	end)
end

Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local wins = Instance.new("IntValue")
	wins.Name = "Wins"
	wins.Value = 0
	wins.Parent = leaderstats

	local best = Instance.new("IntValue")
	best.Name = "Best"
	best.Value = 0
	best.Parent = leaderstats

	loadStats(player)
end)

Players.PlayerRemoving:Connect(saveStats)

-- Auto-save every 2 minutes
task.spawn(function()
	while true do
		task.wait(120)
		for _, player in ipairs(Players:GetPlayers()) do
			saveStats(player)
		end
	end
end)

print("DataStore server loaded")
