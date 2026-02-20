local ScalingService = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local MathUtils = require(ReplicatedStorage.Shared.MathUtils)

function ScalingService:SoftCap(value, cap, diminishingFactor)
	diminishingFactor = diminishingFactor or 0.5
	
	if value <= cap then
		return value
	end
	
	local excess = value - cap
	return cap + (excess * diminishingFactor)
end

function ScalingService:HardCap(value, max)
	return MathUtils.clamp(value, 0, max)
end

function ScalingService:ApplyDiminishingReturns(stat, level)
	-- Each stat point becomes less valuable as you get higher
	local diminishing = math.max(0.1, 1 - (level / 1000))
	return stat * diminishing
end

function ScalingService:CalculateReduction(reduction, baseValue)
	-- Reduction is a percentage (0-1)
	return baseValue * (1 - reduction)
end

function ScalingService:CalculateAmplification(amplification, baseValue)
	-- Amplification is a percentage (0+)
	return baseValue * (1 + amplification)
end

return ScalingService
