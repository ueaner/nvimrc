# ⌨️ Keymaps

Uses [which-key.nvim] to live prompt for keymaps.
Just press any key like `,` will displays a popup with all possible keymaps starting with `,`.

![which-key]

## Table of contents

1.  [Modes](#modes)
2.  [General](#general)
3.  [Basic editing](#basic-editing)
4.  [Rich languages editing](#rich-languages-editing)
5.  [Multi-cursor and selection](#multi-cursor-and-selection)
6.  [Display](#display)
7.  [Find and replace](#find-and-replace)
8.  [Navigation](#navigation)
9.  [Buffers](#buffers)
10. [Fuzzy finder](#fuzzy-finder)
11. [Http request](#http-request)
12. [More](#more)

## Modes

References:

- `:help map-overview`
- `:help map-table`
- `:help vim-modes`
- `:help mode-switching`

Switch from normal mode to another mode, and then switch back to normal mode:

```help
           TO mode                Command                   Operator
                |    Insert    |   line     |   Visual   |  pending   |  Terminal  |
                +--------------+------------+------------+------------+------------+
   FROM Normal  | i,a,o,c,etc. |     :      | v,V,<C-v>  |  v,c,d,y   |    i,a     |
BACK TO Normal  |    <Esc>     |   <Esc>    |   <Esc>    |   <Esc>    | <Esc><Esc> |

FROM Normal TO Insert mode commands: `i, I, a, A, o, O, c, C, gi`
FROM Terminal TO Normal mode keyset: `tmap <Esc><Esc> <C-\><C-n>`
```

## General

| Key          | Description                  | Mode | Provider |
| ------------ | ---------------------------- | ---- | -------- |
| `<esc>`      | Escape and clear hlsearch    | all  | esc      |
| `<esc><esc>` | Terminal mode to normal mode | t    | terminal |

## Basic editing

| Key             | Description                        | Mode    | Provider     |
| --------------- | ---------------------------------- | ------- | ------------ |
| `y`             | Yank selected                      | v       | register     |
| `p`             | Put the text after the cursor      | n, v    | register     |
| `P`             | Put the text before the cursor     | n, v    | register     |
| `x`             | Delete char, same as `dl`          | n, v    | register     |
| `X`             | Delete char, same as `dh`          | n, v    | register     |
| `cc`            | Editing line                       | n -> i  | register     |
| `dd`            | Delete line                        | n       | register     |
| `yy`            | Yank line                          | n       | register     |
| `C`             | Delete to end of line              | n -> i  | register     |
| `D`             | Delete to end of line              | n, v    | register     |
| `Y`             | Yank to end of line                | n, v    | register     |
| `<A-j>`         | Move line/block down               | n, i, v | move         |
| `<A-k>`         | Move line/block up                 | n, i, v | move         |
| `u`             | Undo                               | n       | undo         |
| `<C-r>`         | Redo                               | n       | redo         |
| `o`             | Insert line below                  | n       | Insert-mode  |
| `O`             | Insert line above                  | n       | Insert-mode  |
| `%`             | Jump to matching bracket           | n       | motion       |
| `>>`            | Indent line                        | n       | motion       |
| `<<`            | Outdent line                       | n       | motion       |
| `>`             | Indent line                        | v       | motion       |
| `<`             | Outdent line                       | v       | motion       |
| `^`             | Go to beginning of line            | n, v    | motion       |
| `$`             | Go to end of line                  | n, v    | motion       |
| `gg`            | Go to first line                   | n, v    | motion       |
| `G`             | Go to last line                    | n, v    | motion       |
| `j`             | Move cursor down                   | n, v    | motion       |
| `k`             | Move cursor up                     | n, v    | motion       |
| `H`             | To Header (top) line of window     | n, v    | motion       |
| `M`             | To Middle line of window           | n, v    | motion       |
| `L`             | To Last (bottom) line of window    | n, v    | motion       |
| `<C-f>`         | Scroll page down                   | n, v    | scrolling    |
| `<C-b>`         | Scroll page up                     | n, v    | scrolling    |
| `<C-d>`         | Scroll page down (half a screen)   | n, v    | scrolling    |
| `<C-u>`         | Scroll page up (half a screen)     | n, v    | scrolling    |
| `zz`            | Scroll cursor to center screen     | n, v    | scrolling    |
| `za`            | Toggle fold under cursor           | n       | fold         |
| `zA`            | Toggle all folds under cursor      | n       | fold         |
| `gcc`           | Toggle line comment                | n       | various      |
| `gc`            | Toggle selected comment            | v       | various      |
| `dgc`           | Delete comment                     | v       | various      |
| `f{char}`       | Enhanced f/t motions               | n       | [flash.nvim] |
| `s{char}{char}` | Jump by 2-character search pattern | n       | [flash.nvim] |

Command-line mode uses readline-style keymaps.

## Rich languages editing

- prefix: `<leader>c` for code
- prefix: `gr` for LSP

| Key          | Description                       | Mode | Provider   |
| ------------ | --------------------------------- | ---- | ---------- |
|              | auto completion                   | i    | [blink.cmp] |
| `K`          | Hover                             | n    | LSP        |
| `gK`         | Trigger Signature Help            | n    | LSP        |
| `<c-k>`      | Trigger Signature Help            | i    | LSP        |
| `<leader>cf` | Format Document                   | n    | LSP        |
| `<leader>cf` | Format Range                      | v    | LSP        |
| `ge`         | Goto D[e]claration                | n    | LSP        |
| `gd`         | Goto Definition                   | n    | LSP        |
| `grt`        | Goto Type Definition              | n    | LSP        |
| `gri`        | Goto Implementation               | n    | LSP        |
| `grr`        | Find References                   | n    | LSP        |
| `<leader>cn` | Rename                            | n    | LSP        |
| `grn`        | Rename                            | n    | LSP        |
| `<leader>ca` | Code Action                       | n, v | LSP        |
| `ga`         | Code Action Preview               | n, v | [fzf-lua]  |
| `gra`        | Code Action                       | n, v | LSP        |
| `<leader>cl` | Code Lens                         | n, v | LSP        |
| `<leader>cc` | Code Clean                        | n    | LSP        |
| `<leader>fs` | Goto Document Symbol              | n    | [fzf-lua]  |
| `gO`         | Goto Document Symbol              | n    | LSP        |
| `gf`         | Goto File                         | n, v | editing    |
| `gi`         | Move to last insertion and INSERT | n    | insert     |
| `gw`         | Highlighting word under cursor    | n    | keymaps    |
| `z=`         | Spelling suggestions              | n    | spell      |

## Multi-cursor and selection

Select first `{Visual}`, then operate `{motion}`. eg: `v -> c d y p i`.

See `:help text-objects`, command usage rules `[command] [text object | motion]` based on `[mode]`. eg: `vi<x ciw da" ya{`.

| Key       | Description                                     | Mode | Provider          |
| --------- | ----------------------------------------------- | ---- | ----------------- |
| `v`       | (Visual charwise) Select char                   | n    | Visual-mode       |
| `V`       | (Visual linewise) Select current line           | n    | Visual-mode       |
| `<C-v>`   | (Visual blockwise) Select current column        | n    | Visual-mode       |
| `gv`      | Select last selected contents                   | n    | Visual-mode       |
| `v <C-f>` | Select page down                                | n    | Visual-mode       |
| `v <C-b`  | Select page up                                  | n    | Visual-mode       |
| `V H`     | Select to top line of window                    | n    | Visual-mode       |
| `V L`     | Select to bottom line of window                 | n    | Visual-mode       |
| `<C-v> j` | Select line below                               | n    | Visual-mode       |
| `<C-v> k` | Select line above                               | n    | Visual-mode       |
| `I`       | Insert cursor at before of each selected column | v    | Insert-mode       |
| `A`       | Insert cursor at after of each selected column  | v    | Insert-mode       |
| `S`       | Select syntax node (`vS`, `dS`, `yS`)           | n, o, x | [flash.nvim]   |
| `ii`/`ai` | Inner/around indent scope                       | o, x | [snacks.nvim]     |

## Display

- prefix: `<leader>g` for git
- prefix: `<leader>m` for manager/info
- prefix: `<leader>u` for ui
- prefix: `<leader>v` for tool

| Key          | Description          | Mode | Provider          |
| ------------ | -------------------- | ---- | ----------------- |
| `gz`         | Zen Mode             | n    | [snacks.nvim]     |
| `<C-=>`      | Zoom in              | n, t | system            |
| `<C-->`      | Zoom out             | n, t | system            |
| `<leader>e`  | File Explorer        | n, t | [neo-tree.nvim]   |
| `ge`         | Git Explorer         | n    | [neo-tree.nvim]   |
| `<leader>o`  | Outline              | n    | [aerial.nvim]     |
| `<leader>cs` | Outline              | n    | [aerial.nvim]     |
| `<leader>tt` | Terminal             | n, t | [snacks.nvim]     |
| `<leader>gg` | Lazygit              | n    | [lazygit]         |
| `<leader>gt` | Tig                  | n    | [tig]             |
| `<leader>gd` | Diff Working Tree    | n    | [codediff.nvim]   |
| `<leader>gD` | Diff Staged          | n    | [codediff.nvim]   |
| `<leader>gf` | File / Line History  | n, x | [codediff.nvim]   |
| `<leader>gl` | Repo History         | n    | [codediff.nvim]   |
| `<leader>gc` | Compare Directories (`:CodeDiff dir a b`) | n | [codediff.nvim] |
| `<leader>gC` | Compare Directories (`:DirDiff a b` skips .git/node_modules/...; `:DirDiff!` also detects renames) | n | nvim.difftool |
| `o` / `<CR>` | Open diff (CodeDiff list) | n | [codediff.nvim]   |
| `<leader>gB` | Git Browse (open)    | n, x | [snacks.nvim]     |
| `<leader>gY` | Git Browse (copy)    | n, x | [snacks.nvim]     |
| `<leader>mz` | Lazy                 | n    | [lazy.nvim]       |
| `<leader>mm` | Mason                | n    | [mason.nvim]      |
| `<leader>ml` | Lsp Info             | n    | [nvim-lspconfig]  |
| `<leader>mt` | Treesitter Health    | n    | [nvim-treesitter] |
| `<leader>mc` | Conform Info         | n    | [conform.nvim]    |
| `<leader>mf` | Lazy Format Info     | n    | LazyFormatInfo    |
| `<leader>mb` | Buffer Info          | n    | [util.ui]         |
| `<leader>mk` | Which Key            | n    | [which-key.nvim]  |
| `<leader>mn` | Notification History | n    | [snacks.nvim]     |
| `<leader>un` | Dismiss Notifications | n   | [snacks.nvim]     |
| `<leader>um` | Markdown Render      | n    | [render-markdown.nvim] |

## Find and replace

| Key          | Description          | Mode    | Provider        |
| ------------ | -------------------- | ------- | --------------- |
| `<leader>fr` | Replace in files     | n, v    | [grug-far.nvim] |
| `<leader>/`  | Find in files (grep) | n, v    | [fzf-lua]       |
| `*`          | Search forward       | n, v    | pattern         |
| `#`          | Search backward      | n, v    | pattern         |
| `n`          | Find next            | n, x, o | pattern         |
| `N`          | Find previous        | n, x, o | pattern         |

## Navigation

- prefix: `<leader>x` for diagnostics/quickfix

| Key          | Description                    | Mode | Provider             |
| ------------ | ------------------------------ | ---- | -------------------- |
| `:{number}`  | Go to Line                     | n    | cmdline              |
| `<leader>ff` | Go to File                     | n    | [fzf-lua]            |
| `<leader>fs` | Find Symbols                   | n    | [fzf-lua]            |
| `<leader>fS` | Find Workspace Symbols         | n    | [fzf-lua]            |
| `<leader>xt` | Todo (grep TODO/FIXME/...)     | n    | [fzf-lua]            |
| `<leader>xx` | Diagnostics                    | n    | [fzf-lua]            |
| `<leader>xX` | Document Diagnostics           | n    | [fzf-lua]            |
| `<leader>xl` | Location List (toggle)         | n    | [quicker.nvim]       |
| `<leader>xq` | Quickfix List (toggle)         | n    | [quicker.nvim]       |
| `>` / `<`    | Expand / collapse context (qf) | n    | [quicker.nvim]       |
| `[q`         | Previous Quickfix              | n    | quickfix             |
| `]q`         | Next Quickfix                  | n    | quickfix             |
| `[i`         | Top of indent scope            | n    | [snacks.nvim]        |
| `]i`         | Bottom of indent scope         | n    | [snacks.nvim]        |
| `<C-i>`      | Go forward                     | n    | jumplist             |
| `<C-o>`      | Go backward                    | n    | jumplist             |
| `]d`         | Next Diagnostic                | n    | LSP                  |
| `[d`         | Prev Diagnostic                | n    | LSP                  |
| `]e`         | Next Error                     | n    | LSP                  |
| `[e`         | Prev Error                     | n    | LSP                  |
| `]w`         | Next Warning                   | n    | LSP                  |
| `[w`         | Prev Warning                   | n    | LSP                  |
| `]]`         | Next Reference                 | n    | LSP                  |
| `[[`         | Prev Reference                 | n    | LSP                  |
| `` `{A-Z} `` | Jump to the mark {a-zA-Z}      | n    | marks                |
| `m{a-zA-Z'}` | Set mark {a-zA-Z}              | n    | marks                |

## Buffers

- prefix: `<leader><tab>` for tabpage
- prefix: `<leader>w` for windows
- prefix: `<leader>b` for buffers

| Key           | Description                        | Mode    | Provider          |
| ------------- | ---------------------------------- | ------- | ----------------- |
| **tabpage**   |                                    |         | tabpage           |
|               | Last Tab                           | n       |                   |
|               | First Tab                          | n       |                   |
|               | New Tab                            | n       |                   |
|               | Next Tab                           | n       |                   |
|               | Close Tab                          | n       |                   |
|               | Previous Tab                       | n       |                   |
| **windows**   |                                    |         | windows           |
| `<C-h>`       | Go to left window                  | n       |                   |
| `<C-j>`       | Go to lower window                 | n       |                   |
| `<C-k>`       | Go to upper window                 | n       |                   |
| `<C-l>`       | Go to right window                 | n       |                   |
| `<A-Up>`      | Increase window height             | n       |                   |
| `<A-Down>`    | Decrease window height             | n       |                   |
| `<A-Left>`    | Decrease window width              | n       |                   |
| `<A-Right>`   | Increase window width              | n       |                   |
| `<leader>w-`  | Split window below                 | n       |                   |
| `<leader>w\|` | Split window right                 | n       |                   |
| `<leader>-`   | Split window below                 | n       |                   |
| `<leader>\|`  | Split window right                 | n       |                   |
| `<leader>ww`  | Switch to Other window             | n       |                   |
| `<leader>wd`  | Delete window                      | n       |                   |
| **buffers**   |                                    |         | buffers           |
| `<leader>bn`  | New File                           | n       | editing           |
| `<C-s>`       | Save file                          | n, i, v | editing           |
| `<C-p>`       | Prev buffer                        | n       |                   |
| `<C-n>`       | Next buffer                        | n       |                   |
| `[b`          | Prev buffer                        | n       | buffers           |
| `]b`          | Next buffer                        | n       | buffers           |
| `<leader>,`   | Switch Buffer                      | n       | [fzf-lua]         |
| `<leader>b1`…`<leader>b9` | Go to Buffer 1-9 (index shown in buffer line) | n | [lualine.nvim] |
| `<leader>bb`  | Switch to Other Buffer             | n       | editing           |
| `<leader>bd`  | Delete Buffer                      | n       | [util.ui]         |
| `<leader>bo`  | Delete Other Buffers (Buffer Only) | n       | [util.ui]         |

## Fuzzy finder

- prefix: `<leader>f` for file/find

| Key               | Description               | Mode | Provider  |
| ----------------- | ------------------------- | ---- | --------- |
| `<leader><space>` | FzfLua Builtin            | n    | [fzf-lua] |
| `<leader>fa`      | same as `<leader><space>` | n    | [fzf-lua] |
| `<leader>,`       | Switch Buffer             | n    | [fzf-lua] |
| `<leader>/`       | Find in Files (Grep)      | n    | [fzf-lua] |
| `<leader>/`       | Find in Files (Grep)      | v    | [fzf-lua] |
| `<leader>:`       | Command History           | n    | [fzf-lua] |
| `<leader>fk`      | Keymaps                   | n    | [fzf-lua] |
| `<leader>fh`      | Help Pages                | n    | [fzf-lua] |
| `<leader>fs`      | Go to Symbol              | n    | [fzf-lua] |
| `<leader>fS`      | Go to Workspace Symbol    | n    | [fzf-lua] |
| `<leader>ff`      | Find Files                | n    | [fzf-lua] |
| `<leader>fg`      | Find Git Files            | n    | [fzf-lua] |
| `<leader>fR`      | Recent                    | n    | [fzf-lua] |
| `<leader>fp`      | Find Project (zoxide)     | n    | [fzf-lua] |
| `<leader>fx`      | Find Plugin Config        | n    | [fzf-lua] |
| `<leader>fz`      | Find Plugin File          | n    | [fzf-lua] |

Grep with a glob: type `foo -- *.lua` in `<leader>/`.

## Http request

- prefix: `<leader>r` for http request (`.http` files)

| Key          | Description           | Mode | Provider      |
| ------------ | --------------------- | ---- | ------------- |
| `<leader>rr` | Run http request      | n    | [kulala.nvim] |
| `<leader>r.` | Run Last Http Request | n    | [kulala.nvim] |
| `<leader>rc` | Copy as cURL          | n    | [kulala.nvim] |
| `<leader>rp` | Paste from curl       | n    | [kulala.nvim] |
| `<leader>rs` | Show stats            | n    | [kulala.nvim] |
| `<leader>rq` | Close window          | n    | [kulala.nvim] |

## More

| Key              | Description                     | Mode | Provider    |
| ---------------- | ------------------------------- | ---- | ----------- |
| **Fuzzy Finder** | Keymaps inside `fzf-lua`        |      | fzf-lua     |
| `<F1>`           | Show help                       | i    | [fzf-lua]   |
| `<C-n>/<C-p>`    | Next/previous                   | i    | [fzf-lua]   |
| `<CR>`           | Confirm selection               | i    | [fzf-lua]   |
| `<Esc>`          | Close                           | i    | [fzf-lua]   |
| `<Tab>`          | Select/Deselect                 | i    | [fzf-lua]   |
| `<C-q>`          | Select all and send to quickfix | i    | [fzf-lua]   |
| `<C-x>`          | Jump to item by label           | i    | [fzf-lua]   |
| `<C-d>/<C-u>`    | Half page down/up               | i    | [fzf-lua]   |
| `<C-f>/<C-b>`    | Scroll the preview down/up      | i    | [fzf-lua]   |
| `<A-i>`          | Toggle ignored files            | i    | [fzf-lua]   |
| `<A-h>`          | Toggle hidden files             | i    | [fzf-lua]   |
| **Completion**   | Keymaps inside `blink.cmp` menu |      | blink.cmp   |
| `<CR>`           | Accept                          | i    | [blink.cmp] |
| `<C-n>/<C-p>`    | Next/previous item              | i    | [blink.cmp] |
| `<A-.>`          | Show menu / toggle docs         | i    | [blink.cmp] |
| `<A-,>`          | Hide menu                       | i    | [blink.cmp] |
| `<C-f>/<C-b>`    | Scroll docs down/up             | i    | [blink.cmp] |

[which-key.nvim]: https://github.com/folke/which-key.nvim
[lualine.nvim]: https://github.com/nvim-lualine/lualine.nvim
[snacks.nvim]: https://github.com/folke/snacks.nvim
[fzf-lua]: https://github.com/ibhagwan/fzf-lua
[quicker.nvim]: https://github.com/stevearc/quicker.nvim
[codediff.nvim]: https://github.com/esmuellert/codediff.nvim
[grug-far.nvim]: https://github.com/MagicDuck/grug-far.nvim
[blink.cmp]: https://github.com/saghen/blink.cmp
[flash.nvim]: https://github.com/folke/flash.nvim
[kulala.nvim]: https://github.com/dont-be-evil-company/kulala.nvim
[lazygit]: https://github.com/jesseduffield/lazygit
[tig]: https://github.com/jonas/tig
[neo-tree.nvim]: https://github.com/nvim-neo-tree/neo-tree.nvim
[aerial.nvim]: https://github.com/stevearc/aerial.nvim
[render-markdown.nvim]: https://github.com/MeanderingProgrammer/render-markdown.nvim
[lazy.nvim]: https://github.com/folke/lazy.nvim
[mason.nvim]: https://github.com/mason-org/mason.nvim
[nvim-lspconfig]: https://github.com/neovim/nvim-lspconfig
[nvim-treesitter]: https://github.com/nvim-treesitter/nvim-treesitter
[conform.nvim]: https://github.com/stevearc/conform.nvim
[util.ui]: ../lua/util/ui.lua
[which-key]: https://github.com/ueaner/nvimrc/assets/318253/ae311950-0104-4d72-a368-a1234b5ba6ab "which key"
