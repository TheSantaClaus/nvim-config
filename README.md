# Neovim IDE Configuration

Personal Neovim setup optimized for Swift development on macOS.

## Structure

```
~/.config/nvim/
├── init.lua                  # Entry point
├── lua/
│   ├── config/
│   │   ├── lazy.lua          # Plugin manager bootstrap
│   │   ├── options.lua       # Vim options
│   │   └── keymaps.lua       # Key mappings
│   └── plugins/
│       ├── autopairs.lua     # Auto bracket closing
│       ├── completion.lua    # Autocompletion
│       ├── indent.lua        # Indent guides
│       ├── lsp.lua           # LSP + diagnostics
│       ├── neo-tree.lua      # File explorer
│       ├── telescope.lua     # Fuzzy finder
│       ├── terminal.lua      # Floating terminal
│       ├── testing.lua       # Test runner
│       ├── treesitter.lua    # Syntax highlighting
│       └── ui.lua            # Colorscheme + statusline
```

---

## Plugins

### Plugin Manager
**[lazy.nvim](https://github.com/folke/lazy.nvim)**
Manages installation and loading of all plugins. Auto-installs on first launch.
- Open UI: `:Lazy`
- Install/update: `:Lazy sync`

---

### Syntax Highlighting
**[nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)**
Provides accurate syntax highlighting and code structure understanding using tree-sitter parsers.
- Installed parsers: `lua`, `vim`, `vimdoc`, `json`, `yaml`, `toml`, `markdown`
- Note: Swift parser requires `tree-sitter` CLI v0.25 or earlier due to a compatibility issue with v0.26+

---

### Fuzzy Finder
**[telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)**
Modal fuzzy finder for files, text search, buffers, and more.

| Key | Action |
|-----|--------|
| `<Space>ff` | Find files |
| `<Space>fg` | Live grep (search text in project) |
| `<Space>fb` | Find open buffers |
| `<Space>fh` | Search help tags |
| `<Space>fr` | Recent files |

---

### File Explorer
**[neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)**
Sidebar file explorer with icons. Shows hidden files and auto-reveals the current file.

| Key | Action |
|-----|--------|
| `<Space>e` | Toggle file explorer |

---

### LSP (Language Server Protocol)
Configured using Neovim 0.11's built-in `vim.lsp.config` API — no lspconfig plugin needed.

**sourcekit-lsp** — ships with Xcode, handles Swift, Objective-C, and Objective-C++.
- Requires a Swift package (`Package.swift`) or Xcode project for full functionality
- Run `swift build` on first use to index the project (cross-file navigation takes a moment)

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gi` | Go to implementation |
| `gr` | Find references |
| `K` | Hover documentation |
| `Ctrl+o` | Jump back |
| `Ctrl+i` | Jump forward |
| `<Space>rn` | Rename symbol |
| `<Space>ca` | Code action |
| `<Space>d` | Show diagnostics popup |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |

---

### Autocompletion
**[blink.cmp](https://github.com/saghen/blink.cmp)**
Fast completion engine with LSP, path, and buffer sources. Shows documentation automatically.

| Key | Action |
|-----|--------|
| `Tab` | Next suggestion |
| `Shift+Tab` | Previous suggestion |
| `Enter` | Accept suggestion |
| `Ctrl+d` | Scroll docs down |
| `Ctrl+u` | Scroll docs up |

---

### Auto Pairs
**[nvim-autopairs](https://github.com/windwp/nvim-autopairs)**
Automatically closes brackets, parentheses, and quotes. Works for `{}`, `()`, `[]`, `""`, `''`.

---

### Test Runner
**[neotest](https://github.com/nvim-neotest/neotest)** + **[neotest-swift-testing](https://github.com/mmllr/neotest-swift-testing)**
Runs Swift Testing framework tests with inline pass/fail indicators.
- Note: requires the Swift treesitter parser which currently has a compatibility issue (see above)

| Key | Action |
|-----|--------|
| `<Space>tt` | Run nearest test |
| `<Space>tf` | Run all tests in file |
| `<Space>ts` | Toggle test summary panel |
| `<Space>to` | Show test output |

---

### Terminal
**[toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim)**
Floating terminal popup over the editor.

| Key | Action |
|-----|--------|
| `Ctrl+\` | Toggle floating terminal |
| `<Space>vt` | Open terminal in vertical split |
| `<Space>ht` | Open terminal in horizontal split |

Inside terminal: press `i` to type, `Ctrl+\ Ctrl+n` to return to normal mode.

---

### Indent Guides
**[indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)**
Vertical lines showing indentation levels with current scope highlighting.

---

### Markdown Renderer
**[render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)**
Renders markdown files beautifully inside Neovim — formatted headers, tables, code blocks, and icons. Activates automatically when opening a `.md` file.

---

### UI
**[nightfox.nvim](https://github.com/EdenEast/nightfox.nvim)** — Colorscheme (`carbonfox` variant).
Other available variants in the same plugin: `nightfox`, `duskfox`, `nordfox`, `terafox`.

**[lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)** — Statusline showing mode, git branch, diagnostics, filename, filetype, and cursor position.

---

## General Keymaps

| Key | Action |
|-----|--------|
| `<Space>` | Leader key |
| `<Space>w` | Save file |
| `<Space>q` | Quit |
| `<Space>b` | Build (`swift build`) |
| `Ctrl+h/j/k/l` | Navigate between splits |
| `Esc` | Clear search highlight |
| `>` / `<` (visual) | Indent / unindent selection |
| `J` / `K` (visual) | Move selection down / up |

---

## TODO

### AI Code Completion
- [ ] **avante.nvim** — Claude/ChatGPT-style AI assistant inside Neovim (requires Anthropic API key)
- [ ] **GitHub Copilot** (`copilot.lua`) — inline AI code suggestions (requires Copilot subscription)
- [ ] **Supermaven** — fast AI completion with a free tier

### Debugging
- [ ] **nvim-dap** — Debug Adapter Protocol client
- [ ] **nvim-dap-ui** — Visual debugger UI (variables, call stack, breakpoints)
- [ ] **codelldb** — LLDB-based debug adapter for Swift

### Git Integration
- [ ] **gitsigns.nvim** — inline git blame, changed line indicators in the gutter
- [ ] **lazygit** integration — full git UI inside Neovim

### Swift Treesitter
- [ ] Re-enable Swift treesitter parser once nvim-treesitter fixes compatibility with tree-sitter CLI v0.26+
- [ ] This will also unblock full neotest-swift-testing functionality (individual test detection)
