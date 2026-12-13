--!strict
-- Leaderstats.server.lua
-- Creates Wins and Best leaderstats for every player who joins.
local Players = game:GetService("Players")

local function setupPlayer(player: Player)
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
end

Players.PlayerAdded:Connect(setupPlayer)

-- Handle players already in the server when this script starts (Studio testing).
for _, player in ipairs(Players:GetPlayers()) do
	setupPlayer(player)
end
