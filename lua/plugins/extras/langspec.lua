---@class LangConfig
---@field ft string|string[]
---@field parsers string[]
---@field cmdtools string[]
---@field lsp LangConfig.lsp
---@field formatters string[]|table<string, conform.FormatterUnit[]>
---@field linters string[]|table<string, string[]>

---@class LangConfig.lsp
---@field servers table<string, vim.lsp.Config>
---@field setup table<string, fun(server:string, opts:vim.lsp.Config):boolean?>

---@class LangSpec
---@field defaults LangConfig
---@field plugin_specs LazyPluginSpec[]
---@field append fun(self: LangSpec, ...: LazyPluginSpec): LangSpec
---@field prepend fun(self: LangSpec, ...: LazyPluginSpec): LangSpec
---@field generate fun(self: LangSpec, conf: LangConfig): LazyPluginSpec[]

---@type LangConfig
local defaults = {
  ft = "", -- filetype
  parsers = {}, -- nvim-treesitter: language parsers
  cmdtools = {}, -- mason.nvim: cmdline tools for LSP servers, formatters and linters
  lsp = {
    servers = {}, -- nvim-lspconfig: lspconfig servers settings with filetype
    setup = {}, -- nvim-lspconfig: setup lspconfig servers, see https://www.lazyvim.org/plugins/lsp#nvim-lspconfig
  },
  formatters = {}, -- conform.nvim: formatters
  linters = {}, -- nvim-lint: linters
}

---@class LangSpec
local M = {
  defaults = defaults,
  plugin_specs = {},
}

---@param o table?
---@return LangSpec
function M:new(o)
  o = o or {}
  setmetatable(o, self)
  self.__index = self
  self.defaults = defaults
  self.plugin_specs = {}
  return o
end

---@param ... LazyPluginSpec
function M:append(...)
  vim.list_extend(self.plugin_specs, { ... })
  return self
end

---@param ... LazyPluginSpec
function M:prepend(...)
  self.plugin_specs = vim.list_extend({ ... }, self.plugin_specs)
  return self
end

---Generate language specific specs
---@param conf LangConfig
---@return LazyPlugin[]
function M:generate(conf)
  ---@type LangConfig
  conf = vim.tbl_deep_extend("force", M.defaults, conf or {})

  local specs = self.plugin_specs

  -- add language parsers to treesitter
  if not vim.tbl_isempty(conf.parsers) then
    table.insert(specs, {
      "nvim-treesitter/nvim-treesitter",
      opts = function(_, opts)
        opts.ensure_installed = opts.ensure_installed or {}
        vim.list_extend(opts.ensure_installed, conf.parsers)
      end,
    })
  end

  -- cmdline tools for LSP servers, formatters and linters
  if not vim.tbl_isempty(conf.cmdtools) then
    table.insert(specs, {
      "mason-org/mason.nvim",
      opts = function(_, opts)
        opts.ensure_installed = opts.ensure_installed or {}
        vim.list_extend(opts.ensure_installed, conf.cmdtools)
      end,
    })
  end

  -- setup lspconfig servers
  if not vim.tbl_isempty(conf.lsp.servers) then
    local opts = {
      ---@type table<string, vim.lsp.Config>
      servers = conf.lsp.servers,
    }
    if not vim.tbl_isempty(conf.lsp.setup) then
      opts.setup = conf.lsp.setup
    end
    table.insert(specs, {
      "neovim/nvim-lspconfig",
      ---@class PluginLspOpts
      opts = opts,
    })
  end

  -- setup formatters
  if not vim.tbl_isempty(conf.formatters) then
    ---@type table<string, conform.FormatterUnit[]>
    local formatters_by_ft = {}

    local ft, _ = next(conf.formatters)
    if type(ft) == "string" then -- conf.formatters is table<string, conform.FormatterUnit[]>
      formatters_by_ft = conf.formatters
    else -- conf.formatters is string[]
      local fts = type(conf.ft) == "table" and conf.ft or { conf.ft }
      ---@cast fts string[]
      for _, f in pairs(fts) do
        formatters_by_ft[f] = conf.formatters
      end
    end

    table.insert(specs, {
      "stevearc/conform.nvim",
      optional = true,
      opts = {
        formatters_by_ft = formatters_by_ft,
      },
    })
  end

  -- setup linters
  if not vim.tbl_isempty(conf.linters) then
    ---@type table<string, conform.FormatterUnit[]>
    local linters_by_ft = {}

    local ft, _ = next(conf.linters)
    if type(ft) == "string" then -- conf.linters is table<string, string[]>
      linters_by_ft = conf.linters
    else -- conf.linters is string[]
      local fts = type(conf.ft) == "table" and conf.ft or { conf.ft }
      ---@cast fts string[]
      for _, f in pairs(fts) do
        linters_by_ft[f] = conf.linters
      end
    end

    table.insert(specs, {
      "mfussenegger/nvim-lint",
      optional = true,
      opts = {
        linters_by_ft = linters_by_ft,
      },
    })
  end

  self.plugin_specs = specs

  return specs
end

return M
