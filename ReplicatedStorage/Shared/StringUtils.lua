local StringUtils = {}

function StringUtils.format(format, ...)
	local args = {...}
	local result = format
	for i, arg in ipairs(args) do
		result = result:gsub("%%s", tostring(arg), 1)
		result = result:gsub("%%d", tostring(math.floor(arg)), 1)
		result = result:gsub("%%f", tostring(tonumber(arg)), 1)
	end
	return result
end

function StringUtils.split(str, delimiter)
	local result = {}
	local pattern = string.format("([^%s]+)", delimiter)
	for match in str:gmatch(pattern) do
		table.insert(result, match)
	end
	return result
end

function StringUtils.trim(str)
	return str:match("^%s*(.-)%s*$")
end

function StringUtils.startsWith(str, prefix)
	return str:sub(1, #prefix) == prefix
end

function StringUtils.endsWith(str, suffix)
	return str:sub(-#suffix) == suffix
end

function StringUtils.capitalize(str)
	return str:sub(1, 1):upper() .. str:sub(2):lower()
end

return StringUtils
