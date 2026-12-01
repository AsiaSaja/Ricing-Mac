local colors = require("colors")
local settings = require("settings")

local weather = sbar.add("item", "weather", {
  position = "right",
  update_freq = settings.weather_update_freq,
  icon = { drawing = false },
  label = { string = "", color = colors.fg2 },
})

local function update()
  sbar.exec(settings.shell_path .. "curl -fsS --max-time 8 'https://wttr.in/Jakarta?format=%t'", function(output, exit_code)
    local temperature = (output or ""):gsub("%s+", "")
    if exit_code ~= 0 or temperature == "" or temperature:match("^Unknown") then
      io.stderr:write("Cuaca tidak tersedia dari wttr.in.\n")
      weather:set({ drawing = false })
      return
    end
    weather:set({ drawing = true, label = { string = temperature } })
  end)
end

weather:subscribe({ "rice_startup", "routine", "system_woke" }, update)
