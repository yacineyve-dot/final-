local SaveManager = {}
local Players = game:GetService("Players")

local ProfileService = require(script.Parent.ProfileService)

local saveInterval = 300 -- 5 minutes
local playerProfiles = {}

function SaveManager:Init()
	task.spawn(function()
		self:StartAutoSave()
	end)
	
	Players.PlayerRemoving:Connect(function(player)
		self:OnPlayerLeaving(player)
	end)
end

function SaveManager:StartAutoSave()
	while true do
		task.wait(saveInterval)
		self:SaveAllProfiles()
	end
end

function SaveManager:SetProfile(userId, profile)
	playerProfiles[userId] = profile
end

function SaveManager:SaveAllProfiles()
	for _, player in pairs(Players:GetPlayers()) do
		local profile = playerProfiles[player.UserId]
		if profile then
			ProfileService:SaveProfile(player.UserId, profile)
		end
	end
end

function SaveManager:OnPlayerLeaving(player)
	local profile = playerProfiles[player.UserId]
	if profile then
		ProfileService:SaveProfile(player.UserId, profile)
		ProfileService:ReleaseProfile(player.UserId)
		playerProfiles[player.UserId] = nil
	end
end

function SaveManager:ForceSync(userId)
	local player = Players:GetPlayerByUserId(userId)
	if player then
		local profile = playerProfiles[userId]
		if profile then
			ProfileService:SaveProfile(userId, profile)
		end
	end
end

return SaveManager
