local generator = require("plugins.extras.langspec"):new()

---@type LangConfig
---@diagnostic disable-next-line: missing-fields
local conf = {
  ft = { "typescript", "javascript", "typescriptreact", "javascriptreact" },
  parsers = { -- nvim-treesitter: language parsers
    "css",
    "html",
    "javascript",
    "jsdoc",
    "typescript",
    "tsx", -- typescriptreact
  },
}

if vim.fn.executable("node") == 1 then
  conf = vim.tbl_extend("force", conf, {
    cmdtools = { -- mason.nvim: cmdline tools for LSP servers, formatters and linters
      "css-lsp",
      "html-lsp",
      "vtsls",
      --- "typescript-language-server",
      -- "tsc",
      -- "firefox-debug-adapter",
      -- "prettier",
      "oxfmt",
      -- "eslint-lsp", -- pnpm install -g eslint
      "oxlint", -- Create .oxlintrc.json in the project root directory
    },
    lsp = {
      servers = { -- nvim-lspconfig: setup lspconfig servers
        --- 暂时使用 typescript
        tsc = { enabled = false },
        ts_ls = { enabled = false },
        ---@type lspconfig.settings.vtsls
        vtsls = {
          -- explicitly add default filetypes, so that we can extend
          -- them in related extras
          filetypes = {
            "javascript",
            "javascriptreact",
            "javascript.jsx",
            "typescript",
            "typescriptreact",
            "typescript.tsx",
          },
          settings = {
            typescript = {
              inlayHints = {
                enumMemberValues = { enabled = true },
                functionLikeReturnTypes = { enabled = false },
                parameterNames = {
                  enabled = "literals",
                  suppressWhenArgumentMatchesName = true,
                },
                parameterTypes = { enabled = true },
                propertyDeclarationTypes = { enabled = true },
                variableTypes = { enabled = false },
              },
            },
          },
        },
        cssls = {
          init_options = { provideFormatter = false },
          settings = {
            css = { validate = false },
          },
        },
        ---@type lspconfig.settings.oxlint
        oxlint = {
          root_dir = function(bufnr, on_dir)
            -- prefer the top-level oxlint config if it exists (monorepo support)
            local git = vim.fs.root(bufnr, ".git")
            local markers = { ".oxlintrc.json", ".oxlintrc.jsonc", "oxlint.config.ts" }
            local root = git and vim.fs.root(git, markers) or vim.fs.root(bufnr, markers)
            if root then
              on_dir(root)
            end
          end,
          settings = {
            fixKind = "all",
          },
        },
      },
    },
    formatters = { -- conform.nvim
      "oxfmt",
    },
    linters = { -- nvim-lint: linters
      "oxlint",
    },
  })
end

return generator:generate(conf)
