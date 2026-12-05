return {
  -- statusline
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function()
      -- PERF: No need for lualine require under lazyvim
      local lualine_require = require("lualine_require")
      lualine_require.require = require

      local icons = U.config.icons

      return {
        options = {
          theme = "auto",
          globalstatus = vim.o.laststatus == 3,
          disabled_filetypes = { statusline = { "dashboard", "alpha" } },
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch" },
          lualine_c = {
            {
              "diagnostics",
              symbols = {
                error = icons.diagnostics.Error,
                warn = icons.diagnostics.Warn,
                info = icons.diagnostics.Info,
                hint = icons.diagnostics.Hint,
              },
            },
            { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
            { "filename", path = 1 },
            -- breadcrumbs: current code context
            { "aerial", sep = " ", depth = 5, dense = false, colored = true },
          },
          lualine_x = {
            {
              require("lazy.status").updates,
              cond = require("lazy.status").has_updates,
              color = { fg = U.ui.fg("Special") },
            },
            {
              "diff",
              symbols = {
                added = icons.git.added,
                modified = icons.git.modified,
                removed = icons.git.removed,
              },
              source = function()
                ---@type table<string, number|string>
                local gitsigns = vim.b.gitsigns_status_dict
                if gitsigns then
                  return {
                    added = gitsigns.added,
                    modified = gitsigns.changed,
                    removed = gitsigns.removed,
                  }
                end
              end,
            },
          },

          lualine_y = {
            { "progress", padding = { left = 1, right = 1 }, separator = "" },
            { "location", padding = { left = 0, right = 1 } },
          },

          -- Show current time in tmux statusline
          lualine_z = {
            function()
              return vim.fn.line("$")
            end,
          },
        },
        -- buffer line (replaces bufferline.nvim)
        tabline = {
          lualine_a = {
            {
              "buffers",
              mode = 2, -- buffer name + buffer index (use `:LualineBuffersJump <n>` / `<leader>b<n>`)
              max_length = function()
                return vim.o.columns - 10
              end,
              symbols = { modified = " ●", alternate_file = "", directory = "" },
              filetype_names = {
                ["neo-tree"] = "Neo-tree",
                aerial = "Outline",
                ["codediff-explorer"] = "CodeDiff",
                fzf = "FzfLua",
                lazy = "Lazy",
                mason = "Mason",
                oil = "Oil",
              },
            },
          },
          lualine_z = { { "tabs", cond = function() return #vim.api.nvim_list_tabpages() > 1 end } },
        },
        -- https://github.com/nvim-lualine/lualine.nvim#available-extensions
        -- https://github.com/nvim-lualine/lualine.nvim/blob/master/lua/lualine/extensions
        extensions = { "lazy", "mason", "neo-tree", "aerial", "quickfix", "man", "oil", "fzf" },
      }
    end,
  },
}
