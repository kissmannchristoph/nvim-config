# Introduction

This repo hosts my Nvim configuration for Linux and macOS
`init.lua` is the config entry point for terminal Nvim.

It is based on [jdhao](https://github.com/jdhao)'s configuration but adjusted to fit
my own needs.

# Install and setup

## Required

### All
- nodejs
- npm
- rust
- prettier

You should always install `rust` using `rustup`

### macOS
- Xcode (at least the commend line tools)
- homebrew

# Install required binaries

- install `dcm` => https://dcm.dev/docs/quick-start/

```bash
brew install neovim
brew install pyright
brew install rust-analyzer
brew install stylua
brew install black
brew install isort
brew install node
brew install prettierd
brew install fzf
npm install -g vls
npm install -g biomejs/biome
npm install -g vim-language-server
```

# Debian binaries

```
# 1. Systempakete aktualisieren und Basics installieren
sudo apt update
sudo apt install -y curl git fzf python3-pip python3-venv

# 2. Node.js installieren (via NodeSource, da Debian Repo oft zu alt ist)
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt install -y nodejs

# 3. Neovim installieren
# WARNUNG: 'sudo apt install neovim' installiert oft eine sehr alte Version (< 0.9).
# Für moderne Configs (LazyVim etc.) wird die neuste Version benötigt:
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux64.tar.gz
sudo rm -rf /opt/nvim
sudo tar -C /opt -xzf nvim-linux64.tar.gz
# Zum Pfad hinzufügen (in .bashrc oder .zshrc):
# export PATH="$PATH:/opt/nvim-linux64/bin"

# 4. Python Tools (black, isort)
# Auf modernen Debian/Ubuntu Systemen sollte man 'pipx' nutzen statt pip global
sudo apt install -y pipx
pipx ensurepath
pipx install black
pipx install isort

# 5. Node.js Tools (LSPs, Formatter & Pyright)
sudo npm install -g pyright
sudo npm install -g prettierd
sudo npm install -g vls
sudo npm install -g @biomejs/biome
sudo npm install -g vim-language-server

# 6. Rust Analyzer & Stylua
# Diese sind nicht standardmäßig in apt. Am besten via Cargo (Rust) installieren.
# Falls Rust noch nicht installiert ist: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
cargo install rust-analyzer
cargo install stylua
```

# Windows binaries (scoop required)

- install `scoop` => https://scoop.sh/

```
# 1. Bucket für zusätzliche Tools hinzufügen (für neovim, fzf etc.)
scoop bucket add extras
scoop bucket add versions

# 2. Haupt-Tools installieren
scoop install neovim nodejs fzf stylua rust-analyzer

# 3. Python installieren (falls noch nicht vorhanden, für black/isort)
scoop install python

# 4. Python-Tools (Formatter & Linter) via pip
pip install black isort

# 5. Node.js Tools (LSPs & Formatter) via npm
# Hinweis: pyright ist eigentlich ein npm paket, brew versteckt das nur
npm install -g pyright
npm install -g prettierd
npm install -g vls
npm install -g @biomejs/biome
npm install -g vim-language-server
```

Then copy this folder as `~/.config/nvim` and start neovim. That's all

# Features #

+ Animated GUI style notification via [nvim-notify](https://github.com/rcarriga/nvim-notify).
+ Asynchronous code execution via [asyncrun.vim](https://github.com/skywind3000/asyncrun.vim).
+ Autoformatting/Prety via [conform](https://github.com/stevearc/conform.nvim)
+ Beautiful statusline via [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim).
+ Better quickfix list with [nvim-bqf](https://github.com/kevinhwang91/nvim-bqf).
+ Code editing using true nvim inside browser via [firenvim](https://github.com/glacambre/firenvim).
+ Code folding with [nvim-ufo](https://github.com/kevinhwang91/nvim-ufo) and [statuscol.nvim](https://github.com/luukvbaal/statuscol.nvim)
+ Code highlighting via [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter).
+ Code, snippet, word auto-completion via [nvim-cmp](https://github.com/hrsh7th/nvim-cmp).
+ Command line auto-completion via [wilder.nvim](https://github.com/gelguy/wilder.nvim).
+ Faster code commenting via [vim-commentary](https://github.com/tpope/vim-commentary).
+ Faster matching pair insertion and jump via [nvim-autopairs](https://github.com/windwp/nvim-autopairs).
+ File tree explorer via [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua).
+ Flutter-Support with [flutter-tools](https://github.com/nvim-flutter/flutter-tools.nvim)
+ Git integration via [vim-fugitive](https://github.com/tpope/vim-fugitive).
+ GitGutter vwith [vim-gitgutter](https://github.com/airblade/vim-gitgutter)
+ Language server protocol (LSP) support via [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig).
+ Plugin management via [Lazy.nvim](https://github.com/folke/lazy.nvim).
+ Powerful snippet insertion via [Ultisnips](https://github.com/SirVer/ultisnips).
+ Show search index and count with [nvim-hlslens](https://github.com/kevinhwang91/nvim-hlslens).
+ Smarter and faster matching pair management (add, replace or delete) via [vim-sandwich](https://github.com/machakann/vim-sandwich).
+ Sonokai Colorscheme
+ Tags navigation via [vista](https://github.com/liuchengxu/vista.vim).
+ Transparent background with [transpert](https://github.com/tribela/vim-transparent/)
+ Ultra-fast project-wide fuzzy searching via [fzf-lua](https://github.com/ibhagwan/fzf-lua).
+ Undo management via [vim-mundo](https://github.com/simnalamburt/vim-mundo)
+ User-defined mapping hint via [which-key.nvim](https://github.com/folke/which-key.nvim).
+ Yankring [yanky.nvim](https://github.com/gbprod/yanky.nvim)

# Shortcuts

Some of the shortcuts I use frequently are listed here. In the following shortcuts, `<leader>` represents ASCII character `,`.

| Shortcut          | Mode          | platform        | Description                                                              |
|-------------------|---------------|-----------------|--------------------------------------------------------------------------|
| `<leader>ff`      | Normal        | Linux/macOS     | Fuzzy file searching in a floating window                                |
| `<leader>fh`      | Normal        | Linux/macOS     | Fuzzy help file grepping in a floating window                            |
| `<leader>fg`      | Normal        | Linux/macOS     | Fuzzy project-wide grepping in a floating window                         |
| `<leader>ft`      | Normal        | Linux/macOS     | Fuzzy buffer tag searching in a floating window                          |
| `<leader>fb`      | Normal        | Linux/macOS     | Fuzzy buffer switching in a floating window                              |
| `<leader><Tab>`   | Normal        | Linux/macOS     | Remove trailing white spaces                                             |
| `<leader>v`       | Normal        | Linux/macOS     | Reselect last pasted text                                                |
| `<leader>ev`      | Normal        | Linux/macOS     | Edit Nvim config in a new tabpage                                        |
| `<leader>sv`      | Normal        | Linux/macOS     | Reload Nvim config                                                       |
| `<leader>st`      | Normal        | Linux/macOS     | Show highlight group for cursor text                                     |
| `<leader>q`       | Normal        | Linux/macOS     | Quit current window                                                      |
| `<leader>Q`       | Normal        | Linux/macOS     | Quit all window and close Nvim                                           |
| `<leader>w`       | Normal        | Linux/macOS     | Save current buffer content                                              |
| `<leader>y`       | Normal        | Linux/macOS     | Copy the content of entire buffer to default register                    |
| `<leader>cl`      | Normal        | Linux/macOS     | Toggle cursor column                                                     |
| `<leader>cd`      | Normal        | Linux/macOS     | Change current working directory to to the dir of current buffer         |
| `<Tab>t`          | Normal        | Linux/macOS     | Toggle tag window (show project tags in the right window)                |
| `<leader>gs`      | Normal        | Linux/macOS     | Show Git status result                                                   |
| `<leader>gw`      | Normal        | Linux/macOS     | Run Git add for current file                                             |
| `<leader>gc`      | Normal        | Linux/macOS     | Run git commit                                                           |
| `<leader>gpl`     | Normal        | Linux/macOS     | Run git pull                                                             |
| `<leader>gpu`     | Normal        | Linux/macOS     | Run git push                                                             |
| `<leader>gbd`     | Normal        | Linux/macOS     | Delete a branch                                                          |
| `<leader>gbn`     | Normal        | Linux/macOS     | Create a new branch                                                      |
| `<leader>gl`      | Normal/Visual | Linux/macOS     | Get perm link for current/visually-select lines                          |
| `<leader>gbr`     | Normal        | macOS           | Browse current git repo in browser                                       |
| `<leader>gb`      | Visual        | macOS           | Blame current line                                                       |
| `<F9>`            | Normal        | Linux/macOS     | Compile&run current source file (for C++, LaTeX, Lua, Python)            |
| `<F11>`           | Normal        | Linux/macOS     | Toggle spell checking                                                    |
| `<F12>`           | Normal        | Linux/macOS     | Toggle paste mode                                                        |
| `\x`              | Normal        | Linux/macOS     | Close location or quickfix window                                        |
| `\d`              | Normal        | Linux/macOS     | Close current buffer and go to previous buffer                           |
| `{count}gb`       | Normal        | Linux/macOS     | Go to buffer `{count}` or next buffer in the buffer list.                |
| `{operator}iB`    | Normal        | Linux/macOS     | Operate in the whole buffer, `{operator}` can be `v`, `y`, `c`, `d` etc. |
| `Alt-k`           | Normal        | Linux/macOS     | Move current line or selected lines up                                   |
| `Alt-j`           | Normal        | Linux/macOS     | Move current line or selected lines down                                 |
| `Alt-m`           | Normal        | macOS           | Markdown previewing in system browser                                    |
| `Alt-Shift-m`     | Normal        | macOS           | Stopping Markdown previewing in system browser                           |
| `ctrl-u`          | Insert        | Linux/macOS     | Turn word under cursor to upper case                                     |
| `ctrl-t`          | Insert        | Linux/macOS     | Turn word under cursor to title case                                     |
| `jk`              | Insert        | Linux/macOS     | Return to Normal mode without lagging                                    |

# Custom commands

In addition to commands provided by various plugins, I have also created some custom commands for personal use.

| command      | description                                                             | example                        |
|--------------|-------------------------------------------------------------------------|--------------------------------|
| `Redir`      | capture command output to a tabpage for easier inspection.              | `Redir hi`                     |
| `Edit`       | edit multiple files at the same time, supports globing                  | `Edit *.vim`                   |
| `Datetime`   | print current date and time or convert Unix time stamp to date and time | `Datetime 12345` or `Datetime` |
| `JSONFormat` | format a JSON file                                                      | `JSONFormat`                   |
| `CopyPath`   | copy current file path to clipboard                                     | `CopyPath relative`            |
