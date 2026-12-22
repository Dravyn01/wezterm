local M = {}
local home = os.getenv("USERPROFILE")

M.black_white_texture_1 = home .. "/.config/wezterm/asserts/black-white-texture-1.jpg"
M.ffff1111 = home .. "/.config/wezterm/asserts/ffff1111.jpg"
M.yellow_black_texture_1 = home .. "/.config/wezterm/asserts/yellow-black-texture-1.jpg"
M.bg_image = M.black_white_texture_1

return M
