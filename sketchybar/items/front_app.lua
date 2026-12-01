local colors = require("colors")
local settings = require("settings")

local front_app = sbar.add("item", "front_app", {
  position = "left",
  icon = { drawing = false },
  label = {
    color = colors.fg2,
    font = { family = settings.font, style = "Semibold", size = 12.0 },
    padding_left = 4,
    padding_right = 8,
  },
})

local function update(env)
  if env and env.INFO and env.INFO ~= "" then
    front_app:set({ label = { string = env.INFO } })
    return
  end

  sbar.exec(
    settings.shell_path ..
      [[osascript -e 'tell application "System Events" to get name of first application process whose frontmost is true']],
    function(output, exit_code)
      if exit_code == 0 and output and output ~= "" then
        front_app:set({ label = { string = output:gsub("%s+$", "") } })
      end
    end
  )
end