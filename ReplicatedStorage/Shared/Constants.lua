local Constants = {}

-- Spawn points
Constants.SPAWN_POINTS = {
	HUB = Vector3.new(0, 5, 0),
	DUNGEON_CLASSIC = Vector3.new(50, 5, 50),
	DUNGEON_S = Vector3.new(-50, 5, -50)
}

-- Zone bounds
Constants.ZONE_BOUNDS = {
	HUB = { min = Vector3.new(-100, 0, -100), max = Vector3.new(100, 50, 100) },
	DUNGEON = { min = Vector3.new(-500, 0, -500), max = Vector3.new(500, 100, 500) }
}

-- Dungeon types
Constants.DUNGEON_TYPES = {
	CLASSIC = "CLASSIC",
	RARE = "RARE",
	ELITE = "ELITE",
	S_RANK = "S_RANK",
	SECRET = "SECRET",
	DOUBLE = "DOUBLE"
}

-- Difficulty scaling
Constants.DIFFICULTY_SCALING = {
	E = 1.0,
	D = 1.2,
	C = 1.5,
	B = 2.0,
	A = 2.5,
	A_PLUS = 3.0,
	S = 4.0,
	NATIONAL = 5.0,
	JINWOO = 6.0
}

-- Animation speeds
Constants.ANIMATION_SPEEDS = {
	LIGHT_1 = 1.0,
	LIGHT_2 = 1.0,
	LIGHT_3 = 1.0,
	LIGHT_4 = 1.0,
	HEAVY = 1.2,
	DASH = 1.5
}

return Constants
