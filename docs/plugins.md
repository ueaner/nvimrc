# 插件清单

> 生成日期：2026-12-06 · Neovim v0.12.7 · **已于 2026-12-06 执行完毕**，本文即当前配置的插件清单。增删插件时请同步更新本文。
> 使用场景：**以查看代码和轻量编辑为主，不需要测试和调试**。
> 维护状态来源：GitHub API `archived` / `pushed_at`（2026-12-06 查询）。「最近推送」是仓库最后一次 push 的日期，不等于发版日期。

## 选型原则

1. **能用 Neovim 0.12 内置功能或 snacks 已有模块解决的，就不装插件。**
2. 同一功能只留一个实现。
3. 不引入已停维的插件，同时比较维护节奏，不只看 LazyVim 默认选什么。

| 标记 | 含义 |
|---|---|
| 🟢 活跃 | 6 个月内有推送 |
| 🟡 放缓 | 6–18 个月无推送，未归档 |
| 🔴 停维 | 已归档、声明 unmaintained，或 18 个月以上无推送 |

## ⚠️ 生态风险

- **snacks.nvim 从 2026-05-25 起没有新提交**，folke 系插件整体放缓。已经在用的 snacks 模块继续保留，
  但 picker 选 fzf-lua（活跃），文件树用 neo-tree（活跃），不再往 snacks 上迁移新功能。
- **kulala.nvim 换了组织**：`mistweaverco/kulala.nvim` → `dont-be-evil-company/kulala.nvim`（同一个仓库，
  最近在把核心移植到 Go）。spec 里的 URL 要改，升级时留意 breaking change。

---

## 一、保留的插件（34 个）

### 核心（5）

| 插件 | 功能 | 最近推送 | 状态 |
|---|---|---|---|
| folke/lazy.nvim | 插件管理器 | 2026-06-29 | 🟢 |
| folke/snacks.nvim | 工具集，用到的模块见下文第三节 | 2026-05-25 | 🟡 维持现状 |
| nvim-lua/plenary.nvim | Lua 工具库（neo-tree 依赖） | 2026-04-10 | 🟢 |
| MunifTanjim/nui.nvim | UI 组件库（neo-tree 依赖） | 2026-08-22 | 🟢 |
| nvim-mini/mini.icons | 文件和 LSP kind 图标，并 mock nvim-web-devicons | 2026-11-20 | 🟢 |

### LSP（5）

| 插件 | 功能 | 最近推送 | 状态 |
|---|---|---|---|
| neovim/nvim-lspconfig | 提供各 server 的 `lsp/*.lua` 默认配置，配合 `vim.lsp.config/enable` 使用 | 2026-12-02 | 🟢 |
| mason-org/mason.nvim | 安装 LSP server / formatter / linter 二进制 | 2026-06-19 | 🟢 |
| mason-org/mason-lspconfig.nvim | 把 mason 包名映射到 lspconfig server 名 | 2026-12-02 | 🟢 |
| folke/lazydev.nvim | 编辑 Neovim 配置时给 LuaLS 补类型 | 2026-03-14 | 🟢 |
| b0o/SchemaStore.nvim | 给 jsonls / yamlls 提供 JSON Schema | 2026-12-05 | 🟢 |

### 补全（2）

| 插件 | 功能 | 最近推送 | 状态 |
|---|---|---|---|
| **saghen/blink.cmp** 🆕 | 补全引擎，内置 LSP / path / buffer / snippet 源 | 2026-12-04 | 🟢 |
| rafamadriz/friendly-snippets | 常用代码片段集合 | 2026-11-08 | 🟢 |

### 格式化与 Lint（2）

| 插件 | 功能 | 最近推送 | 状态 |
|---|---|---|---|
| stevearc/conform.nvim | 保存时格式化（`U.format` 的主格式化器） | 2026-12-02 | 🟢 |
| mfussenegger/nvim-lint | 调用外部 linter（python / yaml / typescript / php 有配置）。只看 LSP 诊断就够的话可以删 | 2026-11-19 | 🟢 |

### Treesitter（3）

