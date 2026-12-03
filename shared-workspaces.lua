-- Shared (global) workspaces across all monitors instead of Omarchy's
-- per-monitor blocks (1-10, 11-20, ...). Stop Omarchy from renumbering
-- workspaces into per-monitor blocks on reload/monitor changes.
-- Bindings for SUPER + 1-0 live in hypr/bindings.lua.
o.workspaces.reconcile = function() end

-- The bar calls these when you click or scroll workspaces. Make them global
-- too: slot N is simply workspace N, wherever it lives.
o.workspaces.workspace_id = function(_, slot) return slot end
-- Put the cursor on the focused monitor if it was left on the other one
-- (Hyprland skips its own warp while the cursor is hidden by a key press).
local function cursor_to_focused_monitor()
  local m = hl.get_active_monitor()
  local here = hl.get_monitor_at_cursor()
  if not m or (here and here.name == m.name) then return end
  local s = (m.scale and m.scale > 0) and m.scale or 1
  hl.dispatch(hl.dsp.cursor.move({ x = math.floor(m.x + m.width / s / 2), y = math.floor(m.y + m.height / s / 2) }))
end

o.workspaces.focus = function(slot)
  return function()
    hl.dispatch(hl.dsp.focus({ workspace = tostring(slot) }))
    cursor_to_focused_monitor()
  end
end
o.workspaces.move_window = function(slot, follow)
  return function()
    hl.dispatch(hl.dsp.window.move({ workspace = tostring(slot), follow = follow ~= false }))
    if follow ~= false then cursor_to_focused_monitor() end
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
