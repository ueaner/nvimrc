-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/init.lua

---@class Config
local M = {}

M.excluded_filetypes = {
  "",
  "aerial",
  "alpha",
  "checkhealth",
  "dashboard",
  "gitcommit",
  "help",
  "lazy",
  "lspinfo",
  "man",
  "mason",
  "neo-tree",
  "snacks_notif",
}

-- close some filetypes with <q>
M.close_with_q = {
  "PlenaryTestPopup",
  "checkhealth",
  "help",
  "grug-far",
  "httpResult",
  "lspinfo", -- esc
  "oil",
  "qf",
  "query", -- :InspectTree
  "tsplayground",
  "gitsigns-blame",
}

-- close some filetypes (float window) with <esc>
M.close_with_esc = {
  "snacks_notif",
}

-- icons used by other plugins
M.icons = {
  general = {
    lsp = "",
    treesitter = "",
  },
  diagnostics = {
    Error = " ",
    Warn = " ",
    Hint = " ",
    Info = " ",
  },
  git = {
    added = " ",
    modified = " ",
    removed = " ",
  },
  kinds = {
    Array = " ",
    Boolean = "󰨙 ",
    Class = " ",
    Color = " ",
    Control = " ",
    Collapsed = " ",
    Constant = "󰏿 ",
    Constructor = " ",
    Enum = " ",
    EnumMember = " ",
    Event = " ",
    Field = " ",
    File = " ",
    Folder = " ",
    Function = "󰊕 ",
    Interface = " ",
    Key = " ",
    Keyword = " ",
    Method = "󰊕 ",
    Module = " ",
    Namespace = "󰦮 ",
    Null = " ",
    Number = "󰎠 ",
    Object = " ",
    Operator = " ",
    Package = " ",
    Property = " ",
    Reference = " ",
    Snippet = " ",
    String = " ",
    Struct = "󰆼 ",
    Text = " ",
    TypeParameter = " ",
    Unit = " ",
    Value = " ",
    Variable = "󰀫 ",
  },
}

---@type table<string, string[]|boolean>?
M.kind_filter = {
  default = {
    "Class",
    "Constructor",
    "Enum",
    "Field",
    "Function",
    "Interface",
    "Method",
    "Module",
    "Namespace",
    "Package",
    "Property",
    "Struct",
    "Trait",
  },
  markdown = false,
  help = false,
  -- you can specify a different filter for each filetype
  lua = {
    "Class",
    "Constructor",
    "Enum",
    "Field",
    "Function",
    "Interface",
    "Method",
    "Module",
    "Namespace",
    -- "Package", -- remove package since luals uses it for control flow structures
    "Property",
    "Struct",
    "Trait",
  },
}

---@param buf? number
---@return string[]?
function M.get_kind_filter(buf)
  buf = (buf == nil or buf == 0) and vim.api.nvim_get_current_buf() or buf
  local ft = vim.bo[buf].filetype
  if M.kind_filter == false then
    return
  end
  if M.kind_filter[ft] == false then
    return
  end
  ---@diagnostic disable-next-line: return-type-mismatch
  return type(M.kind_filter) == "table" and type(M.kind_filter.default) == "table" and M.kind_filter.default or nil
end

-- keys requires _G.U variable
M.keys = require("config.keymaps.keys")

-- Explorer: Outline, etc
M.sidebar = {
  width = vim.fn.winwidth(0) > 150 and 40 or 36,
}

-- Panel: Terminal, etc
M.panel = {
  height = vim.fn.winheight(0) > 35 and 10 or 8,
}

return M
