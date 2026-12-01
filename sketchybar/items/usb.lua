local colors = require("colors")
local settings = require("settings")

local usb = sbar.add("item", "usb", {
  position = "right",
  update_freq = settings.hardware_update_freq,
  width = 38,
  icon = {
    string = "",
    font = { family = settings.font, style = "Bold", size = 10.0 },
    color = colors.dim,
  },
  label = { string = "0", font = { family = settings.font, style = "Medium", size = 10.0 } },
  click_script = "open -a 'System Information'",
})

local function update()
  sbar.exec(
    settings.shell_path .. [[ioreg -p IOUSB -w0 | grep -E '\+-o' | grep -vcE 'Root|USBXHCI' || true]],
    function(output, exit_code)
      local count = tonumber((output or ""):match("%d+"))
      if exit_code ~= 0 or not count then
        io.stderr:write("Tidak bisa membaca jumlah perangkat USB.\n")
        return
      end
      usb:set({ label = { string = tostring(count) } })
    end
  )
end

usb:subscribe({ "rice_startup", "system_woke", "routine" }, update)
