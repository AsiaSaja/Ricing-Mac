local colors = require("colors")

sbar.add("event", "rice_startup")
sbar.add("event", "aerospace_workspace_change")
sbar.add("event", "media_refresh")
sbar.add("event", "music_change", "com.apple.Music.playerInfo")
sbar.add("event", "spotify_change", "com.spotify.client.PlaybackStateChanged")

require("bar")
require("default")
require("items")

local left_items = { "apple" }
for sid = 1, 9 do
  left_items[#left_items + 1] = "space." .. sid
end
left_items[#left_items + 1] = "sep.left"
left_items[#left_items + 1] = "front_app"

sbar.add("bracket", "left_group", left_items, {
  background = {
    color = colors.bg_pill,
    corner_radius = 14,
    height = 30,
    y_offset = -1,
    border_width = 0,
    border_color = colors.border,
    blur_radius = 40,
    shadow = { drawing = false },
  },
})

sbar.add("bracket", "right_group", {
  "clock", "weather", "search", "display", "usb", "battery", "bt", "wifi", "volume", "media",
}, {
  background = {
    color = colors.bg_pill,
    corner_radius = 14,
    height = 30,
    border_width = 0,
    border_color = colors.border,
    blur_radius = 40,
    shadow = { drawing = false },
  },
})
