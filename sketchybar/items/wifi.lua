local colors = require("colors")
local settings = require("settings")

local wifi = sbar.add("item", "wifi", {
  position = "right",
  update_freq = settings.network_update_freq,
  icon = {
    string = "",
    font = { family = settings.font, style = "Bold", size = 12.0 },
  },
  label = { string = "OFF", color = colors.fg },
})

local command = settings.shell_path .. [[
IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2; exit}')
[ -n "$IF" ] || IF=en0
IP=$(ipconfig getifaddr "$IF" 2>/dev/null)
if [ -n "$IP" ]; then
  printf '%s' "$IP"
else
  STATE=$(ifconfig "$IF" 2>/dev/null | awk '/status:/{print $2; exit}')
  [ "$STATE" = active ] && printf 'no-ip' || printf 'OFF'
fi
]]

local function update()
  sbar.exec(command, function(output, exit_code)
    if exit_code ~= 0 then
      io.stderr:write("Tidak bisa membaca alamat IP jaringan.\n")
      return
    end
    local address = (output or ""):gsub("%s+", "")
    wifi:set({ label = { string = address ~= "" and address or "OFF" } })
  end)
end

wifi:subscribe({ "rice_startup", "wifi_change", "system_woke", "routine" }, update)
