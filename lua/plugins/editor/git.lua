return {
  -- git signs: change markers in the gutter, hunk preview/stage/reset, inline blame
  {
    "lewis6991/gitsigns.nvim",
    event = "LazyFile",
    opts = {},
  },

  -- diff/review workspace (opens in a new tab): VSCode-style diffs, stage/discard hunks,
  -- PRs (`:CodeDiff pr 123`), history, merge conflicts. Native diff lib is auto-downloaded on first use.
  {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    opts = {
      keymaps = {
        -- `o` opens the diff like `<CR>` (by default `o` falls through to Vim and errors: E21 not modifiable)
        explorer = { select = { "<CR>", "o" } },
        history = { select = { "<CR>", "o" } },
      },
    },
  },
}
