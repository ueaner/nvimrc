local generator = require("plugins.extras.langspec"):new()

---@type LangConfig
local conf = {
  ft = "python",
  parsers = { -- nvim-treesitter: language parsers
    "python",
  },
  cmdtools = { -- mason.nvim: cmdline tools for LSP servers, formatters and linters
    -- "ty",
    "basedpyright",
    -- "pyright",
    -- "mypy",
    "ruff",
  },
  lsp = {
    servers = {
      basedpyright = {
        settings = {
          python = {
            analysis = {
              autoImportCompletions = true,
              typeCheckingMode = "basic", -- strict
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "workspace", -- openFilesOnly
            },
          },
        },
      },
      -- ty 默认支持自动导入和库代码类型解析，无需手动开启
      -- ty = { -- type checker
      --   diagnosticMode = "workspace",
      -- },
      ruff = { -- linter
        init_options = {
          settings = {
            args = { "--max-line-length=140" },
          },
        },
        keys = {
          { "<leader>ci", U.lsp.action["source.organizeImports"], desc = "Organize Imports" },
        },
      },
    },
  },
  formatters = { -- conform.nvim
    -- To fix auto-fixable lint errors.
    "ruff_fix",
    -- To run the Ruff formatter.
    "ruff_format",
    -- To organize the imports.
    "ruff_organize_imports",
  },
  linters = { -- nvim-lint
    -- "mypy",
  },
}

return generator:generate(conf)
