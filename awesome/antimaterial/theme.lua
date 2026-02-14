local Home = os.getenv("HOME")
local Self = Home .. "/.config/awesome/antimaterial"

local awful = require("awful")
require("awful.autofocus")

package.path = package.path .. ";" .. Self .. "/modules/?.lua"
local wallpapers = require("wallpapers")
local tags = require("tags")
local keybinds = require("keybinds")
local rules = require("rules")
local menu = require("menu")

local M = {}

M.font = "JetBrainsMono Nerd Font 14"

M.bg_normal = "#111014"
M.bg_focus = "#111014"
M.bg_urgent = "#111014"
M.bg_minimize = "#111014"
M.bg_systray = M.bg_normal

-- Foreground (text) colors
M.fg_normal = "#bbbbbb"
M.fg_focus = "#ffffff"
M.fg_urgent = "#ffffff"
M.fg_minimize = "#666666"

-- Borders
M.useless_gap = 12
M.border_width = 3
M.border_normal = "#333333"
M.border_focus = "#777777"
M.border_marked = "#ff0000"

-- Tag names
M.taglist_bg_focus = "#555555"
M.taglist_fg_focus = "#ffffff"
M.taglist_bg_normal = "#333333"
M.taglist_fg_normal = "#aaaaaa"
M.taglist_spacing = 4

-- Tasklist
M.tasklist_bg_normal = "#222222"
M.tasklist_fg_normal = "#ffffff"
M.tasklist_bg_focus = "#4e2325"
M.tasklist_fg_focus = "#ffffff"

-- Titlebars
-- not utilized
M.titlebar_bg_normal = "#222222"
M.titlebar_bg_focus = "#333333"
M.titlebar_fg_normal = "#aaaaaa"
M.titlebar_fg_focus = "#ffffff"

-- Notifications
M.notification_bg = "#222222"
M.notification_fg = "#ffffff"
M.notification_border = "#555555"
M.notification_border_width = 1
M.notification_font = "sans 10"

M.useless_gap = 2
M.systray_icon_spacing = 5

M.set_wallpaper = wallpapers.set_wallpaper
M.run_tags = tags.run_bullshit

M.globalkeys = keybinds.globalkeys
M.clientkeys = keybinds.clientkeys
M.clientbuttons = keybinds.clientbuttons

M.set_rules = function()
	return rules.set_rules(M.border_width, M.border_normal, M.clientkeys, M.clientbuttons)
end

local theme_menu = menu.menu
keybinds.mouse_keybinds(theme_menu)

return M
