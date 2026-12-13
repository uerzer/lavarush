--!strict
-- Consumables.server.lua
-- Handles Roblox Developer Products (consumables): revive, speed boost, extra life.
-- Players buy these during a round; server grants the effect.
local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Developer Product IDs (replace with your own from Roblox Creator Dashboard)
local PRODUCT_IDS = {
	Revive = 0,        -- set in Creator Dashboard
	SpeedBoost = 0,    -- set in Creator Dashboard
	ExtraLife = 0,     -- set in Creator Dashboard
}

local RoundEvent = ReplicatedStorage:WaitForChild("RoundEvent") :: RemoteEvent

local activeSpeedBoosts: { [Player]: number } = {}
local extraLives: { [Player]: number } = {}

-- Process purchase
MarketplaceService.ProcessReceipt = function(receiptInfo)
	local player = Players:GetPlayerByUserId(receiptInfo.PlayerId)
	if not player then return Enum.ProductPurchaseDecision.NotProcessedYet end

	local productId = receiptInfo.ProductId

	if productId == PRODUCT_IDS.Revive then
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.Health <= 0 then
			humanoid.Health = 100
			RoundEvent:FireClient(player, "ANNOUNCE", "Revived!")
		end
		return Enum.ProductPurchaseDecision.PurchaseGranted

	elseif productId == PRODUCT_IDS.SpeedBoost then
		activeSpeedBoosts[player] = 30 -- seconds
		RoundEvent:FireClient(player, "ANNOUNCE", "Speed boost active!")
		task.delay(30, function()
			activeSpeedBoosts[player] = nil
		end)
		return Enum.ProductPurchaseDecision.PurchaseGranted

	elseif productId == PRODUCT_IDS.ExtraLife then
		extraLives[player] = (extraLives[player] or 0) + 1
		RoundEvent:FireClient(player, "ANNOUNCE", "Extra life earned!")
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end

	return Enum.ProductPurchaseDecision.NotProcessedYet
end

-- Apply speed boost to character movement
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		local humanoid = character:WaitForChild("Humanoid")
		local boostEnd = activeSpeedBoosts[player]
		if boostEnd and boostEnd > 0 then
			humanoid.WalkSpeed = 24 -- boosted
		else
			humanoid.WalkSpeed = 16 -- default
		end
	end)
end)

-- Extra life: on death, consume one and respawn at full health
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		local humanoid = character:WaitForChild("Humanoid")
		humanoid.Died:Connect(function()
			local lives = extraLives[player]
			if lives and lives > 0 then
				extraLives[player] = lives - 1
				task.wait(1)
				character:PivotTo(character:GetPivot()) -- respawn at same spot
				humanoid.Health = 100
				RoundEvent:FireClient(player, "ANNOUNCE", "Extra life used!")
			end
		end)
	end)
end)

print("Consumables server loaded")
