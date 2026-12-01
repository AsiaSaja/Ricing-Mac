local colors = require("colors")
local settings = require("settings")

local display = sbar.add("item", "display", {
  position = "right",
  update_freq = settings.hardware_update_freq,
  width = 38,
  icon = {
    string = "",
    font = { family = settings.font, style = "Bold", size = 10.0 },
    color = colors.dim,
  },
  label = {
    string = "1",
    font = { family = settings.font, style = "Medium", size = 10.0 },
  },
  click_script = "open x-apple.systempreferences:com.apple.Displays-Settings.extension",
})

local function update()
  sbar.exec(
    settings.shell_path ..
      [=[system_profiler SPDisplaysDataType | awk '/^[[:space:]]+Resolution:/{n++} END{print n+0}']=],
    function(output, exit_code)
      local count = tonumber((output or ""):match("%d+"))
      if exit_code ~= 0 or not count then
        io.stderr:write("Tidak bisa membaca jumlah layar.\n")
        return
      end
      display:set({ label = { string = tostring(math.max(count, 1)) } })
    end
  )
end

display:subscribe({ "rice_startup", "display_change", "system_woke", "routine" }, update)
