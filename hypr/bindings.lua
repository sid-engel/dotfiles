-- Keep only your personal keybinding overrides here. Add new bindings or
-- use o.rebind so personal shortcuts replace stock bindings on the same key.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

------------------------------------------------------------------------------
-- Remove stock aliases for actions covered by Sid's ALT layout
------------------------------------------------------------------------------

for _, keys in ipairs({
  "SUPER + SPACE",
  "SUPER + CTRL + O", -- Menu: ALT+S
  "SUPER + SHIFT + code:201", -- Menu on keyboards with a dedicated key
  "SUPER + RETURN", -- Terminal: ALT+T
  "SUPER + SHIFT + RETURN", -- Browser: ALT+W
  "SUPER + SHIFT + B", -- Browser: ALT+W
  "SUPER + SHIFT + F", -- File manager: ALT+F
  "SUPER + SHIFT + O", -- Obsidian: ALT+O
  "SUPER + SHIFT + M", -- Music: ALT+M
  "SUPER + CTRL + L", -- Lock: ALT+Escape
  "SUPER + Q", -- Close window: ALT+Q
  "F9", -- Legacy stock push-to-talk: ALT+D
  "ALT + Alt_R", -- Stock push-to-talk: ALT+D
  "ISO_Level3_Shift", -- AltGr stock push-to-talk: ALT+D
  "SUPER + CTRL + T", -- Duplicate Theme menu; keep SUPER+CTRL+SHIFT+Space
  "SUPER + CTRL + W", -- Duplicate Background switcher; keep SUPER+CTRL+Space
  "SUPER + ALT + SPACE",
  "SHIFT + ALT + L",
  "SUPER + W",
  "SUPER + LEFT",
  "SUPER + RIGHT",
  "SUPER + UP",
  "SUPER + DOWN",
  "SUPER + ALT + F",
  "SUPER + ESCAPE",
  "SUPER + T",
  "SUPER + G",
  "SUPER + F",
}) do
  hl.unbind(keys)
end

for workspace = 1, 10 do
  local key = "code:" .. tostring(workspace + 9)
  hl.unbind("SUPER + " .. key)
  hl.unbind("SUPER + SHIFT + " .. key)
end

------------------------------------------------------------------------------
-- SID'S BINDS
-- Modifier: ALT. Personal bindings always win over stock bindings.
------------------------------------------------------------------------------

local mod = "ALT"

-- Core app launches
o.rebind(mod .. " + Q", "Close window", hl.dsp.window.close())
o.rebind(mod .. " + T", "Terminal", { omarchy = "terminal" })
o.rebind(mod .. " + S", "Omarchy menu", "omarchy-menu toggle")
o.rebind(mod .. " + W", "Firefox", "firefox")
o.rebind(mod .. " + F", "File manager", { omarchy = "files" })
o.rebind(mod .. " + O", "Obsidian", { launch = "obsidian" })
o.rebind(mod .. " + M", "Omarchy Spotify", "omarchy shell -q quickshell.spotify.player toggleFullPlayer")
o.rebind(mod .. " + ESCAPE", "Lock system", "omarchy-system-lock")

-- Dictation (push-to-talk: hold to record, release to transcribe)
o.rebind(mod .. " + D", "Start dictation (push-to-talk)", "voxtype record start")
-- Keep the press binding when adding its matching release action.
o.bind(mod .. " + D", "Stop dictation (push-to-talk)", "voxtype record stop", { release = true })

-- Toggle float + center current window
o.rebind(mod .. " + I", "Toggle float + center", function()
  hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
  hl.dispatch(hl.dsp.window.center())
end)

-- Focus movement (HJKL)
o.rebind(mod .. " + H", "Focus left", hl.dsp.focus({ direction = "l" }))
o.rebind(mod .. " + J", "Focus right", hl.dsp.focus({ direction = "r" }))
o.rebind(mod .. " + K", "Focus up", hl.dsp.focus({ direction = "u" }))
o.rebind(mod .. " + L", "Focus down", hl.dsp.focus({ direction = "d" }))

-- Workspace switching / move window to workspace
for workspace = 1, 10 do
  local key = "code:" .. tostring(workspace + 9)
  o.rebind(mod .. " + " .. key, "Switch to workspace " .. workspace, hl.dsp.focus({ workspace = tostring(workspace) }))
  o.rebind(mod .. " + SHIFT + " .. key, "Move window to workspace " .. workspace, hl.dsp.window.move({ workspace = tostring(workspace) }))
end

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
end
