return {
  {
    "vague-theme/vague.nvim",
    lazy = false,    -- Load immediately on startup
    priority = 1000, -- Load before all other start plugins
    opts = {
      -- No background of its own, so kitty's frosted glass shows
      -- through Neovim too. Set to false for a solid background.
      transparent = true,
      -- on_highlights = function(hl, colors)
      --   hl.Comment = { fg = colors.comment, italic = true }
      -- end,
    },
    config = function(_, opts)
      require("vague").setup(opts)
      vim.cmd.colorscheme("vague")
    end,
  },
}
