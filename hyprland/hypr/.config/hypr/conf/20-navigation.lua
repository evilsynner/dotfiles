-- ============================================================
-- VIM-STYLE NAVIGATION (same keys as the Sway config)
--   Win + h/j/k/l          focus window
--   Win + Shift + h/j/k/l  move window
--   Win + Ctrl + h/j/k/l   resize window (hold to repeat)
--   Win + r                resize mode: h/j/k/l, Shift = bigger, Esc out
--   Win + v / Win + s      next window to the right / below
--                          (like Vim :vsplit / :split)
--   Win + e                flip the split (side by side <-> stacked)
--   Win + t                tabbed group on / off
--   Win + f                fullscreen      Win + Shift + Space  floating
-- Arrow keys work for focus and move too.
-- ============================================================
local V = dofile(os.getenv("HOME") .. "/.config/hypr/vars.lua")
local mod = V.mod

-- Resize steps in pixels, per direction (x, y)
local function step(side, px)
    return ({
        left  = { x = -px, y = 0 },
        right = { x = px,  y = 0 },
        up    = { x = 0,   y = -px },
        down  = { x = 0,   y = px },
    })[side]
end

local arrows = { left = "left", down = "down", up = "up", right = "right" }

for side, key in pairs(V.keys) do
    local d = V.dir[side]

    -- Focus and move: h/j/k/l and arrows
    hl.bind(mod .. " + " .. key,                hl.dsp.focus({ direction = d }))
    hl.bind(mod .. " + " .. arrows[side],       hl.dsp.focus({ direction = d }))
    hl.bind(mod .. " + SHIFT + " .. key,        hl.dsp.window.move({ direction = d }))
    hl.bind(mod .. " + SHIFT + " .. arrows[side], hl.dsp.window.move({ direction = d }))

    -- Resize directly, like Alt+h/j/k/l in Neovim / kitty / tmux
    local s = step(side, 20)
    hl.bind(mod .. " + CTRL + " .. key,
        hl.dsp.window.resize({ x = s.x, y = s.y, relative = true }), { repeating = true })
end

-- ── Resize mode (a Vim-like mode: enter, adjust, Esc out) ───
hl.bind(mod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
    for side, key in pairs(V.keys) do
        local small, big = step(side, 10), step(side, 50)
        hl.bind(key,              hl.dsp.window.resize({ x = small.x, y = small.y, relative = true }), { repeating = true })
        hl.bind(arrows[side],     hl.dsp.window.resize({ x = small.x, y = small.y, relative = true }), { repeating = true })
        hl.bind("SHIFT + " .. key, hl.dsp.window.resize({ x = big.x, y = big.y, relative = true }), { repeating = true })
    end
    hl.bind("Escape",      hl.dsp.submap("reset"))
    hl.bind("Return",      hl.dsp.submap("reset"))
    hl.bind(mod .. " + R", hl.dsp.submap("reset"))
end)

-- ── Splits and layouts ──────────────────────────────────────
hl.config({ dwindle = { preserve_split = true } })   -- needed for Win+e

hl.bind(mod .. " + V", hl.dsp.layout("preselect r"))   -- next window to the right
hl.bind(mod .. " + S", hl.dsp.layout("preselect d"))   -- next window below
hl.bind(mod .. " + E", hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + T", hl.dsp.group.toggle())          -- tabbed group
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mod .. " + SHIFT + space", hl.dsp.window.float({ action = "toggle" }))

-- Win + drag moves a window, Win + right-drag resizes it
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
