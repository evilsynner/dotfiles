-- ── Keyboard and touchpad ───────────────────────────────────
-- Laptop keyboard: Latin American first. Any other keyboard
-- (your external US one): US first. Switch with Win+Alt+Space
-- (see 40-apps.lua) or by clicking the layout on the bar.
-- Find device names with:  hyprctl devices

hl.config({
    input = {
        kb_layout    = "us,latam",
        -- Vim tip: make Caps Lock a second Escape
        -- kb_options = "caps:escape",
        repeat_rate  = 60,
        repeat_delay = 350,
        follow_mouse = 1,
        sensitivity  = 0,

        touchpad = {
            natural_scroll          = false,
            tap_to_click            = true,
            disable_while_typing    = true,
            middle_button_emulation = true,
        },
    },
})

hl.device({
    name      = "at-translated-set-2-keyboard",
    kb_layout = "latam,us",
})

-- Three fingers left / right: change workspace
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})
