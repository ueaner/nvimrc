local generator = require("plugins.extras.langspec"):new()

---@type LangConfig
---@diagnostic disable-next-line: missing-fields
local conf = {
  ft = "rust",
  parsers = { -- nvim-treesitter: language parsers
    "ron",
    "rust",
  },
}

if vim.fn.executable("cargo") == 1 then
  conf = vim.tbl_extend("force", conf, {
    cmdtools = { -- mason.nvim: cmdline tools for LSP servers, formatters and linters
      "rust-analyzer",
    },
    lsp = {
      servers = { -- nvim-lspconfig: setup lspconfig servers
        rust_analyzer = {
          -- Keep build artifacts of `checkOnSave` out of the project directory
          cmd_env = {
            CARGO_BUILD_TARGET_DIR = vim.env.CARGO_BUILD_TARGET_DIR or (vim.env.HOME .. "/.cache/cargo-build"),
          },
          settings = {
            -- Only check and completion but not build
            ["rust-analyzer"] = {
              cargo = {
                allTargets = false,
                buildScripts = {
                  enable = false,
                  rebuildOnSave = false,
                },
              },
              checkOnSave = true,
              procMacro = {
                enable = false,
                attributes = { enable = false },
              },
            },
          },
        },
      },
    },
  } --[[@as LangConfig]])
end

return generator:generate(conf)