| 插件 | 功能 | 最近推送 | 状态 |
|---|---|---|---|
| nvim-treesitter/nvim-treesitter (main) | parser 安装与查询管理（高亮、缩进） | 2026-12-05 | 🟢 |
| nvim-treesitter/nvim-treesitter-context | 顶部固定显示当前函数/类，读长函数时很有用 | 2026-11-30 | 🟢 |
| nvim-treesitter/nvim-treesitter-textobjects | 按函数/类/参数选择和跳转（`af`/`if`/`]f`） | 2026-09-03 | 🟢 |

### 编辑（4）

| 插件 | 功能 | 最近推送 | 状态 |
|---|---|---|---|
| folke/flash.nvim | 标签跳转、增强 `f/t`、treesitter 选区 | 2026-08-22 | 🟢 |
| folke/which-key.nvim | 快捷键提示面板 | 2025-10-28 | 🟡 功能稳定 |
| folke/ts-comments.nvim | 增强原生 `gc` 对 tsx/vue 等嵌入语言的注释符 | 2026-06-29 | 🟢 |
| **MagicDuck/grug-far.nvim** 🆕 | 项目级查找替换（ripgrep），替换 nvim-spectre | 2026-10-21 | 🟢 |

### 导航 / 文件 / Git（7）

| 插件 | 功能 | 最近推送 | 状态 |
|---|---|---|---|
| **ibhagwan/fzf-lua** | 唯一的模糊查找器：文件、grep、buffer、LSP 符号/引用、诊断、git、帮助；同时接管 `vim.ui.select` | 2026-12-04 | 🟢 |
| nvim-neo-tree/neo-tree.nvim | 侧边栏文件树，用来看项目结构 | 2026-11-10 | 🟢 |
| stevearc/oil.nvim | 把目录当 buffer 编辑，用来批量改名、移动 | 2026-12-02 | 🟢 |
| stevearc/aerial.nvim | 代码大纲侧栏，并提供 lualine 面包屑 | 2026-12-02 | 🟢 |
| lewis6991/gitsigns.nvim | 行号旁的 git 变更标记、hunk 预览/暂存/回退、行内 blame | 2026-12-04 | 🟢 |
| **esmuellert/codediff.nvim** 🆕 | diff/review 工作区（新 tab 打开）：VSCode 风格逐字符 diff、按文件或 hunk 暂存/丢弃、PR（`:CodeDiff pr 123`）、文件/行区间历史、目录对比（`<leader>gc` → `:CodeDiff dir a b`，不要求在 git 仓库内）、合并冲突解决。首次使用自动下载原生 diff 库。和 gitsigns 分工：gitsigns 管日常 buffer，codediff 管集中 review | 2026-12-04 | 🟢 |
| **stevearc/quicker.nvim** 🆕 | quickfix/loclist 美化：对齐、语法高亮、`>`/`<` 展开或收起上下文，直接编辑后 `:w` 写回文件 | 2026-12-02 | 🟢 |

### 界面（3）

| 插件 | 功能 | 最近推送 | 状态 |
|---|---|---|---|
| folke/tokyonight.nvim | 主题 | 2026-11-29 | 🟢 |
| nvim-lualine/lualine.nvim | 状态栏，并用 `tabline` 的 `buffers` 组件显示顶部 buffer line（顶替 bufferline） | 2026-05-31 | 🟢 |
| lukas-reineke/indent-blankline.nvim | 缩进线和当前作用域高亮（选它而不是 snacks.indent，因为更新更频繁） | 2026-12-02 | 🟢 |

### 工具（3）

| 插件 | 功能 | 最近推送 | 状态 |
|---|---|---|---|
| MeanderingProgrammer/render-markdown.nvim | 在 buffer 内渲染 Markdown | 2026-12-02 | 🟢 |
| dont-be-evil-company/kulala.nvim | 在 `.http` 文件里发 HTTP/GraphQL/gRPC 请求 | 2026-12-02 | 🟢（换了组织） |
| catgoose/nvim-colorizer.lua | 颜色值实时着色 | 2026-07-14 | 🟢 |

---

## 二、用内置功能代替插件

