local colors = require("colors")
local settings = require("settings")

sbar.default({
  padding_left = 3,
  padding_right = 3,
  icon = {
    font = { family = settings.font, style = "Bold", size = 13.0 },
    color = colors.dim,
    padding_left = 6,
    padding_right = 4,
  },
  label = {
    font = { family = settings.font, style = "Medium", size = 12.0 },
    color = colors.fg,
    padding_left = 4,
    padding_right = 6,
  },
  background = {
    color = colors.transparent,
    corner_radius = 7,
    height = 24,
    border_width = 0,
    shadow = { drawing = false },
  },
})
