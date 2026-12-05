-- Buffer info: what is actually active for the current buffer (`<leader>mb`).
--
-- Sections: File / LSP / Diagnostics / Tooling / Indentation / Toggles.
-- Rendered as markdown in a `Snacks.win` float (render-markdown.nvim renders it when loaded).

---@class util.bufinfo
---@overload fun(buf?: integer)
local M = setmetatable({}, {
  __call = function(m, ...)
    return m.info(...)
  end,
})

local OK, NO = "✓", "✗"

---@param s any
local function code(s)
  return "`" .. tostring(s):gsub("`", "'") .. "`"
end

---@param s any
local function cell(s)
  return (tostring(s):gsub("|", "\\|"):gsub("\n", " "))
end

---@param lines string[]
---@param rows string[][] first row is the header
local function table_lines(lines, rows)
  for i, row in ipairs(rows) do
    lines[#lines + 1] = "| " .. table.concat(vim.tbl_map(cell, row), " | ") .. " |"
    if i == 1 then
      lines[#lines + 1] = "|" .. string.rep(" --- |", #row)
    end
  end
end

---@param path? string
local function short(path)
  return (path and path ~= "") and vim.fn.fnamemodify(path, ":~:.") or "—"
end

---@param bytes integer
local function human_size(bytes)
  if bytes < 0 then
    return nil
  end
  local units = { "B", "KB", "MB", "GB" }
  local i = 1
  while bytes >= 1024 and i < #units do
    bytes, i = bytes / 1024, i + 1
  end
  return i == 1 and ("%d B"):format(bytes) or ("%.1f %s"):format(bytes, units[i])
end

---------------------------------------------------------------------------
-- File
---------------------------------------------------------------------------

---@param buf integer
function M.file(buf)
  local name = vim.api.nvim_buf_get_name(buf)
  local bo = vim.bo[buf]
  local rows = { { "Item", "Value" } }

  rows[#rows + 1] = { "Path", name ~= "" and code(short(name)) or "[No Name]" }

  local ok, roots = pcall(U.root.detect, { buf = buf, all = false })
  if ok and roots[1] then
    local spec = roots[1].spec
    spec = type(spec) == "table" and table.concat(spec, ", ") or tostring(spec)
    rows[#rows + 1] = { "Root", ("%s (%s)"):format(code(vim.fn.fnamemodify(roots[1].paths[1], ":~")), spec) }
  end

  local git = vim.b[buf].gitsigns_status_dict
  if type(git) == "table" and git.head and git.head ~= "" then
    local added, changed, removed = git.added or 0, git.changed or 0, git.removed or 0
    local diff = (added + changed + removed) == 0 and "clean" or ("+%d ~%d -%d"):format(added, changed, removed)
    rows[#rows + 1] = { "Git", ("%s · %s"):format(code(git.head), diff) }
  end

  local meta = {
    bo.filetype ~= "" and bo.filetype or "no filetype",
    (bo.fileencoding ~= "" and bo.fileencoding or vim.o.encoding),
    bo.fileformat,
    ("%d lines"):format(vim.api.nvim_buf_line_count(buf)),
  }
  local size = name ~= "" and human_size(vim.fn.getfsize(name))
  if size then
    meta[#meta + 1] = size
  end
  rows[#rows + 1] = { "Type", table.concat(meta, " · ") }

  local state = {}
  if bo.buftype ~= "" then
    state[#state + 1] = "buftype=" .. bo.buftype
  end
  if bo.modified then
    state[#state + 1] = "modified"
  end
  if bo.readonly then
    state[#state + 1] = "readonly"
  end
  if not bo.modifiable then
    state[#state + 1] = "not modifiable"
  end
  if not bo.buflisted then
    state[#state + 1] = "unlisted"
  end
  rows[#rows + 1] = { "State", #state > 0 and table.concat(state, " · ") or "normal" }

  local lines = { "## File", "" }
  table_lines(lines, rows)
  return lines
end

---------------------------------------------------------------------------
-- LSP
---------------------------------------------------------------------------

-- stylua: ignore
local lsp_features = {
  { "format",     "textDocument/formatting" },
  { "actions",    "textDocument/codeAction" },
  { "rename",     "textDocument/rename" },
  { "inlay",      "textDocument/inlayHint" },
  { "semantic",   "textDocument/semanticTokens/full" },
  { "highlight",  "textDocument/documentHighlight" },
  { "codelens",   "textDocument/codeLens" },
  { "completion", "textDocument/completion" },
}

---@param buf integer
function M.lsp(buf)
  local lines = { "## LSP", "" }
  local clients = vim.lsp.get_clients({ bufnr = buf })
  local attached = {} ---@type table<string, boolean>

  if #clients > 0 then
    local rows = { { "Client", "Root", "Features" } }
    for _, client in ipairs(clients) do
      attached[client.name] = true
      local features = {}
      for _, f in ipairs(lsp_features) do
        if client:supports_method(f[2], buf) then
          features[#features + 1] = f[1]
        end
      end
      rows[#rows + 1] = {
        ("**%s** #%d"):format(client.name, client.id),
        code(short(client.root_dir)),
        table.concat(features, " · "),
      }
    end
    table_lines(lines, rows)
  else
    lines[#lines + 1] = "_No client attached._"
  end

  -- Servers enabled for this filetype but not attached: usually a missing binary or no root marker
  local ft = vim.bo[buf].filetype
  if ft ~= "" and vim.lsp.get_configs then
    local missing = {}
    for _, config in ipairs(vim.lsp.get_configs({ enabled = true, filetype = ft })) do
      if not attached[config.name] then
        local reason = "no root / not started"
        local cmd = config.cmd
        if type(cmd) == "table" and cmd[1] and vim.fn.executable(cmd[1]) == 0 then
          reason = code(cmd[1]) .. " not executable"
        end
        missing[#missing + 1] = ("- %s **%s**: %s"):format(NO, config.name, reason)
      end
    end
    if #missing > 0 then
      lines[#lines + 1] = ""
      lines[#lines + 1] = "Enabled for " .. code(ft) .. " but not attached:"
      vim.list_extend(lines, missing)
    end
  end
  return lines
end

---------------------------------------------------------------------------
-- Diagnostics
---------------------------------------------------------------------------

---@param buf integer
function M.diagnostics(buf)
  local counts = vim.diagnostic.count(buf)
  local sev = vim.diagnostic.severity
  local icons = U.config.icons.diagnostics
  local parts = {}
  for _, s in ipairs({ { "ERROR", "Error" }, { "WARN", "Warn" }, { "INFO", "Info" }, { "HINT", "Hint" } }) do
    parts[#parts + 1] = ("%s%s **%d**"):format(icons[s[2]] or "", s[2], counts[sev[s[1]]] or 0)
  end
  local line = table.concat(parts, " · ")
  if not vim.diagnostic.is_enabled({ bufnr = buf }) then
    line = line .. "  _(disabled)_"
  end
  return { "## Diagnostics", "", line }
end

---------------------------------------------------------------------------
-- Tooling: formatter, linter, treesitter, completion
---------------------------------------------------------------------------

---@param buf integer
local function formatter_cell(buf)
  local ok, formatters = pcall(U.format.resolve, buf)
  local names = {}
  if ok then
    for _, formatter in ipairs(formatters) do
      if formatter.active then
        names[#names + 1] = ("%s (%s)"):format(table.concat(formatter.resolved, ", "), formatter.name)
      end
    end
  end
  local autoformat = U.format.enabled(buf)
  local value = #names > 0 and table.concat(names, "; ") or "—"
  value = ("%s · autoformat %s"):format(value, autoformat and OK or NO)

  -- conform formatters configured for this buffer, with availability (e.g. binary not installed)
  local has_conform, conform = pcall(require, "conform")
  if has_conform and package.loaded["conform"] then
    local configured = {}
    for _, info in ipairs(conform.list_formatters_for_buffer(buf)) do
      local list = type(info) == "table" and info or { info }
      for _, fname in ipairs(list) do
        local fi = conform.get_formatter_info(fname, buf)
        configured[#configured + 1] = fi.available and (fname .. " " .. OK)
          or ("%s %s (%s)"):format(fname, NO, fi.available_msg or "unavailable")
      end
    end
    if #configured > 0 then
      value = value .. " · conform: " .. table.concat(configured, ", ")
    end
  end
  return value
end

---@param buf integer
local function linter_cell(buf)
  local ok, lint = pcall(require, "lint")
  if not ok then
    return "—"
  end
  local ft = vim.bo[buf].filetype
  local names = {}
  if type(lint._resolve_linter_by_ft) == "function" then
    names = vim.deepcopy(lint._resolve_linter_by_ft(ft) or {})
  end
  if #names == 0 then
    vim.list_extend(names, lint.linters_by_ft["_"] or {})
  end
  vim.list_extend(names, lint.linters_by_ft["*"] or {})

  local ctx = { filename = vim.api.nvim_buf_get_name(buf) }
  ctx.dirname = vim.fn.fnamemodify(ctx.filename, ":h")
  local out = {}
  for _, name in ipairs(U.dedup(names)) do
    local linter = lint.linters[name]
    if linter and not (type(linter) == "table" and linter.condition and not linter.condition(ctx)) then
      local cmd = type(linter) == "table" and linter.cmd or nil
      cmd = type(cmd) == "function" and cmd() or cmd
      local exe = type(cmd) == "string" and vim.fn.executable(cmd) == 1
      out[#out + 1] = type(cmd) == "string" and ("%s %s"):format(name, exe and OK or NO) or name
    end
  end
  return #out > 0 and table.concat(out, ", ") or "—"
end

---@param buf integer
local function treesitter_cell(buf)
  local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
  if not lang then
    return "—"
  end
  local ok, parser = pcall(vim.treesitter.get_parser, buf, lang, { error = false })
  if not ok or not parser then
    return ("%s · parser %s (`:TSInstall %s`)"):format(code(lang), NO, lang)
  end
  local parts = {
    code(lang),
    "highlight " .. (vim.treesitter.highlighter.active[buf] and OK or NO),
    "indent " .. (vim.bo[buf].indentexpr:find("nvim%-treesitter") and OK or NO),
  }
  local injected = vim.tbl_keys(parser:children())
  if #injected > 0 then
    table.sort(injected)
    parts[#parts + 1] = "injections: " .. table.concat(injected, ", ")
  end
  return table.concat(parts, " · ")
end

---@param buf integer
local function completion_cell(buf)
  if not package.loaded["blink.cmp"] then
    return "blink.cmp (loads on InsertEnter)"
  end
  local ok, config = pcall(require, "blink.cmp.config")
  if not ok or type(config.sources) ~= "table" then
    return "blink.cmp"
  end
  local sources = config.sources.per_filetype and config.sources.per_filetype[vim.bo[buf].filetype]
  local list = {}
  if type(sources) == "table" then
    if sources.inherit_defaults then
      vim.list_extend(list, config.sources.default or {})
    end
    vim.list_extend(list, sources)
  elseif type(config.sources.default) == "table" then
    list = vim.deepcopy(config.sources.default)
  end
  list = vim.tbl_filter(function(s)
    return type(s) == "string"
  end, list)
  return "blink.cmp: " .. (#list > 0 and table.concat(U.dedup(list), ", ") or "—")
end

---@param buf integer
function M.tooling(buf)
  local lines = { "## Tooling", "" }
  table_lines(lines, {
    { "Tool", "Status" },
    { "Formatter", formatter_cell(buf) },
    { "Linter", linter_cell(buf) },
    { "Treesitter", treesitter_cell(buf) },
    { "Completion", completion_cell(buf) },
  })
  return lines
end

---------------------------------------------------------------------------
-- Indentation & toggles
---------------------------------------------------------------------------

-- editorconfig properties shown by name; the rest are only counted
local ec_keys = { "indent_style", "indent_size", "tab_width", "max_line_length" }

---@param buf integer
---@param win integer
function M.indentation(buf, win)
  local bo = vim.bo[buf]
  local sw ---@type integer
  vim.api.nvim_buf_call(buf, function()
    sw = vim.fn.shiftwidth()
  end)

  local indent = bo.expandtab and ("spaces · %d"):format(sw)
    or (sw == bo.tabstop and ("tabs · %d"):format(sw) or ("tabs · %d (shiftwidth %d)"):format(bo.tabstop, sw))
  local text = ("textwidth %s · wrap %s"):format(bo.textwidth > 0 and bo.textwidth or "—", vim.wo[win].wrap and OK or NO)

  local editorconfig = NO
  local ec = vim.b[buf].editorconfig
  if type(ec) == "table" and next(ec) then
    local shown, rest = {}, 0
    for k in pairs(ec) do
      if k ~= "root" and not vim.list_contains(ec_keys, k) then
        rest = rest + 1
      end
    end
    for _, k in ipairs(ec_keys) do
      if ec[k] ~= nil then
        shown[#shown + 1] = ("%s=%s"):format(k, tostring(ec[k]))
      end
    end
    editorconfig = OK .. (#shown > 0 and (" " .. table.concat(shown, " ")) or "")
    if rest > 0 then
      editorconfig = ("%s · +%d more"):format(editorconfig, rest)
    end
  end

  local lines = { "## Indentation", "" }
  table_lines(lines, {
    { "Item", "Value" },
    { "Indent", indent },
    { "Text", text },
    { "EditorConfig", editorconfig },
  })
  return lines
end

---@param win integer
function M.toggles(win)
  local parts = {}
  vim.api.nvim_win_call(win, function()
    for _, t in ipairs(U.toggle.toggles()) do
      parts[#parts + 1] = ("%s %s %s"):format(t[2], t[1], t[3] and OK or NO)
    end
  end)
  return { "## Toggles", "", table.concat(parts, " · ") }
end

---------------------------------------------------------------------------

---@param buf? integer
function M.info(buf)
  buf = (buf == nil or buf == 0) and vim.api.nvim_get_current_buf() or buf
  if vim.b[buf].bufinfo_window then
    return
  end
  local win = vim.api.nvim_get_current_win()

  local lines = {}
  for _, section in ipairs({
    M.file(buf),
    M.lsp(buf),
    M.diagnostics(buf),
    M.tooling(buf),
    M.indentation(buf, win),
    M.toggles(win),
  }) do
    if #lines > 0 then
      lines[#lines + 1] = ""
    end
    vim.list_extend(lines, section)
  end

  local name = vim.api.nvim_buf_get_name(buf)
  local float = Snacks.win({
    text = lines,
    ft = "markdown",
    title = (" Buffer Info: %s "):format(name ~= "" and vim.fn.fnamemodify(name, ":t") or "#" .. buf),
    title_pos = "center",
    border = "rounded",
    width = 0.7,
    height = math.min(#lines + 2, math.floor(vim.o.lines * 0.8)),
    wo = { conceallevel = 2, concealcursor = "nc", spell = false, wrap = true },
    -- real markdown filetype so render-markdown.nvim / treesitter can render it
    bo = { filetype = "markdown", modifiable = false },
    keys = { q = "close", ["<esc>"] = "close" },
  })
  vim.b[float.buf].bufinfo_window = true
  -- the markdown FileType autocmd turns spell on; not wanted in an info window
  vim.wo[float.win].spell = false
end

return M
