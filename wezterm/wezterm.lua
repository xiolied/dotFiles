local wezterm = require("wezterm")
local config = wezterm.config_builder()
-- font
config.font = wezterm.font("Iosevka Nerd Font")
config.font_size = 18.0

config.window_content_alignment = {
	horizontal = "Center",
	vertical = "Center",
}

config.enable_tab_bar = false 
config.use_fancy_tab_bar = false

config.window_padding = {
	left = 0,
	right = 0,
	top = 0,
	bottom = 0,
}


config.colors = {
	foreground = "#cdcdcd",
	background = "#141415",

	cursor_bg = "#cdcdcd",
	cursor_fg = "#141415",
	cursor_border = "#cdcdcd",

	selection_fg = "#cdcdcd",
	selection_bg = "#333738",

	scrollbar_thumb = "#333738",
	split = "#252530",

	ansi = {
		"#141415", -- black
		"#d8647e", -- red
		"#7fa563", -- green
		"#e0a363", -- yellow
		"#6e94b2", -- blue
		"#bb9dbd", -- magenta
		"#9bb4bc", -- cyan
		"#cdcdcd", -- white
	},

	brights = {
		"#606079", -- bright black
		"#c48282", -- bright red
		"#b4d4cf", -- bright green
		"#f3be7c", -- bright yellow
		"#7e98e8", -- bright blue
		"#aeaed1", -- bright magenta
		"#90a0b5", -- bright cyan
		"#ffffff", -- bright white
	},

	tab_bar = {
		background = "#141415",
		active_tab = {
			bg_color = "#252530",
			fg_color = "#cdcdcd",
			intensity = "Bold",
		},
		inactive_tab = {
			bg_color = "#141415",
			fg_color = "#606079",
		},
		inactive_tab_hover = {
			bg_color = "#1c1c24",
			fg_color = "#cdcdcd",
		},
		new_tab = {
			bg_color = "#141415",
			fg_color = "#606079",
		},
		new_tab_hover = {
			bg_color = "#252530",
			fg_color = "#cdcdcd",
		},
	},
}
config.front_end = "WebGpu"
config.warn_about_missing_glyphs = false
config.enable_wayland = true

return config
