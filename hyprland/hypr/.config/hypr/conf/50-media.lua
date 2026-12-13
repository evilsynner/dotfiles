-- ── Volume, brightness and media keys ───────────────────────
-- Same commands as Sway, so the wob bar shows the level.
-- "locked" keeps them working on the lock screen; "repeating"
-- lets you hold the key.
local run = hl.dsp.exec_cmd
local held = { locked = true, repeating = true }

-- Brightness (shows the wob bar)
hl.bind("XF86MonBrightnessDown", run("brightnessctl set 5%- | sed -En 's/.*\\(([0-9]+)%\\).*/\\1/p' > /tmp/wob"), held)
hl.bind("XF86MonBrightnessUp",   run("brightnessctl set +5% | sed -En 's/.*\\(([0-9]+)%\\).*/\\1/p' > /tmp/wob"), held)

-- Volume (shows the wob bar)
hl.bind("XF86AudioMute",        run("pactl set-sink-mute @DEFAULT_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioRaiseVolume", run("pactl set-sink-volume @DEFAULT_SINK@ +5% && pamixer --get-volume > /tmp/wob"), held)
hl.bind("XF86AudioLowerVolume", run("pactl set-sink-volume @DEFAULT_SINK@ -5% && pamixer --get-volume > /tmp/wob"), held)
hl.bind("XF86AudioMicMute",     run("pactl set-source-mute @DEFAULT_SOURCE@ toggle"), { locked = true })

-- Media keys: any player (browser, Spotify, mpv…)
hl.bind("XF86AudioPlay",  run("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", run("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext",  run("playerctl next"),       { locked = true })
hl.bind("XF86AudioPrev",  run("playerctl previous"),   { locked = true })
