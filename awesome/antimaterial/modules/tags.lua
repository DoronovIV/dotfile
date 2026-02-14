local gears = require("gears")
local awful = require("awful")
local wibox = require("wibox")

local M = {}

function M.run_bullshit()
	-- Create a wibox for each screen and add it
	local taglist_buttons = gears.table.join(
		awful.button({}, 1, function(t)
			t:view_only()
		end),
		awful.button({ modkey }, 1, function(t)
			if client.focus then
				client.focus:move_to_tag(t)
			end
		end),
		awful.button({}, 3, awful.tag.viewtoggle),
		awful.button({ modkey }, 3, function(t)
			if client.focus then
				client.focus:toggle_tag(t)
			end
		end),
		awful.button({}, 4, function(t)
			awful.tag.viewnext(t.screen)
		end),
		awful.button({}, 5, function(t)
			awful.tag.viewprev(t.screen)
		end)
	)

	local tasklist_buttons = gears.table.join(
		awful.button({}, 1, function(c)
			if c == client.focus then
				c.minimized = true
			else
				c:emit_signal("request::activate", "tasklist", { raise = true })
			end
		end),
		awful.button({}, 3, function()
			awful.menu.client_list({ theme = { width = 250 } })
		end),
		awful.button({}, 4, function()
			awful.client.focus.byidx(1)
		end),
		awful.button({}, 5, function()
			awful.client.focus.byidx(-1)
		end)
	)

	awful.screen.connect_for_each_screen(function(s)
		if s.index == 1 then
			awful.tag({ "󰏉", " ", "𝚵", "", "Ψ", " ", "●", " " }, s, awful.layout.layouts[1])
		else
			awful.tag({ "Ϟ", "Ϙ", " ", "V", " ", "ᛝ", "♅" }, s, awful.layout.layouts[1])
		end
		-- Create a promptbox for each screen
		s.mypromptbox = awful.widget.prompt()
		-- Create an imagebox widget which will contain an icon indicating which layout we're using.
		-- We need one layoutbox per screen.
		s.mylayoutbox = awful.widget.layoutbox(s)
		s.mylayoutbox:buttons(gears.table.join(
			awful.button({}, 1, function()
				awful.layout.inc(1)
			end),
			awful.button({}, 3, function()
				awful.layout.inc(-1)
			end),
			awful.button({}, 4, function()
				awful.layout.inc(1)
			end),
			awful.button({}, 5, function()
				awful.layout.inc(-1)
			end)
		))
		-- Create a taglist widget
		s.mytaglist = awful.widget.taglist({
			screen = s,
			filter = awful.widget.taglist.filter.all,
			buttons = taglist_buttons,
		})

		-- Create a tasklist widget
		s.mytasklist = awful.widget.tasklist({
			screen = s,
			filter = awful.widget.tasklist.filter.currenttags,
			buttons = tasklist_buttons,

			-- custom style
			style = {
				shape_border_width = 1,
				shape_border_color = "#111014",
				shape = gears.shape.rounded_rect,
			},
		})

		-- Create the wibox
		s.mywibox = awful.wibar({
			position = "top",
			screen = s,
			bg = "#111014",
			height = 24,
		})

		-- Add widgets to the wibox
		s.mywibox:setup({
			layout = wibox.layout.align.horizontal,
			{ -- Left widgets
				layout = wibox.layout.fixed.horizontal,
				s.mytaglist,
				s.mypromptbox,
			},
			s.mytasklist, -- Middle widget
			{ -- Right widgets
				layout = wibox.layout.fixed.horizontal,
				mykeyboardlayout,
				wibox.widget.systray(),
				mytextclock,
				-- s.mylayoutbox,
			},
		})
	end)

	tag.connect_signal("property::selected", function(selected_tag)
		local tag_screen = selected_tag.screen

		if selected_tag.index == 1 and tag_screen.index == 1 then
			tag_screen.mywibox.visible = false
		else
			tag_screen.mywibox.visible = true
		end
	end)
end

return M
