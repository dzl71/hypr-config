--------------
-- MONITORS --
--------------

hl.monitor({
	output = "eDP1",
	mode = "preffered",
	position = "auto",
})

---------------
-- AUTOSTART --
---------------
local wallpaper = "hyprpaper"
local bar = "waybar"

hl.on("hyprland.start", function ()
	hl.exec_cmd(wallpaper)
	hl.exec_cmd("hyprctl hyprpaper unload all")

	hl.exec_cmd(bar)
end)

-----------
-- INPUT --
-----------

hl.config({
	input = {
		kb_layout = "us,il,ru",
		kb_options = "grp:alt_shift_toggle",
		
		follow_mouse = 0,
		touchpad  = {
			natural_scroll = false,
		},
	},
})

-----------
-- LOOKS --
-----------

hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 20,
		border_size = 2,
		resize_on_border = true,
		allow_tearing = false,

		col = {
			active_border = {colors = {"#33ccffaa", "#00ff99aa"}, angle = 45},
			inactive_border = "#595959aa",
		},

		layout = "master",
	},

	decoration = {
		rounding = 10,
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = "#1a1a1aee",
		},

		blur = {
			enabled = true,
			size = 1,
			passes = 1,
			vibrancy = 0.1696,
		},
	},
})

-------------
-- LATYOUT --
-------------

hl.config({
	master = {
		orientation = "left",
		new_status = "slave",
	},
})

-------------------
-- ENV VARIABLES --
-------------------

hl.env("XCURSOR_SIZE", "10")
hl.env("HYPRCURSOR_SIZE", "10")
hl.env("BROWSER", "zen-browser")

-----------------
-- KEYBINDINGS --
-----------------

local mainMod = "ALT"

local terminal = "ghostty"
local menu = "rofi -show run"
local browser = "zen-browser"

-- windows misc
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function() 
	hl.bind("H", hl.dsp.window.resize({x = -10, y = 0, relative = true}), {repeating = true})
	hl.bind("J", hl.dsp.window.resize({x = 0, y = -10, relative = true}), {repeating = true})
	hl.bind("K", hl.dsp.window.resize({x = 0, y = 10, relative = true}), {repeating = true})
	hl.bind("L", hl.dsp.window.resize({x = 10, y = 0, relative = true}), {repeating = true})

	hl.bind("catchall", hl.dsp.submap("reset"))
end)

-- focus windows
hl.bind(mainMod .. " + H", hl.dsp.focus({direction = "left"}))
hl.bind(mainMod .. " + J", hl.dsp.focus({direction = "down"}))
hl.bind(mainMod .. " + K", hl.dsp.focus({direction = "up"}))
hl.bind(mainMod .. " + L", hl.dsp.focus({direction = "right"}))

-- move windows
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({direction = "left"}))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({direction = "down"}))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({direction = "up"}))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({direction = "right"}))

-- applications
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(browser))

for i = 1,10 do
	local key = i % 10
	-- focus workspace [0-9]
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({workspace = i}))

	-- move window to workspace [0-9]
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({workspace = i}))
end

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("pamixer -i 1"))
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("pamixer -d 1"))
hl.bind("XF86AudioMute",		 hl.dsp.exec_cmd("pamixer --toggle-mute"))
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s 1%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 1%-"))

