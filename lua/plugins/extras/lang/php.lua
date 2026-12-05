---@diagnostic disable: missing-fields
local generator = require("plugins.extras.langspec"):new()

---@type LangConfig
local conf = {
  ft = "php",
  parsers = { -- nvim-treesitter: language parsers
    "php",
  },
}

if vim.fn.executable("php") == 1 then
  conf = vim.tbl_extend("force", conf, {
    -- NOTE: When the `composer` mirror is not synchronized, it may not match the version in `Mason` and cannot be installed.
    cmdtools = { -- mason.nvim: cmdline tools for LSP servers, formatters and linters
      "phpactor",
      "phpcs",
      "php-cs-fixer",
      "phpstan", -- https://phpactor.readthedocs.io/en/master/extensions/phpstan.html
    },
    lsp = {
      servers = { -- nvim-lspconfig: setup lspconfig servers
        phpactor = {},
      },
    },
    formatters = { -- conform.nvim
      "php_cs_fixer",
    },
    linters = { -- nvim-lint
      "phpcs",
      "phpstan",
    },
  } --[[@as LangConfig]])
end

return generator:generate(conf)
