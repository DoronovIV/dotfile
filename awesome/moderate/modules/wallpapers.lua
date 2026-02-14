local Home = os.getenv("HOME")
local gears = require("gears")
local Self = Home .. "/.config/awesome/moderate"
local Wallpaper = Self .. "/wallpapers"
local WallpaperLeft = Wallpaper .. "/left.jpg"
local WallpaperRight = Wallpaper .. "/right.jpg"

local M = {}

function M.set_wallpaper(s)
	local screenIndex = s.index
	local wallpaper

	if s.selected_tag == nil then
		return
	end

	if screenIndex == 1 then
		wallpaper = WallpaperLeft
	else
		wallpaper = WallpaperRight
	end

	gears.wallpaper.maximized(wallpaper, s, true)
end

return M
