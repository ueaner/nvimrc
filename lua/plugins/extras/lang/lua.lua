return {

  -- add language parsers to treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "lua",
        "luadoc",
        "luap",
      })
    end,
  },

  -- cmdline tools for LSP servers, formatters and linters
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "lua-language-server",
        -- "stylua",
        -- "selene", -- linter
      })
    end,
  },

  -- setup lspconfig servers
  {
    "neovim/nvim-lspconfig",
    ---@type PluginLspOpts
    opts = {
      -- server cmdline will be automatically installed with mason and loaded with lspconfig
      ---@type table<string, vim.lsp.Config>
      servers = { -- nvim-lspconfig: setup lspconfig servers
        lua_ls = {
          -- mason = false, -- set to false if you don't want this server to be installed with mason
          settings = {
            -- https://github.com/LuaLS/lua-language-server/blob/master/doc/zh-cn/config.md
            Lua = {
              runtime = {
                version = "LuaJIT",
              },
              workspace = {
                library = {
                  -- Make the server aware of Neovim runtime files
                  ---@diagnostic disable: assign-type-mismatch
                  vim.fn.expand("$VIMRUNTIME/lua/vim"),
                  vim.fn.expand("$HOME/.config/luameta"),
                  ---@diagnostic enable: assign-type-mismatch
                },
                checkThirdParty = false,
                -- Skip files larger than 1000KB when preloading
                preloadFileSize = 1000,
              },
              type = {
                castNumberToInteger = true,
              },
              doc = {
                privateName = { "^_" },
              },
              diagnostics = {
                enable = false,
                -- See https://github.com/folke/lazydev.nvim/discussions/42
                -- With lazydev you should defintely not configure any globals.
                -- globals = {
                --   "vim",
                --   "require",
                -- },
                disable = { "missing-fields", "incomplete-signature-doc", "trailing-space" },
              },
              format = { -- Use stylua instead of EmmyLuaCodeStyle
                enable = false,
              },
              completion = {
                enable = true,
              },
              hint = {
                enable = true,
              },
              hover = {
                enable = true,
              },
              codeLens = {
                enable = false,
              },
              semantic = {
                enable = false,
              },
              addonManager = {
                enable = false,
              },
            }, -- end Lua
          },
        },
      },
    },
  },

  -- setup formatter
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
      },
    },
  },

  {
    "folke/lazydev.nvim",
    ft = "lua",
    cmd = "LazyDev",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
        { path = "lazy.nvim", words = { "LazyUtil" } },
        { path = "snacks.nvim", words = { "Snacks" } },
        { path = "U", words = { "U" } },
      },
    },
  },

  -- Add lazydev source to blink.cmp
  {
    "saghen/blink.cmp",
    optional = true,
    opts = {
      sources = {
        per_filetype = {
          lua = { inherit_defaults = true, "lazydev" },
        },
        providers = {
          lazydev = {
            name = "LazyDev",
            module = "lazydev.integrations.blink",
            score_offset = 100, -- show at a higher priority than lsp
          },
        },
      },
    },
  },
}