| 需求 | 0.12 内置 / snacks | 代替的插件 |
|---|---|---|
| LSP 重命名 | `grn`（`vim.lsp.buf.rename`） | inc-rename |
| Code action | `gra`，配合 fzf-lua 的 ui_select | actions-preview |
| 引用 / 实现 / 类型定义 | `grr` / `gri` / `grt`，或 fzf-lua 的 `lsp_*` | — |
| 诊断列表 | `]d` / `[d`、`vim.diagnostic.setloclist()`、fzf-lua 的 `diagnostics_*` | trouble.nvim |
| 注释 | 原生 `gc` / `gcc` | — |
| buffer line / 切换 | lualine 的 `tabline`（`buffers` 组件）+ `<leader>b1`…`b9`、fzf-lua 的 `buffers`、`[b`/`]b` | bufferline |
| 搜索 TODO | fzf-lua 的 `grep` 搜 `TODO\|FIXME` | todo-comments |
| HTML 标签闭合 | blink.cmp / LSP 补全 | nvim-ts-autotag |
| 启动耗时分析 | `:Lazy profile`、`nvim --startuptime` | vim-startuptime |
| 代码折叠 | `foldmethod=expr`：默认 `vim.treesitter.foldexpr()`，server 支持 `foldingRange` 时在 LspAttach 切到 `vim.lsp.foldexpr()`；`foldtext=""` 保留高亮，默认全展开 | nvim-ufo |
| Undotree | `:packadd nvim.undotree`（`:Undotree`） | undotree |
| 目录对比（项目副本） | `<leader>gC` → `:DirDiff a b`：封装 `nvim.difftool`，在新 tab 打开，结果进 quickfix。默认走外部 `diff -qrN -x`，`.git`/`node_modules`/`target`/`dist` 等目录整个跳过、不遍历；`:DirDiff!` 额外识别重命名，但 Lua 扫描会遍历所有目录，忽略项只从结果中过滤。小目录用 `<leader>gc`（codediff，逐字符 diff，但不支持 ignore 和重命名识别） | — |

## 三、用到的 snacks 模块（不另装插件）

| 模块 | 用途 | 代替的插件 |
|---|---|---|
| `notifier` | 通知 | nvim-notify、noice |
| `input` | `vim.ui.input` | dressing.nvim |
| `scope` | 作用域文本对象 `ii`/`ai` 和跳转 `[i`/`]i`（只做检测，不画线，和 indent-blankline 不冲突） | — |
| `scroll` / `words` | 平滑滚动、高亮光标下符号的引用 | — |
| `terminal` | 浮动终端 | nvterm |
| `zen` / `dim` | 专注模式 | zen-mode、twilight |
| `toggle` / `rename` | 选项开关、文件改名后通知 LSP | — |
| `bigfile` | 超过 1.5MB 或压缩过的文件自动关闭 treesitter / LSP 等重功能，避免卡顿 | — |
| `gitbrowse` | `<leader>gB` 在 GitHub/GitLab 打开当前行或选区，`<leader>gY` 复制链接 | — |

---

## 四、已删除的插件（66 个）

### 测试 / 调试 / REPL（不再需要）

nvim-dap、nvim-dap-ui、nvim-dap-virtual-text、nvim-dap-go、nvim-dap-python、nvim-dap-vscode-js（🔴）、
one-small-step-for-vimkind、telescope-dap、cmp-dap（🔴）、neotest、neotest-go、neotest-python、neotest-jest、
neotest-plenary、nvim-coverage（🟡）、overseer.nvim、nvim-nio、iron.nvim

### 语言专用（改用普通 LSP）

| 插件 | 处理 |
|---|---|
| mrcjkb/rustaceanvim | 改成通过 lspconfig 直接启用 `rust_analyzer`；rustaceanvim 主要提供 runnables / 调试，用不上 |
| saecki/crates.nvim | 删除 |
| d2lang/d2-vim、ravsii/tree-sitter-d2 | 删除 |
| aklt/plantuml-syntax、weirongxu/plantuml-previewer.vim、tyru/open-browser.vim（🔴） | 删除 |
| tpope/vim-dadbod、vim-dadbod-ui、vim-dadbod-completion | 删除 |
| hudclark/grpc-nvim（🔴） | kulala 已覆盖 gRPC |

