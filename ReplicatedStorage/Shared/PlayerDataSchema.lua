local PlayerDataSchema = {}

function PlayerDataSchema:GetDefault()
	return {
		rank = "E",
		jinwooUnlocked = false,
		level = 1,
		xp = 0,
		statPoints = 3, -- 3 points at spawn
		stats = {
			FOR = 1,
			AGI = 1,
			END = 1,
			INT = 1,
			LUK = 0
		},
		
		currencies = {
			gold = 0,
			crystals = 0,
			awakeningTokens = 0,
			keys = 0,
			shadowFragments = 0
		},
		
		inventory = {
			items = {},
			equipment = {
				weapon = nil,
				armor = nil,
				accessories = {}
			}
		},
		
		skills = {
			owned = {},
			loadout = {
				S1 = nil,
				S2 = nil,
				S3 = nil,
				S4 = nil,
				ULT = nil,
				P1 = nil,
				P2 = nil
			}
		},
		
		jinwoo = {
			armySlotsMax = 0,
			army = {},
			extraction = {
				attemptsPerDungeon = 3,
				lastExtractionTime = 0
			}
		},
		
		pity = {
			keyStreak = 0,
			tokenStreak = 0
		},
		
		lastSaved = tick()
	}
end

function PlayerDataSchema:Validate(data)
	-- Ensure all required fields exist
	local defaults = self:GetDefault()
	
	for key, value in pairs(defaults) do
		if data[key] == nil then
			data[key] = value
		elseif type(value) == "table" then
			data[key] = self:ValidateTable(data[key], value)
		end
	end
	
	return data
end

function PlayerDataSchema:ValidateTable(data, defaults)
	for key, value in pairs(defaults) do
		if data[key] == nil then
			data[key] = value
		elseif type(value) == "table" then
			data[key] = self:ValidateTable(data[key], value)
		end
	end
	return data
end

return PlayerDataSchema
