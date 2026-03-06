local opt = vim.opt

-- Line numbers
opt.number = true         -- show line numbers
--opt.relativenumber = true -- relative numbers (easier to jump with 5j, 10k, etc.)

-- Indentation
opt.tabstop = 2           -- 1 tab = 2 spaces
opt.shiftwidth = 2        -- indent size
opt.expandtab = true      -- use spaces instead of tabs
opt.smartindent = true    -- auto indent on new line

-- Appearance
opt.termguicolors = true  -- 24-bit color support
opt.signcolumn = "yes"    -- always show sign column (prevents layout shift)
opt.cursorline = true     -- highlight current line
opt.scrolloff = 8         -- keep 8 lines above/below cursor when scrolling
opt.wrap = false          -- don't wrap long lines

-- Search
opt.ignorecase = true     -- case-insensitive search
opt.smartcase = true      -- ...unless you type uppercase
opt.hlsearch = false      -- don't highlight all matches after search

-- Splits
opt.splitright = true     -- vertical split opens to the right
opt.splitbelow = true     -- horizontal split opens below

-- Misc
opt.clipboard = "unnamedplus" -- use system clipboard
opt.swapfile = false          -- no swap files
opt.undofile = true           -- persistent undo history

-- Build
opt.makeprg = "swift build 2>&1"
