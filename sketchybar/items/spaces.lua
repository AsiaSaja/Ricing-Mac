local colors = require("colors")
local settings = require("settings")
local app_icon = require("helpers.app_icons")

local spaces = {}
local focused_workspace
local rendered_focus

for sid = 1, 9 do
  local id = tostring(sid)
  local space = sbar.add("item", "space." .. id, {
    position = "left",
    icon = {
      string = id,
      font = { family = settings.font, style = "Bold", size = 12.0 },
      color = colors.ws_fg,
      padding_left = 6,
      padding_right = 3,
    },
    label = {
      string = "",
      font = { family = settings.app_font, style = "Regular", size = 14.0 },
      color = colors.ws_fg,
      y_offset = -1,
      padding_right = 6,
    },
    background = { drawing = false },
  })

  space:subscribe("mouse.clicked", function()
    sbar.exec(settings.shell_path .. "aerospace workspace " .. id)
  end)
  spaces[id] = space
end

sbar.add("item", "sep.left", {
  position = "left",
  label = { string = "|", color = colors.dim, padding_left = 3, padding_right = 3 },
  icon = { drawing = false },
  background = { drawing = false },
})

local function update_icons(output, exit_code)
  if exit_code ~= 0 then
    io.stderr:write("Gagal membaca daftar jendela AeroSpace untuk SketchyBar.\n")
    return
  end

  local icons_by_space = {}
  local count_by_space = {}
  for sid = 1, 9 do
    icons_by_space[tostring(sid)] = {}
    count_by_space[tostring(sid)] = 0
  end

  for line in (output or ""):gmatch("[^\r\n]+") do
    local sid, app_name = line:match("^([^|]+)|(.+)$")
    if sid and icons_by_space[sid] and count_by_space[sid] < 3 then
      icons_by_space[sid][#icons_by_space[sid] + 1] = app_icon(app_name)
      count_by_space[sid] = count_by_space[sid] + 1
    end
  end

  local focus_changed = rendered_focus ~= nil and rendered_focus ~= focused_workspace
  local function apply()
    for sid = 1, 9 do
      local id = tostring(sid)
      local color = id == focused_workspace and colors.accent or colors.ws_fg
      spaces[id]:set({
        icon = { color = color },
        label = { string = table.concat(icons_by_space[id], " "), color = color },
      })
    end
  end

  rendered_focus = focused_workspace
  if focus_changed then
    sbar.animate("tanh", 8, apply)
  else
    apply()
  end
end

local function list_windows()
  sbar.exec(
    settings.shell_path .. "aerospace list-windows --monitor all --format '%{workspace}|%{app-name}'",
    update_icons
  )
end

local function refresh(env)
  if env and env.FOCUSED_WORKSPACE then
    focused_workspace = tostring(env.FOCUSED_WORKSPACE)
    list_windows()
    return
  end

  if focused_workspace then
    list_windows()
    return
  end

  sbar.exec(settings.shell_path .. "aerospace list-workspaces --focused", function(output, exit_code)
    if exit_code ~= 0 then
      io.stderr:write("Gagal membaca workspace fokus AeroSpace.\n")
      return
    end
    focused_workspace = (output or ""):match("^%s*(.-)%s*$")
    list_windows()
  end)
end

local driver = sbar.add("item", "space.driver", {
  position = "left",
  drawing = false,
  width = 0,
})
driver:subscribe({
  "rice_startup",
  "aerospace_workspace_change",
  "space_windows_change",
}, refresh)
