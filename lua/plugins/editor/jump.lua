return {
  -- quickly jump, enhanced f, t, F, T, /, ?, s, S motions
  -- `S` (flash treesitter) selects syntax nodes, e.g. `vS`, `dS`, `yS`
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    vscode = true,
    ---@type Flash.Config
    opts = {
      modes = {
        char = {
          keys = { "f", "F", "t", "T" },
          char_actions = function(motion)
            return {
              -- clever-f style
              [motion:lower()] = "next",
              [motion:upper()] = "prev",
            }
          end,
        },
      },
    },
  },
}
