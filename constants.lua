local M = {}
local home = os.getenv("USERPROFILE") .. "/.config/wezterm"

M.bg_image_1 = home .. "/asserts/black-white-texture-1.jpg"
M.bg_image_2 = home .. "/asserts/ffff1111.jpg"
M.bg_image_3 = home .. "/asserts/yellow-black-texture-1.jpg"
M.bg_image_4_burry = home .. "/asserts/bg-blurred.png"

-- M.bg_image_1 = "/asserts/black-white-texture-1.jpg"
-- M.bg_image_2 = "/asserts/ffff1111.jpg"
-- M.bg_image_3 = "/asserts/yellow-black-texture-1.jpg"

return M
