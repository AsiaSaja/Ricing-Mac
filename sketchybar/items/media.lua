local colors = require("colors")
local settings = require("settings")

local media = sbar.add("item", "media", {
  position = "right",
  drawing = false,
  update_freq = settings.media_update_freq,
  icon = {
    string = "",
    font = { family = settings.font, style = "Bold", size = 12.0 },
    color = colors.fg2,
  },
  label = { drawing = false },
  popup = {
    drawing = false,
    background = {
      color = 0xf516233a,
      corner_radius = 12,
      border_width = 1,
      border_color = 0x557fb2f0,
      padding_left = 8,
      padding_right = 8,
      shadow = { drawing = false },
    },
    y_offset = 8,
    horizontal = true,
    align = "center",
    x_offset = 0,
  },
})

local title = sbar.add("item", "media.title", {
  position = "popup.media",
  width = 190,
  label = {
    string = "—",
    width = 170,
    max_chars = 23,
    align = "left",
    color = colors.fg,
    font = { family = settings.font, style = "Medium", size = 12.0 },
    padding_left = 7,
    padding_right = 5,
  },
  background = { drawing = false },
})

local artist = sbar.add("item", "media.artist", {
  position = "popup.media",
  width = 78,
  label = {
    string = "—",
    width = 60,
    max_chars = 9,
    align = "left",
    color = colors.fg2,
    font = { family = settings.font, style = "Medium", size = 11.0 },
    padding_left = 3,
    padding_right = 3,
  },
  background = { drawing = false },
})

local function action_item(name, icon, color, command, label, background_color)
  local item = sbar.add("item", name, {
    position = "popup.media",
    width = 32,
    padding_left = 1,
    padding_right = 1,
    icon = {
      string = icon,
      color = color,
      width = 16,
      align = "center",
      padding_left = 0,
      padding_right = 0,
    },
    label = {
      string = label,
      drawing = false,
      color = colors.fg2,
      font = { family = settings.font, style = "Medium", size = 12.0 },
    },
    background = {
      drawing = background_color ~= nil,
      color = background_color or colors.transparent,
      corner_radius = 13,
      height = 26,
    },
  })

  item:subscribe("mouse.clicked", function()
    sbar.exec(settings.shell_path .. "nowplaying-cli " .. command, function(_, exit_code)
      if exit_code ~= 0 then
        io.stderr:write("Perintah media gagal: " .. command .. "\n")
        return
      end
      sbar.trigger("media_refresh")
    end)
  end)
  return item
end

action_item("media.prev", "", colors.fg2, "previous", "Sebelumnya", 0x33162233)
local play = action_item(
  "media.play",
  "",
  colors.accent,
  "togglePlayPause",
  "Jeda"
)
action_item("media.next", "", colors.fg2, "next", "Berikutnya", 0x33162233)

local last_state

local function trim(value)
  return (value or ""):gsub("^%s+", ""):gsub("%s+$", "")
end

local function truncate(value, limit)
  local length = utf8.len(value)
  if not length or length <= limit then
    return value
  end
  local cutoff = utf8.offset(value, limit)
  return value:sub(1, cutoff - 1) .. "…"
end

local function update()
  sbar.exec(
    settings.shell_path .. "nowplaying-cli get title artist playbackRate",
    function(output, exit_code)
      if exit_code ~= 0 then
        io.stderr:write("nowplaying-cli gagal membaca informasi media.\n")
        return
      end

      local values = {}
      for line in (output or ""):gmatch("[^\r\n]+") do
        values[#values + 1] = trim(line)
        if #values == 3 then
          break
        end
      end

      local track_title = values[1] or ""
      local track_artist = values[2] or ""
      local playback_rate = values[3] or ""
      if track_title == "" or track_title == "null" then
        if last_state ~= "__no_media__" then
          last_state = "__no_media__"
          media:set({ drawing = false, popup = { drawing = false } })
        end
        return
      end

      if track_artist == "" or track_artist == "null" then
        track_artist = "—"
      end

      local state = track_title .. "\31" .. track_artist .. "\31" .. playback_rate
      if state == last_state then
        return
      end
      last_state = state

      local paused = playback_rate == "0" or playback_rate == "0.0" or playback_rate == "0.000000"
      media:set({ drawing = true })
      title:set({ label = { string = truncate(track_title, 23) } })
      artist:set({ label = { string = truncate(track_artist, 9) } })
      play:set({
        icon = { string = paused and "" or "", color = colors.accent },
        label = { string = paused and "Putar" or "Jeda" },
      })
    end
  )
end

media:subscribe({
  "rice_startup",
  "media_change",
  "music_change",
  "spotify_change",
  "media_refresh",
  "routine",
}, update)

media:subscribe("mouse.clicked", function()
  local query = media:query()
  local popup = query and query.popup
  local current = popup and popup.drawing
  local show = current ~= true and current ~= "on"
  sbar.animate("tanh", 8, function()
    media:set({ popup = { drawing = show } })
  end)
end)
