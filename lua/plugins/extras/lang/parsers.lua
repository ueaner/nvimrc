-- pnpm rc uses the same ini format as .npmrc (built-in: .npmrc -> dosini)
vim.filetype.add({ pattern = { ["${XDG_CONFIG_HOME}/pnpm/rc"] = "dosini" } })

return {
  {
    "nvim-treesitter/nvim-treesitter",
    -- Use a function to append: a plain table would replace the whole list during opts merge.
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "java",
        "groovy",
        "kotlin",
        "xml",
        "swift",
        "nginx",
      })
    end,
  },
}
