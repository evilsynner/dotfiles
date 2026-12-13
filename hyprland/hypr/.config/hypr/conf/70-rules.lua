-- ── Per-app rules ───────────────────────────────────────────
-- Find an app's class with:  hyprctl clients

-- Settings windows open floating and centred
for _, app in ipairs({
    "blueman-manager",
    "pavucontrol",
    "org.gnome.Nautilus",
    "wdisplays",
    "system-config-printer",
    "nm-connection-editor",
}) do
    hl.window_rule({
        name   = "float-" .. app,
        match  = { class = ".*" .. app:gsub("%.", "\\.") .. ".*" },
        float  = true,
        center = true,
    })
end

-- Don't auto-lock or turn the screen off while something is fullscreen
hl.window_rule({
    name         = "no-idle-fullscreen",
    match        = { class = ".*" },
    idle_inhibit = "fullscreen",
})

-- Ignore apps that try to maximize themselves (keeps tiling tidy)
hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland apps
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

-- Blur behind Waybar's pills
hl.layer_rule({ match = { namespace = "waybar" }, blur = true })
