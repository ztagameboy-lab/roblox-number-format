-- SPDX-License-Identifier: MIT
-- NumberFormat: readable numbers and times for Roblox interfaces.

local NumberFormat = {}

local SUFFIXES = { "", "K", "M", "B", "T", "Qa", "Qi" }

-- 1234567 -> "1.2M". Rounds down, so players never see more than they have.
function NumberFormat.short(value)
	local sign = value < 0 and "-" or ""
	local number = math.abs(value)
	local index = 1
	while number >= 1000 and index < #SUFFIXES do
		number /= 1000
		index += 1
	end
	local text = string.format("%.1f", math.floor(number * 10) / 10)
	return sign .. text:gsub("%.0$", "") .. SUFFIXES[index]
end

-- 1234567 -> "1,234,567". Decimals are dropped.
function NumberFormat.commas(value)
	local sign = value <= -1 and "-" or ""
	local digits = string.format("%.0f", math.floor(math.abs(value)))
	local grouped = digits:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
	return sign .. grouped
end

-- 3725 -> "1:02:05", 65 -> "1:05"
function NumberFormat.time(seconds)
	local total = math.max(0, math.floor(seconds))
	local hours = total // 3600
	local minutes = total % 3600 // 60
	if hours > 0 then
		return string.format("%d:%02d:%02d", hours, minutes, total % 60)
	end
	return string.format("%d:%02d", minutes, total % 60)
end

return NumberFormat
