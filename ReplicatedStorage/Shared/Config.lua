local Config = {}

-- Progression
Config.MAX_LEVEL = 250
Config.STAT_POINTS_PER_LEVEL = 3

-- XP Formula: xpNeed(L) = round(60 * L^1.6 + 40 * L)
function Config.GetXPRequired(level)
	return math.round(60 * (level ^ 1.6) + 40 * level)
end

-- Combat
Config.BASE_CRIT = 0.05
Config.CRIT_MULT_DEFAULT = 1.5
Config.CRIT_MULT_EXECUTE = 2.0

-- LUK Formulas
function Config.GetCritChance(baseCrit, luk, passiveBonus)
	passiveBonus = passiveBonus or 0
	return baseCrit + (luk * 0.0015) + passiveBonus
end

function Config.GetRareDropMult(luk)
	local mult = 1 + (luk * 0.002)
	return math.min(mult, 1.25) -- cap at +25%
end

-- Stat Coefficients
Config.HP_COEF_PER_END = 5
Config.MP_COEF_PER_INT = 3
Config.SPEED_COEF_PER_AGI = 0.1
Config.REGEN_HP_COEF_PER_END = 0.5
Config.REGEN_MP_COEF_PER_INT = 0.3

-- Base values by rank
Config.BaseStatsByRank = {
	E = { hp = 100, mp = 50 },
	D = { hp = 150, mp = 75 },
	C = { hp = 250, mp = 150 },
	B = { hp = 400, mp = 250 },
	A = { hp = 600, mp = 400 },
	A_PLUS = { hp = 800, mp = 550 },
	S = { hp = 1200, mp = 800 },
	NATIONAL = { hp = 1800, mp = 1200 },
	JINWOO = { hp = 3000, mp = 2000 }
}

-- Combat System
Config.DASH_IFRAMES = 0.18
Config.DASH_COOLDOWN = 4
Config.DASH_DISTANCE = 10
Config.PARRY_WINDOW = 0.25
Config.LIGHT_COMBO_CANCEL_AT = 0.6 -- 60% of animation
Config.HEAVY_CANCEL_AT = 0.75 -- 75% of animation

-- Party Scaling
function Config.GetPartyHPMult(partySize)
	return 1 + (0.55 * (partySize - 1))
end

function Config.GetPartyDMGMult(partySize)
	return 1 + (0.25 * (partySize - 1))
end

-- Rank chances (initial spawn)
Config.RankSpawnChances = {
	E = 0.60,
	D = 0.20,
	C = 0.10,
	B = 0.05,
	A = 0.03,
	A_PLUS = 0.015,
	S = 0.0002,
	NATIONAL = 0.0001,
	JINWOO = 0
}

-- Jin-Woo
Config.EXTRACTION_ATTEMPTS_PER_DUNGEON = 3
Config.EXTRACTION_SOLDIER_HP_MULT = 0.6
Config.EXTRACTION_SOLDIER_DMG_MULT = 0.5
Config.SYSTEM_CHALLENGE_COOLDOWN = 12 * 3600 -- 12 hours
Config.SYSTEM_CHALLENGE_REWARD_XP = 5000

-- Army slots by level
Config.ArmySlotsPerLevel = {
	{ maxLevel = 50, slots = 3 },
	{ maxLevel = 100, slots = 5 },
	{ maxLevel = 150, slots = 5 },
	{ maxLevel = 200, slots = 6 },
	{ maxLevel = 250, slots = 6 }
}

-- Pity System
Config.PITY_KEYS_THRESHOLD = 20 -- 20 donjons B+ without key
Config.PITY_TOKENS_THRESHOLD = 50 -- 50 donjons A+ without token

return Config
