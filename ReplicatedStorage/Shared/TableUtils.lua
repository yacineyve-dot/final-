local TableUtils = {}

function TableUtils.merge(t1, t2)
	local result = {}
	for k, v in pairs(t1) do
		result[k] = v
	end
	for k, v in pairs(t2) do
		result[k] = v
	end
	return result
end

function TableUtils.deepCopy(t)
	local result = {}
	for k, v in pairs(t) do
		if type(v) == "table" then
			result[k] = TableUtils.deepCopy(v)
		else
			result[k] = v
		end
	end
	return result
end

function TableUtils.filter(t, fn)
	local result = {}
	for k, v in pairs(t) do
		if fn(v, k) then
			table.insert(result, v)
		end
	end
	return result
end

function TableUtils.map(t, fn)
	local result = {}
	for k, v in pairs(t) do
		result[k] = fn(v, k)
	end
	return result
end

function TableUtils.find(t, fn)
	for k, v in pairs(t) do
		if fn(v, k) then
			return v, k
		end
	end
	return nil
end

function TableUtils.includes(t, value)
	for _, v in pairs(t) do
		if v == value then
			return true
		end
	end
	return false
end

return TableUtils
