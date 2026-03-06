-- Set leader key to space (must be before any mappings that use <leader>)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- Better window navigation (Ctrl + hjkl to move between splits)
map("n", "<C-h>", "<C-w>h", { desc = "Move to left split" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to split below" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to split above" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right split" })

-- Stay in indent mode (keep selection after indenting)
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

-- Move lines up/down in visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Don't overwrite clipboard when pasting over selection
map("v", "p", '"_dP', { desc = "Paste without yanking" })

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Save and quit shortcuts
map("n", "<leader>w", "<cmd>w<CR>",  { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<CR>",  { desc = "Quit" })

-- Build
map("n", "<leader>b", "<cmd>make<CR><cmd>copen<CR>", { desc = "Build" })

-- Terminal
map("n", "<leader>vt", "<cmd>vsplit | terminal<CR>", { desc = "Terminal vertical split" })
map("n", "<leader>ht", "<cmd>split | terminal<CR>",  { desc = "Terminal horizontal split" })
