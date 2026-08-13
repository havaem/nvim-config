# Havaem's Neovim Template

**A modern, fast, and feature-rich Neovim configuration powered by [AstroNvim](https://astronvim.com/) v6+**

---

## 🚀 Features

- **AstroNvim v6+**: Modular, extensible, and up-to-date Neovim framework.
- **Pre-configured LSP**: Out-of-the-box support for Lua, TypeScript, TailwindCSS, HTML, CSS, Markdown, JSON, Oxlint, Biome, and ESLint.
- **AI Integration**: GitHub Copilot plus OpenCode keymaps/workflows inside Neovim.
- **Completion**: Blink.cmp with LSP, path, snippet, and buffer sources.
- **Enhanced Editing**: Multi-cursor, mini.surround, flash.nvim, comment-box, code movement, undotree, and more.
- **UI Improvements**: Catppuccin theme, statusline, winbar, minimap, colorful window separators, and diagnostic enhancements.
- **Git Integration**: LazyGit, git blame, and diffview.
- **Snippets**: Rich VSCode-style snippets for JavaScript, TypeScript, CSS, and Tailwind.
- **Session Management**: Auto-restore directory sessions.
- **Modern JS/TS Tooling**: Conditional `none-ls` setup for Oxlint, Dprint, Biome, and Prettier.
- **LeetCode**: Integrated `leetcode.nvim` for solving problems directly in Neovim.
- **Terminal Integration**: ToggleTerm and VSCode-like terminal navigation.
- **Custom Logging**: `super_log` keymaps for quickly logging variables across languages.
- **Performance Tweaks**: Large file optimizations and disabled unused plugins.

---

## 🛠️ Installation

**Backup your current Neovim config:**

```sh
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

**Clone this repository:**

```sh
git clone https://github.com/havaem/nvim-config ~/.config/nvim
# or with SSH
git clone git@github.com:havaem/nvim-config.git ~/.config/nvim
```

**Start Neovim:**

```sh
nvim
```

---

## 🗝️ Keymaps

| Keymap              | Description                          | Mode            |
| ------------------- | ------------------------------------ | --------------- |
| `<Leader>r`         | Reload AstroCore                     | Normal          |
| `<C-s>`             | Save file                            | Insert          |
| `<C-t>`             | Jump back (previous position)        | Normal/Insert   |
| `<A-1>`...`<A-9>`   | Switch to buffer 1-9                 | Normal          |
| `<A-0>`             | Switch to last buffer                | Normal          |
| `<F2>`              | Rename variable (LSP)                | Normal          |
| `<Leader>k`         | Show LSP hover information           | Normal          |
| `<Tab>`             | Indent current line                  | Normal          |
| `<S-Tab>`           | Un-indent current line               | Normal          |
| `<S-j>`             | Move 10 lines down                   | Normal          |
| `<S-k>`             | Move 10 lines up                     | Normal          |
| `<C-b>`             | Move to beginning of line            | Insert          |
| `<C-e>`             | Move to end of line                  | Insert          |
| `<C-h/j/k/l>`       | Move left/down/up/right              | Insert          |
| `<C-a>`             | Select all text                      | Normal          |
| `s`                 | Flash jump                           | Normal/Visual   |
| `S`                 | Flash treesitter                     | Normal/Visual   |
| `<Leader>s`         | mini.surround menu                   | Normal          |
| `<Leader>lg`        | Open LazyGit                         | Normal          |
| `<Leader>O`         | OpenCode menu                        | Normal/Visual   |
| `<C-A-l>`           | Log variable under cursor            | Normal/Visual   |
| `<Leader>,l`        | Log variable under cursor            | Normal/Visual   |
| `<Leader>,L`        | Log variable with type               | Normal/Visual   |
| `<C-A-o>`           | Organize imports (TS/JS)             | Normal/Visual   |
| `<A-q>`             | Escape terminal mode                 | Terminal        |
| `<F8>`              | Open another terminal                | Normal/Terminal |
| `p` (visual)        | Paste without yanking selection      | Visual          |
| `d`, `x`, `c`       | Delete/change without yanking        | Normal/Visual   |
| ...                 | More in [AstroNvim docs][astro-maps] |

---

## 📦 Plugins & Customizations

- **LSP & Completion**: AstroNvim, astrolsp, mason, none-ls, copilot, opencode.nvim, blink.cmp, luasnip, treesitter, tailwind-tools
- **UI**: catppuccin, heirline, nvim-highlight-colors, neominimap, colorful-winsep, snacks.nvim dashboard
- **Editing**: vim-move, undotree, vim-visual-multi, treesj, wildfire, bigfile, flash.nvim, mini.surround, comment-box
- **Git**: lazygit, git-blame, diffview
- **Terminal**: toggleterm-manager
- **Snippets**: VSCode-style snippets for JS, TS, CSS, Tailwind ([see snippets](lua/snippets/))
- **LeetCode**: leetcode.nvim
- **Custom Keymaps**: See [`lua/keymaps.lua`](lua/keymaps.lua)
- **Custom Logging**: See [`lua/custom/super_log.lua`](lua/custom/super_log.lua)
- **Session Management**: Auto-restore directory sessions

---

## 📝 Snippets

- **Languages**: JavaScript, TypeScript, CSS, TailwindCSS
- **Format**: VSCode-style, loaded via LuaSnip
- **Location**: [`lua/snippets/`](lua/snippets/)

---

## ⚙️ Configuration Structure

- `init.lua` – Entry point, bootstraps Lazy.nvim and loads config
- `lua/lazy_setup.lua` – AstroNvim and plugin setup
- `lua/community.lua` – AstroCommunity plugin imports
- `lua/plugins/` – Custom plugin specs and overrides
- `lua/keymaps.lua` – Custom keymaps
- `lua/utils.lua` – Utility functions
- `lua/snippets/` – User snippets (VSCode format)

---

## 📚 Resources

- [AstroNvim Documentation](https://docs.astronvim.com/)
- [AstroCommunity Plugins](https://github.com/AstroNvim/astrocommunity)
- [Catppuccin Theme](https://github.com/catppuccin/nvim)
- [LuaSnip Snippets](https://github.com/L3MON4D3/LuaSnip)

---

## 🧑‍💻 Contributing

Feel free to fork and submit PRs for improvements or new features!

---

[astro-maps]: https://docs.astronvim.com/mappings
