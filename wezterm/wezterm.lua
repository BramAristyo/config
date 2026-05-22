local wezterm = require 'wezterm'
local config = wezterm.config_builder()

config.color_scheme = 'Atelier Lakeside (base16)'
config.font = wezterm.font('JetBrains Mono', { weight = 'Regular' })
config.font_size = 8.5

config.window_background_opacity = 0.90  
config.text_background_opacity = 1.0

config.window_padding = {
	left = 10, right = 10,
	top = 10, bottom = 10,
}

config.hide_tab_bar_if_only_one_tab = true
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = true

config.keys = {
	{
		key = 'RightArrow',
		mods = 'CTRL|SHIFT',
		action = wezterm.action.ActivateTabRelative(1),
	},
	{
		key = 'LeftArrow',
		mods = 'CTRL|SHIFT',
		action = wezterm.action.ActivateTabRelative(-1),
	},
	{
		key = 'h',
		mods = 'CTRL|SHIFT',
		action = wezterm.action.ActivatePaneDirection 'Left',
	},
	{
		key = 'l',
		mods = 'CTRL|SHIFT',
		action = wezterm.action.ActivatePaneDirection 'Right',
	},
	{
		key = 'k',
		mods = 'CTRL|SHIFT',
		action = wezterm.action.ActivatePaneDirection 'Up',
	},
	{
		key = 'j',
		mods = 'CTRL|SHIFT',
		action = wezterm.action.ActivatePaneDirection 'Down',
	},
	{
		key = '%',
		mods = 'CTRL|SHIFT',
		action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
	},
	{
		key = '"',
		mods = 'CTRL|SHIFT',
		action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
	},
}

config.inactive_pane_hsb = {
	saturation = 0.6,
	brightness = 0.6,
}

config.default_cursor_style = 'BlinkingBar'
config.cursor_blink_rate = 400
config.cursor_blink_ease_in = 'EaseIn'
config.cursor_blink_ease_out = 'EaseOut'


return config
