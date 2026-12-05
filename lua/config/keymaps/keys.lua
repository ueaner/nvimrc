local M = {}

function M.diagnostic_goto(next, severity)
  return function()
    vim.diagnostic.jump({
      count = (next and 1 or -1) * vim.v.count1,
      severity = severity and vim.diagnostic.severity[severity] or nil,
      float = true,
    })
  end
end

-- NOTE: Adding ` keys` after the plugin name is handled by the plugin itself.

-- stylua: ignore
---@type { [string]: LazyKeysSpec[] }
local keys = {
  -- Explorer
  ["neo-tree.nvim"] = {
    { "<leader>e", function() require("neo-tree.command").execute({ toggle = true, dir = U.root() }) end, desc = "File Explorer", mode = { "n", "t" } },
    { "ge", function() require("neo-tree.command").execute({ toggle = true, dir = U.root(), source = "git_status" }) end, desc = "Git Explorer", mode = { "n", "t" } },
  },

  ["nvim-lspconfig keys"] = {
    { "<leader>ml", "<cmd>LspInfo<cr>", desc = "Lsp Info" },
    { "<leader>cd", vim.diagnostic.open_float, desc = "Line Diagnostics" },
    -- NOTE: method textDocument/declaration is not supported by any of the servers registered for the current buffer
    { "ge", vim.lsp.buf.declaration, desc = "Go to D[e]claration", has = "declaration" },
    { "gd", vim.lsp.buf.definition, desc = "Go to Definition" },
    -- <grt>: vim.lsp.buf.type_definition() (built-in default)
    -- <gri>: vim.lsp.buf.implementation() (built-in default)
    -- <grr>: vim.lsp.buf.references() (built-in default)
    { "K", function() return vim.lsp.buf.hover() end, desc = "Hover" },
    { "gK", function() return vim.lsp.buf.signature_help() end, desc = "Signature Help", has = "signatureHelp" },
    { "<c-k>", function() return vim.lsp.buf.signature_help() end, mode = "i", desc = "Signature Help", has = "signatureHelp" },
    { "]d", M.diagnostic_goto(true), desc = "Next Diagnostic" },
    { "[d", M.diagnostic_goto(false), desc = "Prev Diagnostic" },
    { "]e", M.diagnostic_goto(true, "ERROR"), desc = "Next Error" },
    { "[e", M.diagnostic_goto(false, "ERROR"), desc = "Prev Error" },
    { "]w", M.diagnostic_goto(true, "WARN"), desc = "Next Warning" },
    { "[w", M.diagnostic_goto(false, "WARN"), desc = "Prev Warning" },
    -- <gra>: vim.lsp.buf.code_action() (built-in default)
    { "<leader>ca", vim.lsp.buf.code_action, desc = "Code Action", mode = { "n", "x" }, has = "codeAction" },
    { "ga", function() require("fzf-lua").lsp_code_actions() end, desc = "Code Action Preview", mode = { "n", "x" }, has = "codeAction" },
    { "<leader>cl", vim.lsp.codelens.run, desc = "Code Lens", mode = { "n", "x" }, has = "codeLens" },
    { "<leader>cL", vim.lsp.codelens.refresh, desc = "Refresh & Display Codelens", mode = { "n" }, has = "codeLens" },
    -- <grn>: vim.lsp.buf.rename() (built-in default)
    { "<leader>cn", vim.lsp.buf.rename, desc = "Rename", has = "rename" },
    { "<leader>cA", U.lsp.action.source, desc = "Source Action", has = "codeAction" },
    { "]]", function() Snacks.words.jump(vim.v.count1) end, has = "documentHighlight",
      desc = "Next Reference", enabled = function() return Snacks.words.is_enabled() end },
    { "[[", function() Snacks.words.jump(-vim.v.count1) end, has = "documentHighlight",
      desc = "Prev Reference", enabled = function() return Snacks.words.is_enabled() end },
    { "<a-n>", function() Snacks.words.jump(vim.v.count1, true) end, has = "documentHighlight",
      desc = "Next Reference", enabled = function() return Snacks.words.is_enabled() end },
    { "<a-p>", function() Snacks.words.jump(-vim.v.count1, true) end, has = "documentHighlight",
      desc = "Prev Reference", enabled = function() return Snacks.words.is_enabled() end },
  },

  ["nvim-treesitter"] = {
    { "<space>", function() vim.treesitter.select("parent") end, desc = "Increment selection", mode = { "n", "x" } },
    { "<bs>", function() vim.treesitter.select("child") end, desc = "Decrement selection", mode = "x" },
    { "<leader>mt", "<cmd>checkhealth nvim-treesitter<cr>", desc = "Treesitter Health" },
  },

  --  Enhanced f, t, F, T motions
  ["flash.nvim"] = {
    { "s", function() require("flash").jump() end, desc = "Jump", mode = { "n" } },
    { "s", function() require("flash").jump() end, desc = "Selection", mode = { "o", "x" } },
    -- Select syntax nodes, e.g. `vS`, `dS`, `yS`
    { "S", function() require("flash").treesitter() end, desc = "Selection", mode = { "n", "o", "x" } },
    { "<c-r>", function() require("flash").treesitter_search() end, desc = "Selection by Search", mode = { "o", "x" } },
  },

  -- fuzzy finder
  ["fzf-lua"] = {
    { "<leader><space>", "<cmd>FzfLua<cr>", desc = "FzfLua Builtin" },
    { "<leader>fa", "<cmd>FzfLua<cr>", desc = "More... (<leader><space>)" },
    { "<leader>,", "<cmd>FzfLua buffers sort_lastused=true ignore_current_buffer=true<cr>", desc = "Switch Buffer" },
    -- `foo -- *.lua` to pass a glob to rg
    { "<leader>/", "<cmd>FzfLua live_grep<cr>", desc = "Grep" },
    { "<leader>/", "<cmd>FzfLua grep_visual<cr>", desc = "Grep", mode = { "x" } },
    { "<leader>:", "<cmd>FzfLua command_history<cr>", desc = "Command History" },
    -- find
    { "<leader>fk", "<cmd>FzfLua keymaps<cr>", desc = "Keymaps" },
    { "<leader>fs", "<cmd>FzfLua lsp_document_symbols<cr>", desc = "Go to Symbol" },
    { "<leader>fS", "<cmd>FzfLua lsp_live_workspace_symbols<cr>", desc = "Go to Workspace Symbol" },
    { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find Files" },
    { "<leader>fg", "<cmd>FzfLua git_files<cr>", desc = "Find Git Files" },
    { "<leader>fR", "<cmd>FzfLua oldfiles<cr>", desc = "Recent" },
    { "<leader>fh", "<cmd>FzfLua helptags<cr>", desc = "Help Pages" },
    { "<leader>fp", "<cmd>FzfLua zoxide<cr>", desc = "Find Project (zoxide)" },
    { "<leader>fx", function() require("fzf-lua").files({ cwd = vim.fn.stdpath("config") .. "/lua/plugins" }) end, desc = "Find Plugin Config" },
    { "<leader>fz", function() require("fzf-lua").files({ cwd = require("lazy.core.config").options.root }) end, desc = "Find Plugin File" },
    -- diagnostics / todo
    { "<leader>xx", "<cmd>FzfLua diagnostics_workspace<cr>", desc = "Diagnostics" },
    { "<leader>xX", "<cmd>FzfLua diagnostics_document<cr>", desc = "Document Diagnostics" },
    { "<leader>xt", function() require("fzf-lua").grep({ search = [[\b(TODO|FIXME|HACK|WARN|PERF|NOTE|BUG|XXX)\b]], no_esc = true }) end, desc = "Todo" },
  },

  -- search/replace in multiple files
  ["grug-far.nvim"] = {
    { "<leader>fr", function() require("grug-far").open({ transient = true }) end, desc = "Find and Replace" },
    { "<leader>fr", function() require("grug-far").with_visual_selection({ transient = true }) end, desc = "Find and Replace", mode = { "x" } },
  },

  -- git
  ["gitsigns.nvim"] = {
    { "]h", function() if vim.wo.diff then vim.cmd.normal({ "]c", bang = true }) else require("gitsigns").nav_hunk("next") end end, desc = "Next Hunk" },
    { "[h", function() if vim.wo.diff then vim.cmd.normal({ "]c", bang = true }) else require("gitsigns").nav_hunk("prev") end end, desc = "Prev Hunk" },
    { "]H", function() require("gitsigns").nav_hunk("last") end, desc = "Last Hunk" },
    { "[H", function() require("gitsigns").nav_hunk("first") end, desc = "First Hunk" },
    { "<leader>ghs", "<cmd>Gitsigns stage_hunk<cr>", desc = "Stage Hunk", mode = { "n", "x" } },
    { "<leader>ghr", "<cmd>Gitsigns reset_hunk<cr>", desc = "Reset Hunk", mode = { "n", "x" } },
    { "<leader>ghS", function() require("gitsigns").stage_buffer() end, desc = "Stage Buffer" },
    { "<leader>ghu", function() require("gitsigns").undo_stage_hunk() end, desc = "Undo Stage Buffer" },
    { "<leader>ghR", function() require("gitsigns").reset_buffer() end, desc = "Reset Buffer" },
    { "<leader>ghp", function() require("gitsigns").preview_hunk_inline() end, desc = "Preview Hunk Inline" },
    { "<leader>ghb", function() require("gitsigns").blame_line({ full = true }) end, desc = "Blame Line" },
    { "<leader>ghB", function() require("gitsigns").blame() end, desc = "Blame Buffer" },
    { "<leader>ghd", function() require("gitsigns").diffthis() end, desc = "Diff This" },
    { "<leader>ghD", function() require("gitsigns").diffthis("~") end, desc = "Diff This ~" },
  },

  -- diff / review (opens a new tab, `q` closes it)
  ["codediff.nvim"] = {
    { "<leader>gd", "<cmd>CodeDiff<cr>", desc = "Diff Working Tree" },
    { "<leader>gD", "<cmd>CodeDiff --staged<cr>", desc = "Diff Staged" },
    { "<leader>gf", "<cmd>CodeDiff history %<cr>", desc = "File History" },
    { "<leader>gf", ":CodeDiff history<cr>", desc = "Line Range History", mode = "x" },
    { "<leader>gl", "<cmd>CodeDiff history<cr>", desc = "Repo History" },
    -- prefill the cmdline; <Tab> completes directories, works outside git repos too
    { "<leader>gc", ":CodeDiff dir ", desc = "Compare Directories" },
  },

  -- quickfix
  ["quicker.nvim"] = {
    { "<leader>xq", function() require("quicker").toggle() end, desc = "Quickfix List" },
    { "<leader>xl", function() require("quicker").toggle({ loclist = true }) end, desc = "Location List" },
  },

  -- outline
  ["aerial.nvim"] = {
    { "<leader>o", "<cmd>AerialToggle<cr>", desc = "Outline" },
    { "<leader>cs", "<cmd>AerialToggle<cr>", desc = "Outline" },
  },

  ["snacks.nvim"] = {
    { "<leader>mn", function() Snacks.notifier.show_history() end, desc = "Notification History" },
    { "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss All Notifications" },
    -- `<Esc><Esc>` enter normal mode, then switch windows
    { "<leader>tt", function() Snacks.terminal() end, desc = "Terminal", mode = { "n", "t" } },
    { "gz", function() Snacks.zen() end, desc = "Zen Mode" },
    -- open the current file/line (or visual range) on GitHub/GitLab/...; `<leader>gY` copies the URL
    { "<leader>gB", function() Snacks.gitbrowse() end, desc = "Git Browse (open)", mode = { "n", "x" } },
    { "<leader>gY", function() Snacks.gitbrowse({ open = function(url) vim.fn.setreg("+", url) vim.notify(url, vim.log.levels.INFO, { title = "Copied URL" }) end, notify = false }) end, desc = "Git Browse (copy)", mode = { "n", "x" } },
  },

  -- buffer line (lualine tabline): jump to the n-th buffer shown in the tabline
  ["lualine.nvim"] = (function()
    local t = {}
    for i = 1, 9 do
      t[#t + 1] = { "<leader>b" .. i, "<cmd>LualineBuffersJump! " .. i .. "<cr>", desc = "Go to Buffer " .. i }
    end
    return t
  end)(),

  ["mason.nvim"] = {
    { "<leader>mm", "<cmd>Mason<cr>", desc = "Mason" },
  },

  ["conform.nvim"] = {
    { "<leader>cF", function() require("conform").format({ formatters = { "injected" } }) end, mode = { "n", "v" }, desc = "Format Injected Langs" },
    { "<leader>mc", "<cmd>ConformInfo<cr>", desc = "Conform Info" },
  },

  ["which-key.nvim"] = {
    { "<leader>mk", "<cmd>WhichKey<cr>", desc = "Which Key" },
  },

  ["render-markdown.nvim"] = {
    { "<leader>um", "<cmd>RenderMarkdown toggle<cr>", desc = "Markdown Render", ft = "markdown" },
  },

  ["kulala.nvim"] = {
    { "<leader>rr", "<cmd>lua require('kulala').run()<cr>", desc = "Run Http Request", ft = "http" },
    { "<leader>r.", "<cmd>lua require('kulala').replay()<cr>", desc = "Run Last Http Request", ft = "http" },
    { "<leader>rc", "<cmd>lua require('kulala').copy()<cr>", desc = "Copy as cURL", ft = "http" },
    { "<leader>rp", "<cmd>lua require('kulala').from_curl()<cr>", desc = "Paste from curl", ft = "http" },
    { "<leader>rs", "<cmd>lua require('kulala').show_stats()<cr>", desc = "Show stats", ft = "http" },
    { "<leader>rq", "<cmd>lua require('kulala').close()<cr>", desc = "Close window", ft = "http" },
  },
}

return keys
