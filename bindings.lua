-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

-- Shared workspaces: SUPER + N goes to the same workspace N on every monitor
-- (replaces Omarchy's per-monitor workspace bindings).
for workspace = 1, 10 do
  local key = "code:" .. tostring(workspace + 9)
  local ws = tostring(workspace)
  o.rebind("SUPER + " .. key, "Switch to workspace " .. ws, hl.dsp.focus({ workspace = ws }))
  o.rebind("SUPER + SHIFT + " .. key, "Move window to workspace " .. ws, hl.dsp.window.move({ workspace = ws, follow = true }))
  o.rebind("SUPER + SHIFT + ALT + " .. key, "Move window silently to workspace " .. ws, hl.dsp.window.move({ workspace = ws, follow = false }))
end

for _, dir in ipairs({ "l", "r", "u", "d" }) do
  local key = ({ l = "LEFT", r = "RIGHT", u = "UP", d = "DOWN" })[dir]
  o.rebind("SUPER + SHIFT + ALT + " .. key, "Move workspace to " .. key:lower() .. " monitor", hl.dsp.workspace.move({ monitor = dir }))
end

-- HyDE-style resize: SUPER + SHIFT + arrows (hold to keep resizing).
-- Replaces Omarchy's default "Swap window" on these keys.
o.rebind("SUPER + SHIFT + RIGHT", "Resize window right", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { repeating = true })
o.rebind("SUPER + SHIFT + LEFT", "Resize window left", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true })
o.rebind("SUPER + SHIFT + UP", "Resize window up", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true })
o.rebind("SUPER + SHIFT + DOWN", "Resize window down", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { repeating = true })

-- HyDE-style clipboard history on SUPER + V (replaces Omarchy's "Universal paste").
o.rebind("SUPER + V", "Clipboard manager", { panel = "omarchy.clipboard" })

-- HyDE-style: open apps with SUPER + key (SUPER + SHIFT + key still works too).
o.bind("SUPER + B", "Browser", { omarchy = "browser" })
o.bind("SUPER + N", "Editor", { omarchy = "editor" })
o.bind("SUPER + E", "Email", { webapp = "https://app.hey.com" })
o.bind("SUPER + Y", "YouTube", { webapp = "https://youtube.com/" })
