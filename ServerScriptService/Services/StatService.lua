local StatService = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Enums = require(ReplicatedStorage.Shared.Enums)

function StatService:CalculateMaxHP(rank, level, endurance)
	local baseHP = Config.BaseStatsByRank[rank].hp
	local hpFromEnd = endurance * Config.HP_COEF_PER_END
	return baseHP + (level * 10) + hpFromEnd
end

function StatService:CalculateMaxMP(rank, level, intelligence)
	local baseMP = Config.BaseStatsByRank[rank].mp
	local mpFromInt = intelligence * Config.MP_COEF_PER_INT
	return baseMP + (level * 5) + mpFromInt
end

function StatService:CalculateRegenHP(baseRegen, endurance)
	local regenFromEnd = endurance * Config.REGEN_HP_COEF_PER_END
	return baseRegen + regenFromEnd
end

function StatService:CalculateRegenMP(baseRegen, intelligence)
	local regenFromInt = intelligence * Config.REGEN_MP_COEF_PER_INT
	return baseRegen + regenFromInt
end

function StatService:CalculateMoveSpeed(baseSpeed, agility)
	local speedFromAgi = agility * Config.SPEED_COEF_PER_AGI
	return baseSpeed + speedFromAgi
end

function StatService:CalculateCritChance(luk, passiveBonus)
	passiveBonus = passiveBonus or 0
	return Config.GetCritChance(Config.BASE_CRIT, luk, passiveBonus)
end

function StatService:CalculateDerivedStats(stats, rank, level)
	local derived = {}
	
	derived.HPmax = self:CalculateMaxHP(rank, level, stats.END)
	derived.MPmax = self:CalculateMaxMP(rank, level, stats.INT)
	derived.RegenHP = self:CalculateRegenHP(0.5, stats.END)
	derived.RegenMP = self:CalculateRegenMP(0.2, stats.INT)
	derived.MoveSpeed = self:CalculateMoveSpeed(16, stats.AGI)
	derived.CritChance = self:CalculateCritChance(stats.LUK, 0)
	derived.CritMult = Config.CRIT_MULT_DEFAULT
	derived.RareDropMult = Config.GetRareDropMult(stats.LUK)
	
	return derived
end

function StatService:UpdatePlayerStats(player, profile)
	local stats = profile.stats
	local rank = profile.rank
	local level = profile.level
	
	local derived = self:CalculateDerivedStats(stats, rank, level)
	
	-- Store derived stats in player
	for key, value in pairs(derived) do
		player:SetAttribute(key, value)
	end
	
	-- Store base stats
	for stat, value in pairs(stats) do
		player:SetAttribute(stat, value)
	end
end

return StatService
