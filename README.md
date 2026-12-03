# Omarchy Hyprland config

My `~/.config/hypr` overrides for Omarchy:

- Shared workspaces across monitors (SUPER + 1-0 is global, not per-monitor)
- HyDE-style keys: SUPER + SHIFT + arrows resize, SUPER + V clipboard history
- Apps on SUPER + key: B browser, N editor, E email, Y YouTube

Install: copy the files into `~/.config/hypr/`, then run `hyprctl reload`.
- Bar workspace clicks/scroll also use the shared numbering
- Plays `~/Music/boot-sound.*` at login via `~/.local/bin/boot-sound` (script not included in this repo)
