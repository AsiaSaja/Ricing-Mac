local colors = require("colors")
local settings = require("settings")

local battery = sbar.add("item", "battery", {
  position = "right",
  update_freq = settings.battery_update_freq,
  icon = {
    string = "",
    font = { family = settings.font, style = "Bold", size = 12.0 },
  },
  label = { string = "--", color = colors.fg },
  click_script = "open x-apple.systempreferences:com.apple.Battery-Settings.extension",
})

local function update()
  sbar.exec(settings.shell_path .. "pmset -g batt", function(output, exit_code)
    local info = output or ""
    local percentage = tonumber(info:match("(%d+)%%"))
    if exit_code ~= 0 or not percentage then
      io.stderr:write("Tidak bisa membaca status baterai dari pmset.\n")
      return
    end

    local charging = info:find("AC Power", 1, true) ~= nil
    local label = tostring(percentage) .. "%" .. (charging and " +" or "")
    local label_color = percentage <= 20 and not charging and colors.warm or colors.fg
    battery:set({
      drawing = true,
      label = { string = label, color = label_color },
    })
  end)
end

battery:subscribe({ "rice_startup", "power_source_change", "system_woke", "routine" }, update)