### 功能重复或已停维

| 插件 | 理由 |
|---|---|
| telescope.nvim 及 5 个扩展、sqlite.lua、browser-bookmarks（🔴） | 和 fzf-lua 重复。注意 telescope 本身仍活跃（2026-11-20），删它是因为重复，不是因为停维 |
| nvim-cmp、cmp-nvim-lsp、cmp-buffer、cmp-path、nvim-snippets（🔴） | 换成 blink.cmp。nvim-cmp 本身仍活跃 |
| dressing.nvim（🔴 已归档） | snacks.input + fzf-lua ui_select |
| nvim-notify、noice.nvim | snacks.notifier |
| bufferline（🟡，2025-01 起无推送） | lualine 的 tabline（`buffers` 组件），不增加插件 |
| nvterm（🔴 unmaintained） | Snacks.terminal |
| edgy.nvim | 固定布局主要是给测试、调试、数据库面板用的，现在用不上 |
| trouble.nvim、todo-comments | 见第二节 |
| outline.nvim、nvim-navic | aerial 已覆盖 |
| nvim-treehopper | flash 已覆盖 |
| zen-mode、twilight | Snacks.zen / dim |
| nvim-spectre | grug-far |
| inc-rename、actions-preview | 内置 `grn` / `gra` |
| refactoring.nvim、async.nvim | 重构不属于轻量编辑 |
| nvim-ts-autotag | 不常用 |
| catppuccin | 只保留一个主题 |
| translate.nvim、nvim-jqx（🟡）、nvim-toc、npm-filetypes.vim（🔴）、vim-startuptime | 不再使用 |

### 死代码 / 已禁用

`extras/tools/codeium.lua`、`ui/winbar.lua`（incline）开头都是 `if true then return {} end`；`ui/scrollbar.lua`（satellite）和 `extras/tools/sniprun.lua` 已禁用。整文件删除。

---

## 五、执行记录（2026-12-06）

除了删除插件本身，还连带做了这些修改：

- **langspec**：去掉 `dap` / `test` 字段和对应的生成逻辑；6 个语言文件里的调试器、测试适配器，以及 mason 里的
  delve / debugpy / php-debug-adapter / js-debug-adapter / codelldb 都已删除。
- **Rust**：去掉 rustaceanvim，改成通过 langspec 用 lspconfig 启用 `rust_analyzer`，原来的 settings 保留，
  `CARGO_BUILD_TARGET_DIR` 改成通过 `cmd_env` 设置。
- **补全**：`lsp.lua` 里通过 `blink.cmp` 的 `get_lsp_capabilities()` 合并 LSP capabilities；lazydev 改成 blink 源。
- **快捷键**（`lua/config/keymaps/keys.lua`）：telescope 的键位换成 fzf-lua，键位本身基本不变；
  `<leader>fc`（cheat）删除，`<leader>fp` 改成 zoxide。trouble 的键位换成 fzf-lua 的 diagnostics，
  todo 改成 grep；`ga` 换成 fzf-lua 的 code action 预览；`<leader>cn` 改用内置的 `vim.lsp.buf.rename`；
  `<leader>tt` 换成 Snacks.terminal，`gz` 换成 Snacks.zen；dap / neotest / iron / bufferline 等的键位全部删除。
  另外新增了 `<leader>:`、`<leader>fh`、`<leader>fS`。
