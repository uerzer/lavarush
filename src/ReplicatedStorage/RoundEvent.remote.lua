--!strict
-- RoundEvent.remote.lua
-- Creates the RemoteEvent used by GameManager to talk to clients (timer + announcements).
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local event = Instance.new("RemoteEvent")
event.Name = "RoundEvent"
event.Parent = ReplicatedStorage
