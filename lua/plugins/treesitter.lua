return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master", -- stable branch with configs API
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        -- Add languages you use here
        ensure_installed = {
          "lua", "vim", "vimdoc",
          "json", "yaml", "toml", "markdown",
        },
highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  },
}
