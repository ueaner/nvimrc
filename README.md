# Nvim configuration

![nvim-preview](https://github.com/ueaner/nvimrc/assets/318253/df1004d3-8419-4c9f-9bea-5e2bf10c83f5)

## 🚀 Getting Started

- Make a backup of your current Neovim files:

```sh
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
```

- Clone nvimrc

```sh
git clone https://github.com/ueaner/nvimrc ~/.config/nvim
```

- Remove the `.git` folder, so you can add it to your own repo later

```sh
rm -rf ~/.config/nvim/.git
```

- Start Neovim!

```sh
nvim
```

## ⚡️ Requirements

- Neovim **nightly** or **latest** version. See [here](https://github.com/neovim/neovim/releases/tag/nightly) and [here](https://github.com/neovim/neovim/releases/tag/stable)
- a [Nerd Font](https://www.nerdfonts.com/) **_(optional)_**. See [here](https://github.com/ueaner/dotfiles/blob/main/ansible/roles/fonts/tasks/main.yml)
- a **C** compiler, `curl`, and `tree-sitter` CLI 0.26.1 or later for `nvim-treesitter`. See [here](https://github.com/nvim-treesitter/nvim-treesitter#requirements)
- use standard proxy environment variables such as `HTTPS_PROXY` or `ALL_PROXY` for Tree-sitter parser/query downloads

## ⌨️ Keymaps

See [keymaps.md](docs/keymaps.md).

## ✨ Features

A minimal setup focused on **reading code and light editing** (no in-editor testing/debugging).
See [docs/plugins.md](docs/plugins.md) for the full plugin list and maintenance status.

- [LazyVim] for Neovim setup powered by [💤 lazy.nvim] plugin management
- Package management with [mason.nvim]
- Syntax Highlighting with [Treesitter]
- Language Server Protocol with [Native LSP]
- Formatting with [conform.nvim]
- Linting with [nvim-lint]
- Auto Completion with [blink.cmp]
- Snippets with [friendly-snippets]
- Fuzzy Finding and Code Action previews with [fzf-lua]
- Find and Replace with [grug-far.nvim]
- File Explorer with [neo-tree.nvim] and [oil.nvim]
- Code Outline and breadcrumbs with [aerial.nvim]
- Live prompt for keymaps with [which-key.nvim]
- Quickly Jump with [flash.nvim]
- Colorscheme with [tokyonight.nvim]
- Statusline and buffer line with [lualine.nvim]
- Indent guides with [indent-blankline.nvim]
- Git integration with [gitsigns.nvim], open on GitHub via `Snacks.gitbrowse`
- Diff, PR and history review with [codediff.nvim]
- Better quickfix list with [quicker.nvim]
- Code folding via LSP `foldingRange` / Tree-sitter (built-in)
- Notifications, input, terminal and zen mode with [snacks.nvim]
- Markdown rendering with [render-markdown.nvim]
- Http Client with [kulala.nvim]
- icons with [mini.icons] and [vscode-codicons]

Supported Programming Languages:

- [Go]
- [Rust]
- [Python]
- [PHP]
- [TypeScript/JavaScript]
- [Bash/Zsh Script]
- etc.

## 📁 File Structure

<!-- prettier-ignore -->
```
lua
├── config
│   ├── init.lua         -- configure of icons, close_with_q list, etc.
│   ├── lazy.lua         -- configure lazy.nvim
│   ├── autocmds.lua
│   ├── keymaps          -- general and plugin-specific keymaps
│   └── options.lua
├── plugins
│   ├── ui              -- UI Appearance
│   ├── editor          -- Editor Features
│   ├── coding          -- Coding Features
│   ├── lsp.lua
│   ├── formatting.lua
│   ├── linting.lua
│   ├── treesitter.lua
│   └── extras
│       ├── langspec.lua -- language spec generator
│       ├── tools
│       │   ├── colorizer.lua
│       │   ├── preview.lua  -- render-markdown
│       │   ├── rest.lua     -- kulala
│       │   └── vidir.lua    -- oil
│       └── lang         -- language specific extension modules
│           ├── yaml.lua
│           ├── python.lua
│           ├── go.lua
│           └── ...
└── util                -- shared utilities exposed through _G.U
```

Contents of ui, editor and coding directories:

- `UI Appearance`: colorscheme, statusline, indent, icons, snacks (notifier, input, scroll, words), etc.
- `Editor Features`: which-key, fuzzy finder, find and replace, file explorer, outline, jump, git signs, etc.
- `Coding Features`: auto completion, snippets, comments, etc.

[LazyVim]: https://github.com/LazyVim/LazyVim/tree/7a36e2989c3d62e8dbaf4036f5c4551929c565a5
[💤 lazy.nvim]: https://github.com/folke/lazy.nvim
[mason.nvim]: https://github.com/mason-org/mason.nvim
[Treesitter]: https://github.com/nvim-treesitter/nvim-treesitter
[Native LSP]: https://github.com/neovim/nvim-lspconfig
[conform.nvim]: https://github.com/stevearc/conform.nvim
[nvim-lint]: https://github.com/mfussenegger/nvim-lint
[blink.cmp]: https://github.com/saghen/blink.cmp
[friendly-snippets]: https://github.com/rafamadriz/friendly-snippets
[fzf-lua]: https://github.com/ibhagwan/fzf-lua
[grug-far.nvim]: https://github.com/MagicDuck/grug-far.nvim
[neo-tree.nvim]: https://github.com/nvim-neo-tree/neo-tree.nvim
[oil.nvim]: https://github.com/stevearc/oil.nvim
[aerial.nvim]: https://github.com/stevearc/aerial.nvim
[gitsigns.nvim]: https://github.com/lewis6991/gitsigns.nvim
[quicker.nvim]: https://github.com/stevearc/quicker.nvim
[codediff.nvim]: https://github.com/esmuellert/codediff.nvim
[which-key.nvim]: https://github.com/folke/which-key.nvim
[flash.nvim]: https://github.com/folke/flash.nvim
[tokyonight.nvim]: https://github.com/folke/tokyonight.nvim
[lualine.nvim]: https://github.com/nvim-lualine/lualine.nvim
[indent-blankline.nvim]: https://github.com/lukas-reineke/indent-blankline.nvim
[snacks.nvim]: https://github.com/folke/snacks.nvim
[render-markdown.nvim]: https://github.com/MeanderingProgrammer/render-markdown.nvim
[kulala.nvim]: https://github.com/dont-be-evil-company/kulala.nvim
[mini.icons]: https://github.com/nvim-mini/mini.icons
[vscode-codicons]: https://github.com/microsoft/vscode-codicons/blob/main/dist/codicon.csv
[Go]: lua/plugins/extras/lang/go.lua
[Rust]: lua/plugins/extras/lang/rust.lua
[Python]: lua/plugins/extras/lang/python.lua
[PHP]: lua/plugins/extras/lang/php.lua
[TypeScript/JavaScript]: lua/plugins/extras/lang/typescript.lua
[Bash/Zsh Script]: lua/plugins/extras/lang/bash.lua
