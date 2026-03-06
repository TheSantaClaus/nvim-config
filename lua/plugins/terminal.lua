return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        open_mapping = [[<C-\>]], -- Ctrl+\ to toggle
        direction = "float",
        float_opts = {
          border = "curved",
        },
      })
    end,
  },
}
