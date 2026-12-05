return {
  -- ui components
  { "MunifTanjim/nui.nvim", lazy = true },

  {
    "snacks.nvim",
    opts = {
      bigfile = { enabled = true }, -- disable treesitter/LSP/etc. for huge or minified files (> 1.5MB)
      indent = { enabled = false }, -- indent guides are drawn by indent-blankline.nvim
      input = { enabled = true }, -- vim.ui.input (vim.ui.select is provided by fzf-lua)
      notifier = { enabled = true },
      scope = { enabled = true }, -- scope textobjects `ii`/`ai` and jumps `[i`/`]i`
      scroll = { enabled = true },
      statuscolumn = { enabled = false }, -- we set this in options.lua
      toggle = { map = U.safe_keymap_set },
      words = { enabled = true },
    },
  },
}
