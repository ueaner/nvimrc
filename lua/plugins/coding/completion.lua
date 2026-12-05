return {
  -- auto completion
  {
    "saghen/blink.cmp",
    version = "1.*", -- use release tags to download the prebuilt fuzzy matcher binary
    event = "InsertEnter",
    dependencies = { "rafamadriz/friendly-snippets" },
    opts_extend = { "sources.default" },
    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      keymap = {
        preset = "enter",
        ["<A-.>"] = { "show", "show_documentation", "hide_documentation" },
        ["<A-,>"] = { "hide", "fallback" },
        ["<C-f>"] = { "scroll_documentation_down", "fallback" },
        ["<C-b>"] = { "scroll_documentation_up", "fallback" },
        ["<C-d>"] = { "scroll_documentation_down", "fallback" },
        ["<C-u>"] = { "scroll_documentation_up", "fallback" },
      },
      appearance = {
        nerd_font_variant = "mono",
      },
      completion = {
        list = { selection = { preselect = true, auto_insert = true } },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 200,
          window = { border = "rounded" },
        },
        ghost_text = { enabled = true },
        menu = {
          draw = { treesitter = { "lsp" } },
        },
      },
      -- signature help is provided by `gK` / `<C-k>` (vim.lsp.buf.signature_help)
      signature = { enabled = false },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      -- keep the native command-line completion
      cmdline = { enabled = false },
      fuzzy = { implementation = "prefer_rust_with_warning" },
    },
    config = function(_, opts)
      -- Reuse the shared LSP kind icons (strip the trailing padding space)
      local kind_icons = {}
      for kind, icon in pairs(U.config.icons.kinds) do
        kind_icons[kind] = vim.trim(icon)
      end
      opts.appearance = vim.tbl_deep_extend("force", opts.appearance or {}, { kind_icons = kind_icons })
      require("blink.cmp").setup(opts)
    end,
  },
}
