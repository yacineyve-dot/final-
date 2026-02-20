local FormulaService = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Enums = require(ReplicatedStorage.Shared.Enums)
local MathUtils = require(ReplicatedStorage.Shared.MathUtils)

function FormulaService:CalculatePhysicalDamage(baseAttack, stats, skillBase, skillScaling)
	skillScaling = skillScaling or {}
	skillScaling.FOR = skillScaling.FOR or 0
	skillScaling.AGI = skillScaling.AGI or 0
	
	local scaling = (stats.FOR * skillScaling.FOR) + (stats.AGI * skillScaling.AGI * 0.3)
	return baseAttack + skillBase + scaling
end

function FormulaService:CalculateMagicDamage(baseAttack, stats, skillBase, skillScaling)
	skillScaling = skillScaling or { INT = 0 }
	
	local scaling = stats.INT * (skillScaling.INT or 0)
	return baseAttack + skillBase + scaling
end

function FormulaService:CalculateTrueDamage(baseAttack, skillBase)
	return baseAttack + skillBase
end

function FormulaService:ApplyCritical(baseDamage, isCrit, critMult)
	if isCrit then
		return baseDamage * (critMult or Config.CRIT_MULT_DEFAULT)
	end
	return baseDamage
end

function FormulaService:ApplyBuff(damage, buffMult)
	buffMult = buffMult or 1.0
	return damage * buffMult
end

function FormulaService:ApplyMitigation(damage, targetDef, targetArmor)
	-- Simple mitigation formula
	local reductionPercent = (targetDef / (targetDef + 100))
	return damage * (1 - reductionPercent)
end

function FormulaService:CalculateFinalDamage(baseDmg, scalingType, attacker, skill, target)
	local damage = baseDmg
	
	-- Apply mitigation
	local targetDef = target:GetAttribute("DEF") or 0
	damage = self:ApplyMitigation(damage, targetDef, 0)
	
	-- Apply buffs
	local buffMult = attacker:GetAttribute("BuffMult") or 1.0
	damage = self:ApplyBuff(damage, buffMult)
	
	-- Apply crit
	local isCrit = math.random() < (attacker:GetAttribute("CritChance") or 0)
	damage = self:ApplyCritical(damage, isCrit, Config.CRIT_MULT_DEFAULT)
	
	return math.round(damage), isCrit
end

function FormulaService:GetXPRequired(level)
	return Config.GetXPRequired(level)
end

function FormulaService:CalculatePartyScaling(baseEnemy, partySize)
	local hpMult = Config.GetPartyHPMult(partySize)
	local dmgMult = Config.GetPartyDMGMult(partySize)
	
	return {
		hp = baseEnemy.hp * hpMult,
		dmg = baseEnemy.dmg * dmgMult
	}
end

return FormulaService
