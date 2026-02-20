local GeometryUtils = {}

function GeometryUtils.isInCone(origin, direction, angle, targetPos, range)
	local toTarget = (targetPos - origin)
	local distance = toTarget.Magnitude
	
	if distance > range or distance == 0 then return false end
	
	local normalizedToTarget = toTarget.Unit
	local normalizedDirection = direction.Unit
	
	local dotProduct = normalizedDirection:Dot(normalizedToTarget)
	local angleRad = math.rad(angle / 2)
	
	return dotProduct >= math.cos(angleRad)
end

function GeometryUtils.isInCircle(center, radius, targetPos)
	return (center - targetPos).Magnitude <= radius
end

function GeometryUtils.isInRect(topLeft, size, targetPos)
	local xInRange = targetPos.X >= topLeft.X and targetPos.X <= topLeft.X + size.X
	local zInRange = targetPos.Z >= topLeft.Z and targetPos.Z <= topLeft.Z + size.Z
	return xInRange and zInRange
end

function GeometryUtils.raycast(origin, direction, maxDistance)
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
	
	local result = workspace:Raycast(origin, direction * maxDistance, raycastParams)
	return result
end

function GeometryUtils.getIntersection(pos1, pos2, pos3, pos4)
	-- Line 1: pos1 to pos2
	-- Line 2: pos3 to pos4
	
	local x1, z1 = pos1.X, pos1.Z
	local x2, z2 = pos2.X, pos2.Z
	local x3, z3 = pos3.X, pos3.Z
	local x4, z4 = pos4.X, pos4.Z
	
	local denom = (x1 - x2) * (z3 - z4) - (z1 - z2) * (x3 - x4)
	if denom == 0 then return nil end
	
	local t = ((x1 - x3) * (z3 - z4) - (z1 - z3) * (x3 - x4)) / denom
	
	if t >= 0 and t <= 1 then
		local ix = x1 + t * (x2 - x1)
		local iz = z1 + t * (z2 - z1)
		return Vector3.new(ix, 0, iz)
	end
	
	return nil
end

return GeometryUtils
