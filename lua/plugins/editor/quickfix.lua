return {
  -- nicer quickfix/loclist: aligned, highlighted, expandable context, editable (`:w` applies edits)
  {
    "stevearc/quicker.nvim",
    ft = "qf",
    init = function()
      -- The first quickfix window is rendered before `ft = "qf"` loads the plugin; pointing
      -- 'quickfixtextfunc' at quicker lets lazy.nvim auto-load it on first use instead.
      vim.o.quickfixtextfunc = "v:lua.require'quicker.display'.quickfixtextfunc"
    end,
    ---@module "quicker"
    ---@type quicker.SetupOptions
    opts = {
      keys = {
        { ">", function() require("quicker").expand({ before = 2, after = 2, add_to_existing = true }) end, desc = "Expand quickfix context" },
        { "<", function() require("quicker").collapse() end, desc = "Collapse quickfix context" },
      },
    },
  },
}
