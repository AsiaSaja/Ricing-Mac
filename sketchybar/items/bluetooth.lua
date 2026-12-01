local colors = require("colors")
local settings = require("settings")

local bluetooth = sbar.add("item", "bt", {
  position = "right",
  update_freq = settings.bluetooth_update_freq,
  icon = {
    string = "",
    font = { family = settings.font, style = "Bold", size = 12.0 },
  },
  label = { string = "?", color = colors.fg },
  click_script = "open x-apple.systempreferences:com.apple.Bluetooth",
})

local function update()
  sbar.exec(settings.shell_path .. "blueutil --power", function(output, exit_code)
    if exit_code ~= 0 then
      io.stderr:write("blueutil tidak tersedia atau gagal membaca status Bluetooth.\n")
      bluetooth:set({ label = { string = "?", color = colors.fg2 } })
      return
    end
    local enabled = (output or ""):match("1") ~= nil
    bluetooth:set({ label = { string = enabled and "ON" or "OFF", color = colors.fg } })
  end)
end

bluetooth:subscribe({ "rice_startup", "system_woke", "routine" }, update)
