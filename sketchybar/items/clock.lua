local colors = require("colors")
local settings = require("settings")

local clock = sbar.add("item", "clock", {
  position = "right",
  update_freq = settings.clock_update_freq,
  icon = {
    string = "",
    font = { family = settings.font, style = "Bold", size = 12.0 },
  },
  label = { string = os.date("%d %b %H:%M"):upper(), color = colors.fg },
})

local function update()
  clock:set({ label = { string = os.date("%d %b %H:%M"):upper() } })
end

clock:subscribe({ "routine", "system_woke" }, update)
