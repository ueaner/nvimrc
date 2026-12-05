local generator = require("plugins.extras.langspec"):new()

---@type LangConfig
local conf = {
  ft = "toml",
  parsers = { -- nvim-treesitter: language parsers
    "toml",
  },
  cmdtools = { -- mason.nvim: cmdline tools for LSP servers, formatters and linters
    "taplo",
  },
  lsp = {
    servers = { -- nvim-lspconfig: setup lspconfig servers
      taplo = {
        filetypes = { "toml" },
        -- Also attach in non-git directories: git root, else the file's own directory.
        -- NOTE: don't `require("lspconfig.util")` at the top level of a spec file: lazy.nvim marks
        -- nvim-lspconfig as already on the rtp and loads it (plus mason, blink.cmp) at startup.
        ---@param bufnr integer
        ---@param on_dir fun(root: string)
        root_dir = function(bufnr, on_dir)
          on_dir(vim.fs.root(bufnr, ".git") or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
        end,
      },
    },
  },
}

return generator:generate(conf)
