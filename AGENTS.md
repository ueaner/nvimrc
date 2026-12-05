# Agent Guide for `ueaner/nvimrc`

This is a personal Neovim configuration (not a plugin), heavily inspired by [LazyVim](https://github.com/LazyVim/LazyVim), managed with [lazy.nvim](https://github.com/folke/lazy.nvim). It targets Neovim nightly/latest.

Scope: a **minimal** setup for reading code and light editing (34 plugins). In-editor testing/debugging (nvim-dap, neotest, overseer, REPL) was intentionally removed — do not re-add it. Prefer Neovim built-ins or already-enabled `snacks.nvim` modules over new plugins, and check maintenance status before adding one. `docs/plugins.md` is the authoritative plugin list (function + maintenance status + what replaced what); keep it in sync when adding/removing plugins.

## Project Type and Architecture

- **Language**: Lua (with a small amount of Vimscript in `plugin/` and `ftdetect/`).
- **Plugin manager**: `lazy.nvim`, bootstrapped in `lua/config/lazy.lua`.
- **Structure**:
  - `init.lua`: Entry point. Loads `config.options`, `config.lazy`, sets colorscheme, and defers `config.autocmds` + `config.keymaps` until `VeryLazy` when no files are opened.
  - `lua/config/`: Core config (options, autocmds, keymaps, lazy bootstrap, shared icons).
  - `lua/plugins/`: lazy.nvim plugin specs. Top-level files plus subdirectories `ui/`, `editor/`, `coding/` and `extras/` are imported via `lazy.setup({ import = "plugins" }, ...)`.
  - `lua/util/`: Shared utility modules exposed through a single global `_G.U`.
  - `ftdetect/`, `plugin/`, `queries/`: Standard Vim runtime directories.

## Essential Commands

- **Run / test config**: `nvim` (normal start), `nvim --headless +qa` (sanity check for startup errors), and `find lua -name '*.lua' -print0 | xargs -0 -n1 luac -p` (Lua syntax check; `luac` may not be installed — `loadfile()` via `nvim -l` works too).
- **Check health**: `:checkhealth` inside Neovim; use `:checkhealth nvim-treesitter` for Tree-sitter-specific validation.
- **Format Lua**: `stylua .` (uses `stylua.toml`; stylua itself may need to be installed separately — it is referenced as the Lua formatter but is not guaranteed to be on `$PATH` or in Mason here).
- **Inspect plugin state**: `:Lazy`, `:Mason`, `:LspInfo`, `:ConformInfo`, `:BlinkCmp status`, `:FzfLua`.
- **Tree-sitter maintenance**: `:Lazy update nvim-treesitter`, `:TSUpdate`, and `:TSInstall! <lang>` (force reinstall parser + queries).
- **No Makefile / package.json / CI**: This is a dotfile-style repo. There are no automated test suites; correctness is validated by starting Neovim and running `:checkhealth`.

## Code Organization and Conventions

### The `_G.U` utility namespace

`lua/config/lazy.lua` sets:

```lua
_G.U = require("util")
U.config = require("config")
```

`lua/util/init.lua` uses a metatable so that `U.foo` lazily loads `lua/util/foo.lua`. Always use `U` (e.g. `U.root()`, `U.format()`, `U.has("plugin")`) rather than requiring util submodules directly unless you specifically need only that module.

Important submodules:

- `U.config` → `lua/config/init.lua`: shared icons, `close_with_q` / `close_with_esc` lists, kind filters, sidebar/panel widths, keymap table.
- `U.root` → `lua/util/root.lua`: project root detection (`lsp` → `.git`/`lua` → `cwd`).
- `U.format` → `lua/util/format.lua`: formatter registry with priority, used by `BufWritePre` autocmd.
- `U.lsp` → `lua/util/lsp.lua`: LSP keymap helper and `formatter()`.
- `U.lazier` → `lua/util/lazier.lua`: lazy.nvim helpers.

### Plugin specs

Plugin files return a list of lazy.nvim specs. Important patterns:

- `lua/plugins/ui/`, `lua/plugins/editor/`, `lua/plugins/coding/`, and `lua/plugins/extras/` are directories imported recursively by lazy.nvim because `lazy.setup` imports `plugins`, `plugins.ui`, `plugins.editor`, `plugins.coding`, `plugins.extras.tools`, and `plugins.extras.lang`.
- Core plugin choices: completion `blink.cmp`, fuzzy finder `fzf-lua` (also registered as `vim.ui.select`), find/replace `grug-far.nvim`, outline + lualine breadcrumbs `aerial.nvim`, git gutter/blame `gitsigns.nvim` + diff/PR/history review `codediff.nvim`, quickfix `quicker.nvim`, indent guides `indent-blankline.nvim` (`snacks.indent` is disabled on purpose). `vim.ui.input`, notifications, terminal (`Snacks.terminal`) and zen mode (`Snacks.zen`) come from `snacks.nvim`.
- LSP capabilities for completion are merged in `lua/plugins/lsp.lua` via `require("blink.cmp").get_lsp_capabilities()`.
- Many specs rely on `Snacks` from `folke/snacks.nvim` (e.g. `Snacks.keymap.set`, `Snacks.rename.on_rename_file`). `snacks.nvim` is loaded eagerly in `lazy.lua`.
- `LazyUtil` is a global alias for `lazy.core.util`, set in `lua/config/lazy.lua`.

### Language-specific configuration (`LangSpec`)

`lua/plugins/extras/langspec.lua` defines a `LangSpec` builder. Language files (e.g. `lua/plugins/extras/lang/go.lua`) do this:

```lua
local generator = require("plugins.extras.langspec"):new()
local conf = {
  ft = { "go" },
  parsers = { "go" },
  cmdtools = { "gopls", "gofumpt", ... },
  lsp = { servers = { gopls = { ... } } },
  formatters = { "gofumpt" },      -- string[] or table<string, conform.FormatterUnit[]>
  linters = { ... },               -- string[] or table<string, string[]>
}
return generator:generate(conf)
```

`generate()` produces lazy.nvim specs that extend `nvim-treesitter`, `mason.nvim`, `nvim-lspconfig`, `conform.nvim`, and `nvim-lint`. Prefer this generator when adding a new language.

Note: the generator does not automatically check host runtimes. Existing language modules often guard `cmdtools` and related LSP setup behind runtime checks (e.g. `if vim.fn.executable("go") == 1`) so Mason does not install tools for languages unavailable on the host.

### Keymaps

- Leader is `,` (`vim.g.mapleader = ","`).
- Plugin-specific keymaps are centralized in `lua/config/keymaps/keys.lua` as a table keyed by plugin name, e.g. `keys["fzf-lua"] = { ... }`.
- `U.lazier.lazy_plugin_keymaps(U.config.keys)` attaches these keys to the matching lazy.nvim plugin specs on the `LazyPlugins` autocmd. This lets keymaps live in one file while still being lazy-loaded with their plugin.
- Some keymaps use `has = "declaration"` or `has = "codeAction"` to enable only when the LSP server advertises that method; these are resolved by `U.lsp.set_keymaps`.
- General/editing keymaps are in `lua/config/keymaps/` (loaded by `init.lua`).
- Use `U.safe_keymap_set(mode, lhs, rhs, opts)` instead of `vim.keymap.set` when you want to avoid shadowing a lazy.nvim keys handler.

### Autocommands and custom events

- `LazyFile`: defined in `lua/util/lazier.lua` as `{ "BufReadPost", "BufNewFile", "BufWritePre" }`. Plugins use `event = "LazyFile"` to load on file open without blocking UI.
- `VeryLazy`: standard lazy.nvim event. `config.autocmds` and `config.keymaps` are loaded on `VeryLazy` when Neovim starts with no file argument.
- `lazy_notify()` delays/replays early `vim.notify` calls until a real notifier is installed.

### Formatting

- `U.format` is a registry of `LazyFormatter` objects.
- `lua/plugins/formatting.lua` registers `conform.nvim` as the primary formatter.
- `lua/plugins/lsp.lua` registers the LSP formatter with lower priority as fallback.
- `vim.g.autoformat = true` enables auto-format on `BufWritePre`.
- `:LazyFormat` formats manually; `:LazyFormatInfo` shows active formatters.
- `stylua` is configured as the Lua formatter in `stylua.toml` (2 spaces, 120 column width).

### LSP

- Uses Neovim's built-in `vim.lsp.config()` / `vim.lsp.enable()` (Neovim 0.11+) rather than `lspconfig.setup`.
- `lua/plugins/lsp.lua` sets `vim.lsp.config("*", opts.servers["*"])` for defaults and configures per-server entries.
- Mason installs servers; `mason-lspconfig` mapping is used to decide which servers to auto-configure.
- Inlay hints are enabled globally (`opts.inlay_hints.enabled = true`) except for `vue`.
- Rename uses the built-in `vim.lsp.buf.rename` (`grn` / `<leader>cn`); code actions use built-in `gra` or `ga` (fzf-lua preview).

### Treesitter

- Uses `nvim-treesitter/nvim-treesitter` on the `main` branch with the new API (`require("nvim-treesitter").setup()`, `.install()`).
- Uses upstream `nvim-treesitter/nvim-treesitter` (`main` branch) only; the `neovim-treesitter` fork and its `treesitter-parser-registry` dependency are no longer used.
- Parsers are compiled to `~/.local/share/nvim/site/parser/`, revisions are recorded in `~/.local/share/nvim/site/parser-info/<lang>.revision`, and queries are symlinked from the plugin's `runtime/queries/` into `~/.local/share/nvim/site/queries/`. A language counts as installed if either its parser or its queries entry exists, so if highlighting is missing while the `.so` exists, the queries link is gone: run `:TSInstall! <lang>`.
- Add parsers to `ensure_installed` with an `opts = function(_, opts) vim.list_extend(...) end` (or `LangSpec.parsers`). A plain-table `ensure_installed` in another spec replaces the whole list during lazy.nvim opts merge.
- Features are enabled manually on `FileType`: `vim.treesitter.start()` for highlighting and `require("nvim-treesitter").indentexpr()` for indentation.
- `ftdetect/detect.vim` sets custom filetypes (`*.service` → `systemd`, `go.mod` → `go.mod`, etc.).
- Custom Tree-sitter queries live in `queries/`.

## Style and Formatting

- `stylua.toml`: spaces (not tabs), indent width 2, column width 120.
- Use `-- stylua: ignore` or `-- stylua: ignore start` / `-- stylua: ignore end` to preserve intentional formatting.
- Keep plugin specs declarative; put logic in `config` / `init` / `opts` functions.
- Prefer `vim.api.nvim_create_autocmd` with an `augroup` over legacy `augroup`/`autocmd!` Vimscript.

## Important Gotchas

1. **Expected LSP warnings**: `lua-language-server` reports hundreds of "Undefined global `vim`" / `Snacks` / `LazyUtil` warnings. This is normal here; diagnostics for `vim` are intentionally disabled in the LuaLS settings (`Lua.diagnostics.enable = false`), and globals like `U`, `Snacks`, `LazyUtil` are provided at runtime via `lazydev.nvim` / `_G`. Do not "fix" these by adding globals everywhere.

2. **Do not use `lspconfig.setup`**: Server configuration is done through `opts.servers` in plugin specs and applied via `vim.lsp.config()`.

3. **Lazy loading keymaps**: If you add keymaps for a plugin in `lua/config/keymaps/keys.lua`, the plugin name in the table key must exactly match the lazy.nvim plugin spec name (e.g. `"grug-far.nvim"`, not `"grug-far"`). Otherwise the keys won't be attached and the keymap will silently not lazy-load.

4. **Adding a new language**: Use `lua/plugins/extras/lang/example.lua` as a template and the `LangSpec` generator. Do not manually create separate specs for treesitter/mason/lsp/conform/lint unless the generator cannot express what you need.

5. **Mason tool availability**: Language modules guard `cmdtools` behind host executable checks. Adding a tool to `cmdtools` does not guarantee it installs if the language runtime is missing.

6. **Global state**: `_G.dump`, `_G.is_debug`, `_G.U`, `_G.LazyUtil`, and the `Snacks` global are intentionally set. Avoid shadowing them.

7. **No tests**: There are no unit tests. Validate changes by starting Neovim, opening a relevant filetype, and exercising the feature (`:LspInfo`, `:LazyFormat`, `:FzfLua`, etc.).

8. **No top-level `require` of plugin modules in spec files**: spec files are executed while lazy.nvim parses specs. A top-level `require("lspconfig.util")` (or any lazy plugin's module) makes lazy mark that plugin `rtp_loaded` and load it at startup, along with its dependencies. Put such requires inside `opts`/`config`/callbacks. Also, `root_dir` for `vim.lsp.config` takes `(bufnr, on_dir)`; the old `lspconfig.util.root_pattern()` return value does not fit that signature. To check what loads at startup, wrap `require("lazy.core.loader")._load` and print the reason for each load.

9. **External tool proxy**: `lua/plugins/lsp.lua` still supports `GITHUB_PROXY` for Mason/LSP server downloads. Tree-sitter parser/query downloads no longer use the old `GITHUB_PROXY` parser URL patch; configure `HTTPS_PROXY`, `ALL_PROXY`, curl, or Git proxy settings instead.

## When Modifying Code

- Read the matching LazyVim source URL in comments when present; many modules are derived from LazyVim's implementation.
- If adding a new utility, expose it through `lua/util/init.lua` so it is reachable as `U.<name>`.
- If adding a new plugin, consider whether its keys belong in `lua/config/keymaps/keys.lua` (for lazy attachment) or directly in the spec.
- Run `stylua .` before finishing if stylua is available.
