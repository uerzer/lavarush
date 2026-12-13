--!strict
-- Checkpoints.server.lua
-- Touch any part inside Workspace.Checkpoints to set your respawn point.
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local checkpointsFolder = Workspace:WaitForChild("Checkpoints") :: Folder

local lastCheckpoint: { [Player]: Vector3 } = {}

for _, cp in ipairs(checkpointsFolder:GetChildren()) do
	if cp:IsA("BasePart") then
		cp.Touched:Connect(function(hit: BasePart)
			local character = hit.Parent
			local player = Players:GetPlayerFromCharacter(character)
			if player and character:FindFirstChildOfClass("Humanoid") then
				lastCheckpoint[player] = cp.Position + Vector3.new(0, 3, 0)
			end
		end)
	end
end

Players.PlayerAdded:Connect(function(player: Player)
	player.CharacterAdded:Connect(function(character: Model)
		local humanoid = character:WaitForChild("Humanoid")
		humanoid.Died:Connect(function()
			task.wait(2)
			local pos = lastCheckpoint[player]
				or (Workspace:FindFirstChild("SpawnLocation") :: BasePart).Position
				+ Vector3.new(0, 3, 0)
			character:PivotTo(CFrame.new(pos))
		end)
	end)
end)

Players.PlayerRemoving:Connect(function(player: Player)
	lastCheckpoint[player] = nil
end)
