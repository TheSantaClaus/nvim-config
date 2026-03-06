return {
  {
    "saghen/blink.cmp",
    version = "*", -- use latest stable release
    opts = {
      keymap = {
        preset = "default",
        -- Accept completion
        ["<CR>"]  = { "accept", "fallback" },
        -- Navigate suggestions
        ["<Tab>"]   = { "select_next", "fallback" },
        ["<S-Tab>"] = { "select_prev", "fallback" },
        -- Scroll docs
        ["<C-d>"] = { "scroll_documentation_down", "fallback" },
        ["<C-u>"] = { "scroll_documentation_up", "fallback" },
      },
      completion = {
        documentation = {
          auto_show = true,        -- show docs automatically
          auto_show_delay_ms = 200,
        },
      },
      sources = {
        default = { "lsp", "path", "buffer" },
      },
    },
  },
}
