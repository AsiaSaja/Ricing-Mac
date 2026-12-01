local colors = require("colors")
local settings = require("settings")

-- Aplikasi yang membuat macOS tetap menampilkan menu bar bawaan.
-- Tambah nama lain di sini kalau ada yang berperilaku sama.
local MENUBAR_APPS = { ["Firefox"] = true }
local MENUBAR_OFFSET = 24  -- tinggi menu bar macOS (pt); sesuaikan setelah dicoba

local function place_bar(app)
  sbar.bar({ y_offset = MENUBAR_APPS[app] and MENUBAR_OFFSET or 0 })
end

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
    place_bar(env.INFO)
    return
  end

  sbar.exec(
    settings.shell_path ..
      [[osascript -e 'tell application "System Events" to get name of first application process whose frontmost is true']],
    function(output, exit_code)
      if exit_code == 0 and output and output ~= "" then
        local name = (output:gsub("%s+$", ""))
        front_app:set({ label = { string = name } })
        place_bar(name)
      end
    end
  )
end

front_app:subscribe({ "front_app_switched", "rice_startup" }, update)