-- ============================================================
-- Hyprland — entry point only. Same layout as the Sway config,
-- but a fully separate setup (~/.dotfiles/hyprland/):
-- shared values live in vars.lua; everything else is in conf/,
-- loaded in this order:
--   10-input.lua       keyboard layouts, touchpad
--   20-navigation.lua  Vim-style focus / move / resize / splits
--   30-workspaces.lua  workspaces 1-20, next/previous, scratchpad
--   40-apps.lua        launchers, screenshots, lock, session
--   50-media.lua       volume, brightness, music keys
--   60-look.lua        colours, gaps, blur, animations, cursor
--   70-rules.lua       floating windows etc.
--   80-bar.lua         Waybar
--   90-autostart.lua   programs started with Hyprland
-- To add something, create a new numbered file in conf/ and add
-- it to the list below. Hyprland reloads on save.
--
-- Each require() runs on its own, so a mistake in one file only
-- stops that file; the others still load.
-- ============================================================

require("conf.10-input")
require("conf.20-navigation")
require("conf.30-workspaces")
require("conf.40-apps")
require("conf.50-media")
require("conf.60-look")
require("conf.70-rules")
require("conf.80-bar")
require("conf.90-autostart")
