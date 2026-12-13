-- ============================================================
-- Shared values (like the `set $…` lines in the Sway config).
-- Every file in conf/ loads this with:
--   local V = dofile(os.getenv("HOME") .. "/.config/hypr/vars.lua")
-- ============================================================
local home = os.getenv("HOME")

return {
    mod = "SUPER",

    -- Vim directions; `dir` is what Hyprland's dispatchers expect
    keys = { left = "h", down = "j", up = "k", right = "l" },
    dir  = { left = "l", down = "d", up = "u", right = "r" },

    terminal = "kitty",
    browser  = "firefox-wayland",
    apps     = "wofi --show drun",   -- Win+d: apps with icons
    menu     = "wofi --show run",    -- Win+Space: run a command

    -- Hyprland's own scripts and wallpaper (nothing shared with Sway)
    scripts   = home .. "/.config/hypr/scripts",
    wallpaper = home .. "/.config/hypr/hellenic.jpg",
}
