local ProfileService = {}
local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local PlayerDataSchema = require(ReplicatedStorage.Shared.PlayerDataSchema)

local profiles = {}

function ProfileService:Init()
	self.dataStore = DataStoreService:GetDataStore("PlayerProfiles_v1")
end

function ProfileService:GetProfile(userId)
	if profiles[userId] then
		return profiles[userId]
	end
	
	local success, data = pcall(function()
		return self.dataStore:GetAsync("profile_" .. userId)
	end)
	
	if success then
		if not data then
			data = PlayerDataSchema:GetDefault()
		else
			data = PlayerDataSchema:Validate(data)
		end
		
		profiles[userId] = data
		return data
	else
		warn("Failed to load profile for " .. userId)
		return PlayerDataSchema:GetDefault()
	end
end

function ProfileService:SaveProfile(userId, data)
	if not data then return end
	
	local success, err = pcall(function()
		self.dataStore:SetAsync("profile_" .. userId, data)
	end)
	
	if success then
		profiles[userId] = data
	else
		warn("Failed to save profile for " .. userId .. ": " .. err)
	end
end

function ProfileService:ReleaseProfile(userId)
	profiles[userId] = nil
end

function ProfileService:OnProfileUpdate(userId, callback)
	-- Hook system for profile updates
	-- Can be expanded with signals/events
end

return ProfileService