- **which-key**：去掉 debug / test / translate 分组，`<leader>t` 改成 terminal，`<leader>r` 改成 http request。
- **lualine**：去掉 noice / dap 组件，新增 aerial 面包屑，extensions 换成 oil / fzf；用 `tabline` 的 `buffers` 组件显示顶部 buffer line（带序号，`<leader>b1`…`b9` 跳转），多个 tabpage 时右侧显示 tabs。
- **ui**：snacks 关闭 `indent`，保留 `scope`（文本对象和跳转）；缩进线由 indent-blankline 负责。
- **neo-tree**：显式声明依赖 plenary / nui（原来是靠 telescope 等插件间接带进来的）。
- **kulala**：spec 里的 URL 改成 `dont-be-evil-company/kulala.nvim`，本地 clone 的 origin 也已经改过来。
- **其它**：`lazy.lua` 关闭 `rocks`（没有插件依赖 luarocks）；pnpm rc 的 filetype 改成内置的 `dosini`
  （顶替 npm-filetypes.vim）；`util/dap.lua` 已删除；`util/bufinfo.lua`（`<leader>mb`）已重写：用 Snacks.win 显示 markdown，分为 File / LSP（各 client 支持的功能，以及「已启用但没有 attach」的 server 和原因）/ Diagnostics / Tooling（formatter，包括 conform 配置但不可用的工具；linter；treesitter 的高亮、缩进和注入语言；blink 补全源）/ Indentation（含 editorconfig）/ Toggles 几块；只有它在用的 `util/floatwin.lua` 也一并删除；
  `config/init.lua` 删掉已删除插件的 filetype 和图标；README、`docs/keymaps.md`、`AGENTS.md` 都已同步更新。

- **启动加载**：`lang/toml.lua` 在文件顶层 `require("lspconfig.util")`，导致 nvim-lspconfig 连同 mason、mason-lspconfig、blink.cmp
  在每次启动时都会加载（不带文件时约 38ms），而且旧的 `root_pattern()` 签名和 0.11+ 的 `root_dir(bufnr, on_dir)` 不兼容，
  taplo 一直没有 attach。已改成 `vim.fs.root()` 写法：不带文件启动时只加载 12 个插件，taplo 也能正常 attach 了。

### 验证

- 所有 Lua 文件都能通过 `loadfile()` 语法检查。
- `nvim --headless` 启动没有报错；lazy.nvim 解析出的正好是 32 个插件（之后加了 quicker.nvim、codediff.nvim，现为 34 个）。
- 强制加载全部插件没有报错；打开 Lua 文件时 lua_ls 能正常 attach，`snippetSupport=true`（说明 blink 的
  capabilities 已生效）；`vim.ui.select` 已由 fzf-lua 接管；主要键位和命令（GrugFar / FzfLua / AerialToggle /
  Neotree / Oil）都存在。
- 未验证：`snacks.input` 只在 `UIEnter` 时接管 `vim.ui.input`，headless 下测不到；stylua 未安装，没有跑格式化。

## 六、后续评估（2026-12-06）

- **新增**：代码折叠、snacks.bigfile、Snacks.gitbrowse、quicker.nvim、codediff.nvim。
- **esmuellert/codediff.nvim**（🟢）不能代替 gitsigns：它是独立的 diff/review 工作区（VSCode 风格 diff、按文件或 hunk 暂存、PR/历史/冲突解决），不在普通 buffer 里显示变更标记，也没有行内 blame。因此两个一起装，codediff 负责集中 review。不要装原版 `sindrets/diffview.nvim`（2024-08 后没有推送 🔴）。
- **不加**：persistence.nvim（🟡，`oldfiles` 和 zoxide 够用）；AI 行内补全可以用 0.12 内置的 `vim.lsp.inline_completion` 配 `copilot-language-server`，不需要插件。

## 七、复查维护状态

建议每季度跑一次（需要 `GITHUB_TOKEN`，否则会被限流到 60 次/小时）：

```sh
nvim --headless -c 'lua for _,p in ipairs(require("lazy").plugins()) do
  io.stdout:write((p.url or p.name):gsub("https://github.com/",""):gsub("%.git$","").."\n") end' -c qa 2>&1 |
while read -r r; do
  curl -s -H "Authorization: Bearer $GITHUB_TOKEN" "https://api.github.com/repos/$r" |
    python3 -I -c 'import json,sys; d=json.load(sys.stdin)
print(d.get("full_name",sys.argv[1]), "ARCHIVED" if d.get("archived") else "", (d.get("pushed_at") or "?")[:10], sep="\t")' "$r"
done | sort -t$'\t' -k3
```

结果里 `full_name` 和输入不一致，说明仓库被转移或改名（例如 kulala），要更新 spec 里的 URL。
