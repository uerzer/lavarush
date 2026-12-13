--!strict
-- DisappearingPlatforms.server.lua
-- Any part inside Workspace.DisappearingPlatforms vanishes for a few seconds after
-- being touched, then respawns. Great for panic-inducing parkour.
local Workspace = game:GetService("Workspace")

local platformsFolder = Workspace:WaitForChild("DisappearingPlatforms") :: Folder

local VANISH_DELAY = 1.5 -- seconds after touch before disappearing
local RESPAWN_DELAY = 6 -- seconds before the platform returns

for _, platform in ipairs(platformsFolder:GetChildren()) do
	if platform:IsA("BasePart") then
		local originalCFrame = platform.CFrame
		local originalTransparency = platform.Transparency
		local originalCanCollide = platform.CanCollide

		platform.Touched:Connect(function()
			if not platform.CanCollide then
				return -- already vanishing
			end
			platform.CanCollide = false
			platform.Transparency = 0.6
			task.delay(VANISH_DELAY, function()
				platform.CanCollide = false
				platform.Transparency = 1
			end)
			task.delay(VANISH_DELAY + RESPAWN_DELAY, function()
				platform.CFrame = originalCFrame
				platform.Transparency = originalTransparency
				platform.CanCollide = originalCanCollide
			end)
		end)
	end
end
