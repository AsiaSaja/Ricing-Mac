local colors = require("colors")
local settings = require("settings")

sbar.add("item", "apple", {
  position = "left",
  icon = {
    string = "",
    font = { family = settings.font, style = "Bold", size = 15.0 },
    color = colors.fg2,
    padding_left = 8,
    padding_right = 6,
  },
  label = { drawing = false },
  background = { drawing = false },
  click_script = "open -a 'System Settings'",
})
