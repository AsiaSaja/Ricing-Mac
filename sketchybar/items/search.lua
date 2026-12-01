local colors = require("colors")
local settings = require("settings")

sbar.add("item", "search", {
  position = "right",
  update_freq = 0,
  icon = {
    string = "",
    font = { family = settings.font, style = "Bold", size = 12.0 },
    color = colors.fg2,
  },
  label = { drawing = false },
  click_script = [[osascript -e 'tell application "System Events" to keystroke space using command down']],
})
