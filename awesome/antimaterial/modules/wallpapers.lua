local Home = os.getenv("HOME")
local gears = require("gears")
local Self = Home .. "/.config/awesome/antimaterial"
local Wallpaper = Self .. "/wallpapers"
local WallpaperLeft = Wallpaper .. "/left-screen"
local WallpaperRight = Wallpaper .. "/right-screen"

local M = {}

local left_tag_wallpapers = {
	WallpaperLeft .. "/antimatter.png",
	WallpaperLeft .. "/infinity.jpg",
	WallpaperLeft .. "/replicanti.png",
	WallpaperLeft .. "/time.jpg",
	WallpaperLeft .. "/dilation.jpg",
	WallpaperLeft .. "/reality.jpeg",
	WallpaperLeft .. "/black-hole.jpg",
	WallpaperLeft .. "/celestial.jpg",
}

local right_tag_wallpapers = {
	WallpaperRight .. "/teresa.jpg",
	WallpaperRight .. "/effarig.jpg",
	WallpaperRight .. "/nameless.jpg",
	WallpaperRight .. "/v.jpg",
	WallpaperRight .. "/ra.jpg",
	WallpaperRight .. "/pelle.png",
	WallpaperRight .. "/laitela.jpg",
}

function M.set_wallpaper(s)
	local screenIndex = s.index
	local wallpaper

	if s.selected_tag == nil then
		return
	end

	if screenIndex == 1 then
		wallpaper = left_tag_wallpapers[s.selected_tag.index]
	else
		wallpaper = right_tag_wallpapers[s.selected_tag.index]
	end

	gears.wallpaper.maximized(wallpaper, s, true)
end

return M
