-- path: $HOME\.config\wezterm\wezterm.lua

local wezterm = require 'wezterm'
local constants = require 'constants'
local config = wezterm.config_builder()

config.font = wezterm.font_with_fallback({
  "JetBrainsMono Nerd Font Mono",
  -- "FiraMono Nerd Font Mono"
})

config.default_prog = { 'pwsh.exe', '-NoLogo' }
config.automatically_reload_config = true
config.hide_tab_bar_if_only_one_tab = true
config.default_cursor_style = 'BlinkingBar'

-- theme
config.color_scheme_dirs = { wezterm.home_dir .. '/.config/wezterm/colors' }
-- config.color_scheme = 'Aizen Dark'

-- window
config.front_end = 'OpenGL'
config.window_decorations = 'RESIZE'
config.window_background_opacity = 0.6
config.text_background_opacity = 1.0
config.win32_system_backdrop = 'Acrylic'
config.window_padding = { left = 8, right = 8, top = 12, bottom = 0 }
-- config.window_background_image = constants.bg_image_2
-- config.window_background_image_hsb = {
--   brightness = 0.15,
--   hue = 1.0,
--   saturation = 1.0,
-- }

-- font and size
config.font_size = 12.0
config.initial_cols = 115
config.initial_rows = 25

config.max_fps = 120

-- main-mode: ซ้าย 70% | ขวา 30% (ขวาแบ่งบน/ล่างเท่ากัน)
wezterm.on('user-var-changed', function(window, _, name, value)
  if name ~= 'term_size' then
    return
  end

  local percent = tonumber(value)
  if not percent then
    return
  end

  if window:get_dimensions().is_full_screen then
    window:toggle_fullscreen()
  end

  if percent >= 100 then
    window:maximize()
    return
  end

  -- ต้องออกจาก maximize ก่อน ไม่งั้นย่อไม่ได้
  window:restore()

  wezterm.time.call_after(0.1, function()
    local screen = wezterm.gui.screens().active
    local width = math.floor(screen.width * percent / 100)
    local height = math.floor(screen.height * percent / 100)

    window:set_inner_size(width, height)
    -- จัดให้อยู่กลางจอ
    window:set_position(
      screen.x + math.floor((screen.width - width) / 2),
      screen.y + math.floor((screen.height - height) / 2)
    )
  end)
end)

local act = wezterm.action

config.keys = {
  -- สลับ focus
  { key = 'h',          mods = 'ALT',       action = act.ActivatePaneDirection 'Left' },
  { key = 'j',          mods = 'ALT',       action = act.ActivatePaneDirection 'Down' },
  { key = 'k',          mods = 'ALT',       action = act.ActivatePaneDirection 'Up' },
  { key = 'l',          mods = 'ALT',       action = act.ActivatePaneDirection 'Right' },
  { key = 'LeftArrow',  mods = 'ALT',       action = act.ActivatePaneDirection 'Left' },
  { key = 'DownArrow',  mods = 'ALT',       action = act.ActivatePaneDirection 'Down' },
  { key = 'UpArrow',    mods = 'ALT',       action = act.ActivatePaneDirection 'Up' },
  { key = 'RightArrow', mods = 'ALT',       action = act.ActivatePaneDirection 'Right' },

  -- ปรับขนาด pane
  { key = 'h',          mods = 'ALT|SHIFT', action = act.AdjustPaneSize { 'Left', 5 } },
  { key = 'j',          mods = 'ALT|SHIFT', action = act.AdjustPaneSize { 'Down', 5 } },
  { key = 'k',          mods = 'ALT|SHIFT', action = act.AdjustPaneSize { 'Up', 5 } },
  { key = 'l',          mods = 'ALT|SHIFT', action = act.AdjustPaneSize { 'Right', 5 } },

  -- แบ่ง / ปิด / zoom (แก้ปัญหาปุ่ม % ไปด้วย)
  { key = 'd',          mods = 'ALT',       action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = 'd',          mods = 'ALT|SHIFT', action = act.SplitVertical { domain = 'CurrentPaneDomain' } },
  { key = 'w',          mods = 'ALT',       action = act.CloseCurrentPane { confirm = true } },
  { key = 'z',          mods = 'ALT',       action = act.TogglePaneZoomState },
}

return config
