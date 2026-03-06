-- Neovim 0.11+ has built-in LSP config — no plugin needed for sourcekit-lsp
-- Keymaps applied when any LSP attaches to a buffer
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
    local map = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = event.buf, desc = desc })
    end

    map("gd", vim.lsp.buf.definition,           "Go to definition")
    map("gD", vim.lsp.buf.declaration,          "Go to declaration")
    map("gr", vim.lsp.buf.references,           "Find references")
    map("gi", vim.lsp.buf.implementation,       "Go to implementation")
    map("K",  vim.lsp.buf.hover,                "Hover documentation")
    map("<leader>rn", vim.lsp.buf.rename,       "Rename symbol")
    map("<leader>ca", vim.lsp.buf.code_action,  "Code action")
    map("<leader>d",  vim.diagnostic.open_float, "Show diagnostics")
    map("[d", vim.diagnostic.goto_prev,         "Previous diagnostic")
    map("]d", vim.diagnostic.goto_next,         "Next diagnostic")
  end,
})

-- Diagnostic display
vim.diagnostic.config({
  underline = true,          -- underline the problematic code
  virtual_text = true,       -- show error message at end of line
  signs = true,              -- show icons in the sign column
  update_in_insert = false,  -- don't update diagnostics while typing
})

-- sourcekit-lsp ships with Xcode
vim.lsp.config("sourcekit", {
  cmd = { "sourcekit-lsp" },
  filetypes = { "swift", "objective-c", "objective-cpp" },
  root_markers = { "Package.swift", "*.xcodeproj", "*.xcworkspace", ".git" },
})
vim.lsp.enable("sourcekit")

return {}
