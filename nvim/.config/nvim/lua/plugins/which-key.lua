-- ============================================================
-- WHICH-KEY — press <leader> and wait: shows every mapping.
-- Very handy on the phone, where you can't keep a cheatsheet open.
-- Group names below; the mappings themselves come from each
-- plugin's `desc`.
-- ============================================================
return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        preset = "helix",
        -- "➜" (the default) isn't in Fira Code and shows as a box
        icons = { separator = "→" },
        spec = {
            { "<leader>c", group = "code / LSP" },
            { "<leader>d", group = "debug" },
            { "<leader>e", group = "explorer", icon = { icon = "󰙅", color = "blue" } },
            { "<leader>f", group = "find" },
            { "<leader>g", group = "git" },
            { "<leader>i", group = "REPL", icon = { icon = "󰞷", color = "green" } },
            { "<leader>j", group = "java", icon = { icon = "", color = "orange" } },
            { "<leader>q", group = "session" },
            { "<leader>jt", group = "java tests", icon = { icon = "󰙨", color = "yellow" } },
            { "<leader>jx", group = "java extract", icon = { icon = "󰏫", color = "purple" } },
            { "<leader>r", group = "run", icon = { icon = "󰐊", color = "green" } },
            { "<leader>t", group = "tabs" },
            { "<leader>w", group = "windows" },
        },
    },
}
