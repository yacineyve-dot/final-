local Enums = {}

-- Ranks
Enums.Rank = {
	E = "E",
	D = "D",
	C = "C",
	B = "B",
	A = "A",
	A_PLUS = "A_PLUS",
	S = "S",
	NATIONAL = "NATIONAL",
	JINWOO = "JINWOO"
}

-- Skill Types
Enums.SkillType = {
	ATTACK = "ATTACK",
	DEFENSE = "DEFENSE",
	BUFF = "BUFF",
	DEBUFF = "DEBUFF",
	PASSIVE = "PASSIVE",
	SUPPORT = "SUPPORT",
	ARMY = "ARMY",
	CHALLENGE = "CHALLENGE"
}

-- Damage Types
Enums.DamageType = {
	PHYSICAL = "PHYSICAL",
	MAGIC = "MAGIC",
	TRUE = "TRUE"
}

-- Rarity
Enums.Rarity = {
	COMMON = "COMMON",
	UNCOMMON = "UNCOMMON",
	RARE = "RARE",
	EPIC = "EPIC",
	LEGENDARY = "LEGENDARY",
	MYTHIC = "MYTHIC"
}

-- Targeting
Enums.Targeting = {
	SELF = "SELF",
	SINGLE_ENEMY = "SINGLE_ENEMY",
	SINGLE_ALLY = "SINGLE_ALLY",
	PROJECTILE = "PROJECTILE",
	CONE = "CONE",
	CIRCLE = "CIRCLE",
	RECT = "RECT",
	GROUND_TARGET = "GROUND_TARGET"
}

-- Combat State
Enums.CombatState = {
	IDLE = "IDLE",
	ATTACKING = "ATTACKING",
	CASTING = "CASTING",
	DASHING = "DASHING",
	STUNNED = "STUNNED",
	DEAD = "DEAD",
	KNOCKBACK = "KNOCKBACK",
	FROZEN = "FROZEN"
}

-- Buff Type
Enums.BuffType = {
	BUFF = "BUFF",
	DEBUFF = "DEBUFF",
	DOT = "DOT",
	CLEANSE = "CLEANSE"
}

-- Dungeon Type
Enums.DungeonType = {
	CLASSIC = "CLASSIC",
	RARE = "RARE",
	ELITE = "ELITE",
	S_RANK = "S_RANK",
	SECRET = "SECRET",
	DOUBLE = "DOUBLE"
}

-- Stat names
Enums.Stat = {
	FOR = "FOR",
	AGI = "AGI",
	END = "END",
	INT = "INT",
	LUK = "LUK"
}

return Enums
