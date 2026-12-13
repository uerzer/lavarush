--!strict
-- Lava.server.lua
-- A part named "Lava" in Workspace rises continuously, killing anyone it touches,
-- then resets to its start height once it reaches the top.
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local lava = Workspace:WaitForChild("Lava") :: BasePart

local START_Y = lava.Position.Y
local RISE_AMOUNT = 400 -- studs to rise before resetting
local SPEED = 30 -- studs per second

local connection = RunService.Heartbeat:Connect(function(dt: number)
	lava.Position = lava.Position + Vector3.new(0, SPEED * dt, 0)
	if lava.Position.Y >= START_Y + RISE_AMOUNT then
		lava.Position = Vector3.new(lava.Position.X, START_Y, lava.Position.Z)
	end
end)

lava.Touched:Connect(function(hit: BasePart)
	local character = hit.Parent
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		humanoid.Health = 0
	end
end)
