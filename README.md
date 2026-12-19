# Neovim Configuration

A minimal, modern, fully custom Neovim setup built from scratch using Lua. No preconfigured distributions, no Lazy.nvim — just native Neovim features, carefully selected plugins, and a modular configuration.

> Built for developers who want full control over their editor.

# Neovim Configuration

<p align="center">
  <img src="./screenshot.png" alt="Neovim Configuration Screenshot" width="100%">
</p>

A minimal, modern, fully custom Neovim setup built from scratch using Lua.

## ✨ Features

- **Native Plugin Management** — Uses Neovim's built-in `vim.pack`.
- **Modular Architecture** — Each plugin has its own Lua configuration file.
- **LSP Support** — Language Server Protocol powered by Mason and nvim-lspconfig.
- **Autocompletion** — Fast completion using blink.cmp.
- **Syntax Highlighting** — Treesitter with incremental selection and text objects.
- **Git Integration** — Git signs and convenient Git keybindings.
- **Modern UI** — Rounded borders, minimal interface, and polished notifications.
- **Fuzzy Finding** — Snacks-powered search and navigation.
- **Keybinding Discovery** — which-key for discovering available shortcuts.
- **Relative Line Numbers** — Efficient navigation and editing.

## 🛠️ Tech Stack

| Component | Plugin |
|---|---|
| Plugin Manager | `vim.pack` |
| Completion | `blink.cmp` |
| LSP | `nvim-lspconfig` |
| LSP Installer | `mason.nvim` |
| LSP Integration | `mason-lspconfig.nvim` |
| Syntax Highlighting | `nvim-treesitter` |
| Text Objects | `nvim-treesitter-textobjects` |
| Git Integration | `gitsigns.nvim` |
| UI & Utilities | `snacks.nvim` |
| Keybindings | `which-key.nvim` |

### Optional Plugins

- `friendly-snippets` — Code snippets.
- `conform.nvim` — Code formatting.
- `nvim-lint` — Linting.
- `nvim-web-devicons` — File icons.

## 📁 Structure

```text
~/.config/vim/
├── init.lua
└── lua/
    ├── config/
    │   ├── options.lua
    │   ├── keymaps.lua
    │   └── autocmds.lua
    │
    └── plugins/
        ├── init.lua
        ├── blink.lua
        ├── mason.lua
        ├── lsp.lua
        ├── treesitter.lua
        ├── snacks.lua
        ├── gitsigns.lua
        └── which-key.lua
```

Each plugin is independently configured and loaded through `plugins/init.lua`.

## ⌨️ Keybindings

The leader key is:

```lua
vim.g.mapleader = " "
```

Space is the leader key.

### General

| Shortcut | Action |
|---|---|
| `<Space>` | Leader key |
| `<Esc>` | Clear search highlights |
| `<C-s>` | Save file |
| `<leader>q` | Quit |
| `<leader>w` | Save |
| `j` / `k` | Move through wrapped lines |
| `<C-h>` | Move to left window |
| `<C-j>` | Move to bottom window |
| `<C-k>` | Move to top window |
| `<C-l>` | Move to right window |

*See `lua/config/keymaps.lua` for the actual configured mappings.*

## 🚀 Installation

### Requirements

- Neovim 0.12+
- Git
- A Nerd Font
- A C compiler (for native plugin dependencies)
- `curl` or `wget`

### Clone the configuration

```bash
git clone <YOUR_REPOSITORY_URL> ~/.config/vim
```

### Launch Neovim

```bash
NVIM_APPNAME=vim nvim
```

Plugins are managed using Neovim's native `vim.pack` functionality.

## 🧩 Language Support

The LSP setup uses Mason and nvim-lspconfig.

Current language server configuration includes:

- `vtsls` — JavaScript / TypeScript
- `lua_ls` — Lua
- Rust Analyzer — Rust

Additional servers can be configured as needed.

## 🎯 Philosophy

This configuration follows a few principles:

1. **No bloat** — Only install plugins that provide real value.
2. **Native first** — Prefer built-in Neovim functionality whenever possible.
3. **Modular** — Every component has a clear responsibility.
4. **Understand everything** — No black-box configurations or unnecessary abstractions.
5. **Performance** — Keep startup time and resource usage low.
6. **Control** — Every keybinding, plugin, and behavior is customizable.

## 📜 License

MIT License. Feel free to fork, modify, and use this configuration.

---

**Built with Lua. Powered by Neovim.**
