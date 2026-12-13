-- ============================================================
-- WORKSPACES (same keys as the Sway config)
--   Win + 1..0              go to workspace 1-10
--   Win + Ctrl + 1..0       go to workspace 11-20
--   Win + Shift + 1..0      move window to workspace 1-10
--   Win + Ctrl+Shift + 1..0 move window to workspace 11-20
--   Win + n / Win + p       next / previous workspace
--   Win + Tab               back to the last workspace (like Vim C-^)
--   Win + scroll            through workspaces
--   Win + Shift + -         hide window in the scratchpad
--   Win + -                 show / hide the scratchpad
-- ============================================================
local V = dofile(os.getenv("HOME") .. "/.config/hypr/vars.lua")
local mod = V.mod

for i = 1, 10 do
    local key = tostring(i % 10)   -- workspace 10 is on the 0 key
    hl.bind(mod .. " + " .. key,                  hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + CTRL + " .. key,           hl.dsp.focus({ workspace = i + 10 }))
    hl.bind(mod .. " + SHIFT + " .. key,          hl.dsp.window.move({ workspace = i }))
    hl.bind(mod .. " + CTRL + SHIFT + " .. key,   hl.dsp.window.move({ workspace = i + 10 }))
end

hl.bind(mod .. " + N",   hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + P",   hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mod .. " + Tab", hl.dsp.focus({ workspace = "previous" }))

hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Scratchpad = Hyprland's "special workspace"
hl.bind(mod .. " + SHIFT + minus", hl.dsp.window.move({ workspace = "special:scratchpad" }))
hl.bind(mod .. " + minus",         hl.dsp.workspace.toggle_special("scratchpad"))
