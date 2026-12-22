local wezterm = require 'wezterm'
local constants = require 'constants'
local config = wezterm.config_builder()

config.default_prog = { 'pwsh.exe', '-NoLogo' }
config.automatically_reload_config = true
config.hide_tab_bar_if_only_one_tab = true
config.default_cursor_style = 'BlinkingBar'

-- theme
config.color_scheme_dirs = { wezterm.home_dir .. '/.config/wezterm/colors' }
config.color_scheme = 'Aizen Dark'

-- window
config.front_end = 'OpenGL'
config.window_decorations = 'RESIZE'
config.window_background_opacity = 0.25
config.text_background_opacity = 1.0
config.win32_system_backdrop = 'Disable'
config.window_padding = { left = 8, right = 8, top = 12, bottom = 0 }
config.max_fps = 120

-- font and size
config.font = wezterm.font 'JetBrainsMono Nerd Font Mono'
config.font_size = 12.0
config.initial_cols = 115
config.initial_rows = 25

config.window_background_image = constants.ffff1111

config.window_background_image_hsb = {
  brightness = 0.3,
  hue = 1.0,
  saturation = 1.0,
}

return config
