local MigrationService = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local PlayerDataSchema = require(ReplicatedStorage.Shared.PlayerDataSchema)

function MigrationService:CheckVersion(data)
	if not data.version then
		return 0
	end
	return data.version
end

function MigrationService:MigrateV0toV1(data)
	-- Initial version
	if data.version == 0 or not data.version then
		data.version = 1
		data.lastSaved = tick()
	end
	return data
end

function MigrationService:MigrateV1toV2(data)
	-- Add new fields if they don't exist
	if data.version == 1 then
		if not data.pity then
			data.pity = { keyStreak = 0, tokenStreak = 0 }
		end
		data.version = 2
	end
	return data
end

function MigrationService:ApplyMigrations(data)
	if not data then
		return PlayerDataSchema:GetDefault()
	end
	
	local currentVersion = self:CheckVersion(data)
	
	if currentVersion < 1 then
		data = self:MigrateV0toV1(data)
	end
	
	if currentVersion < 2 then
		data = self:MigrateV1toV2(data)
	end
	
	-- Always validate schema
	data = PlayerDataSchema:Validate(data)
	
	return data
end

return MigrationService
