-- ============================================================
-- APPS AND SESSION (same keys as the Sway config)
--   Win + Return          terminal (kitty)
--   Win + Shift + Return  browser
--   Win + d               app launcher with icons
--   Win + Space           run a command
--   Win + c               control center (SwayNC)
--   Win + Shift + d       do not disturb on / off
--   Win + w               pick a Wi-Fi network
--   Win + Shift + v       clipboard history
--   Win + Alt + Space     switch keyboard layout (LATAM / US)
--   Win + Escape          lock screen
--   Win + Shift + q       close window
--   Win + Shift + c       reload Hyprland
--   Win + Shift + e       log out (asks first)
--   Win + Shift + s       screenshot of an area (also Shift+Print)
--   Print / Win + Print   screenshot of the whole screen
-- ============================================================
local V = dofile(os.getenv("HOME") .. "/.config/hypr/vars.lua")
local mod, S = V.mod, V.scripts
local run = hl.dsp.exec_cmd

hl.bind(mod .. " + Return",         run(V.terminal))
hl.bind(mod .. " + SHIFT + Return", run(V.browser))
hl.bind(mod .. " + D",              run(V.apps))
hl.bind(mod .. " + space",          run(V.menu))

hl.bind(mod .. " + C",          run("swaync-client -t -sw"))
hl.bind(mod .. " + SHIFT + D",  run("swaync-client -d -sw"))
hl.bind(mod .. " + W",          run(S .. "/wifi-menu.sh"))
hl.bind(mod .. " + SHIFT + V",  run(S .. "/clipboard.sh"))
hl.bind(mod .. " + ALT + space", run("hyprctl switchxkblayout all next"))

hl.bind(mod .. " + Escape",    run(S .. "/lock.sh"))
hl.bind(mod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + C", hl.dsp.reload_config())
hl.bind(mod .. " + SHIFT + E", run(S .. "/panel.sh logout"))

hl.bind("Print",               run(S .. "/screenshot.sh"))
hl.bind(mod .. " + Print",     run(S .. "/screenshot.sh"))
hl.bind("SHIFT + Print",       run(S .. "/screenshot.sh area"))
hl.bind(mod .. " + SHIFT + S", run(S .. "/screenshot.sh area"))
