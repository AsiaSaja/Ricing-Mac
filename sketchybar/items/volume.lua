local colors = require("colors")
local settings = require("settings")

local volume = sbar.add("item", "volume", {
  position = "right",
  icon = {
    string = "",
    font = { family = settings.font, style = "Bold", size = 12.0 },
  },
  label = { string = "--", color = colors.fg },
  click_script = "open x-apple.systempreferences:com.apple.Sound-Settings.extension",
})

local command = settings.shell_path ..
  [[osascript -e 'set s to get volume settings' -e 'return ((output volume of s) as text) & "|" & ((output muted of s) as text)']]

local function update()
  sbar.exec(command, function(output, exit_code)
    local percentage, muted = (output or ""):match("(%d+)|(%a+)")
    if exit_code ~= 0 or not percentage then
      io.stderr:write("Tidak bisa membaca status volume.\n")
      return
    end

    local is_muted = muted == "true"
    local value = is_muted and "MUTE" or percentage .. "%"
    local icon = is_muted and "" or ""
    volume:set({ icon = { string = icon }, label = { string = value } })
  end)
end

volume:subscribe({ "rice_startup", "volume_change", "system_woke" }, update)
