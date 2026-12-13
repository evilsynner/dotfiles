-- ── Status bar: Waybar ──────────────────────────────────────
-- Same look as on Sway, with Hyprland's own modules
-- (workspaces, resize mode, keyboard layout):
--   ~/.config/waybar/config.jsonc  (modules)
--   ~/.config/waybar/style.css     (style)

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
end)
