return {
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-neotest/nvim-nio",
      "nvim-treesitter/nvim-treesitter",
      "mmllr/neotest-swift-testing",
    },
    config = function()
      require("neotest").setup({
        adapters = {
          require("neotest-swift-testing"),
        },
      })

      local map = vim.keymap.set
      map("n", "<leader>tt", "<cmd>lua require('neotest').run.run()<CR>",              { desc = "Run nearest test" })
      map("n", "<leader>tf", "<cmd>lua require('neotest').run.run(vim.fn.expand('%'))<CR>", { desc = "Run all tests in file" })
      map("n", "<leader>ts", "<cmd>lua require('neotest').summary.toggle()<CR>",       { desc = "Toggle test summary" })
      map("n", "<leader>to", "<cmd>lua require('neotest').output.open()<CR>",          { desc = "Show test output" })
    end,
  },
}
