local MathUtils = {}

function MathUtils.clamp(value, min, max)
	if value < min then return min end
	if value > max then return max end
	return value
end

function MathUtils.lerp(a, b, t)
	return a + (b - a) * t
end

function MathUtils.distance(pos1, pos2)
	return (pos1 - pos2).Magnitude
end

function MathUtils.normalize(vector)
	if vector.Magnitude == 0 then return vector end
	return vector.Unit
end

function MathUtils.angleBetween(pos1, pos2)
	local direction = (pos2 - pos1).Unit
	return math.atan2(direction.X, direction.Z)
end

function MathUtils.isInRange(origin, target, range)
	return MathUtils.distance(origin, target) <= range
end

function MathUtils.round(value)
	return math.floor(value + 0.5)
end

function MathUtils.random(min, max)
	if not max then
		max = min
		min = 0
	end
	return math.random() * (max - min) + min
end

return MathUtils
