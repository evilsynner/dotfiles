-- ============================================================
-- AUTOSTART — the same helpers as the Sway session.
-- Runs once when Hyprland starts (not on config reload).
-- ============================================================
local V = dofile(os.getenv("HOME") .. "/.config/hypr/vars.lua")
local S = V.scripts

hl.on("hyprland.start", function()
    -- Audio (Void has no systemd, so start it here)
    hl.exec_cmd("pipewire")

    -- Wallpaper (the marble one)
    hl.exec_cmd("swaybg -i " .. V.wallpaper .. " -m fill")

    -- wob: volume / brightness bar
    hl.exec_cmd("rm -f /tmp/wob && mkfifo /tmp/wob && tail -f /tmp/wob | wob")

    -- SwayNC: notifications + control center (Win + c)
    hl.exec_cmd("swaync")

    -- Clipboard history (Win + Shift + v)
    hl.exec_cmd("wl-paste --watch cliphist store")

    -- Warmer colours at night
    hl.exec_cmd("gammastep")

    -- Dark GTK apps and Fira Code (Hyprland has no settings daemon either)
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface font-name 'FiraCode Nerd Font Propo SemiBold 11'")

    -- 5 min idle: lock. 6 min: screen off. Lock before suspend.
    -- screen.sh turns the screen off/on.
    hl.exec_cmd("swayidle -w"
        .. " timeout 300 'swaylock -f'"
        .. " timeout 360 '" .. S .. "/screen.sh off' resume '" .. S .. "/screen.sh on'"
        .. " before-sleep 'swaylock -f'")
end)
