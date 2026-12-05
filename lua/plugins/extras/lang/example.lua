-- stylua: ignore
if true then return {} end

return {

  -- add language parsers to treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "go",
        "gomod",
        "gowork",
      })
    end,
  },

  -- cmdline tools for LSP servers, formatters and linters
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "gopls",
        "goimports",
        "gofumpt",
        "golangci-lint",
        "golangci-lint-langserver", -- Wraps golangci-lint as a language server
        --"staticcheck",
      })
    end,
  },

  -- setup lspconfig servers
  {
    "neovim/nvim-lspconfig",
    ---@class PluginLspOpts
    opts = {
      -- server cmdline will be automatically installed with mason and loaded with lspconfig
      ---@type table<string, vim.lsp.Config>
      servers = {
        gopls = {
          gofumpt = true, -- formatter, default "goimports"
          usePlaceholders = true,
          analyses = {
            nilness = true,
            unusedparams = true,
            unusedwrite = true,
          },
        },
        golangci_lint_ls = {}, -- linter
      },
    },
  },
}
