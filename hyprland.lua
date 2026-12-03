-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- Shared (global) workspaces across all monitors instead of Omarchy's
-- per-monitor blocks (1-10, 11-20, ...). Stop Omarchy from renumbering
-- workspaces into per-monitor blocks on reload/monitor changes.
-- Bindings for SUPER + 1-0 live in hypr/bindings.lua.
o.workspaces.reconcile = function() end

-- The bar calls these when you click or scroll workspaces. Make them global
-- too: slot N is simply workspace N, wherever it lives.
o.workspaces.workspace_id = function(_, slot) return slot end
o.workspaces.focus = function(slot)
  return function() hl.dispatch(hl.dsp.focus({ workspace = tostring(slot) })) end
end
o.workspaces.move_window = function(slot, follow)
  return function()
    hl.dispatch(hl.dsp.window.move({ workspace = tostring(slot), follow = follow ~= false }))
  end
end
o.workspaces.move_to_monitor = function(direction)
  return hl.dsp.workspace.move({ monitor = direction })
end

-- Keep the bar's per-monitor block file empty so every bar shows 1-10.
do
  local f = io.open((os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")) .. "/omarchy/monitor-workspaces", "w")
  if f then f:close() end
end
