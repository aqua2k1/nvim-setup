# nvim-setup

Minimal Neovim configuration focused on fast, distraction-free text and Markdown editing.

## Prerequisites

- **Neovim >= 0.13** (uses native `autocomplete`, `winborder`)
- **git** — plugin management (`lazy.nvim`)
- **ripgrep** (`rg`) & **fzf** — file/content search (`fzf-lua`)
- `win32yank.exe` or `xclip` (WSL only) — clipboard sync

## Structure

```
~/.config/nvim/
├── init.lua                # Entry point
├── lazy-lock.json          # Plugin version lock
├── colors/gruvbox.lua      # Colorscheme
└── lua/
    ├── option.lua          # Editor options
    ├── clipboard.lua       # Clipboard sync (local / SSH OSC 52 / WSL)
    ├── keymap.lua          # Global keymaps
    ├── complete.lua        # Native 0.13 auto-completion (buffer + path)
    ├── plugin.lua          # lazy.nvim bootstrap
    ├── statusline.lua      # Emacs-style statusline
    ├── tabline.lua         # Tabline
    ├── utils/colors.lua    # Shared color palette
    └── plugins/
        ├── file.lua        # oil.nvim
        ├── mini.lua        # mini.surround / mini.pairs / mini.align / mini.icons
        ├── pick.lua        # fzf-lua
        └── which_key.lua   # which-key.nvim
```

## Keymaps

Leader key: `<Space>`

### Editing & Motion

| Key | Description |
|-----|-------------|
| `j` / `k` | Visual line down / up (`gj` / `gk`) |
| `gh` / `gl` / `gm` | Line head / tail / matching bracket |
| `<C-s>` | Save file |
| `<C-c>` (Normal) | Quit all |
| `sa` / `sd` / `sr` | Add / delete / replace surrounding (`mini.surround`) |
| `ga` / `gA` | Align / align with preview (`mini.align`) |
| `gco` / `gcO` | Add comment below / above |

### File & Search

| Key | Description |
|-----|-------------|
| `<leader>e` | Oil file explorer |
| `<leader>ff` / `<leader>fF` | Find files (root / custom dir) |
| `<leader>fg` / `<leader>fo` | Git files / recent files |
| `<leader>fw` / `<leader>fW` | Live grep (root / custom dir) |
| `<leader>fh` / `<leader>fk` / `<leader>fc` | Help / keymaps / commands |

### Buffers, Windows & Quickfix

| Key | Description |
|-----|-------------|
| `<leader>,` / `<leader>bb` | Switch buffer (`fzf-lua`) |
| `[b` / `]b` | Prev / next buffer |
| `<leader>bv` / `<leader>bs` / `<leader>bc` / `<leader>bd` | Split / new / delete buffer |
| `<C-w>t` | Open current buffer in new tab |
| `<leader>w` | Window commands (`<C-w>` proxy) |
| `<leader>q` / `[q` / `]q` | Toggle / prev / next quickfix |
| `<leader>?` | Buffer-local keymaps (`which-key`) |
| `<F10>` | Lazy dashboard |

## Platform Notes

- **SSH**: Copies to the local OS clipboard via OSC 52; pasting reads Neovim's internal unnamed register to avoid terminal OSC 52 read hangs (use terminal `Cmd+V` / `Ctrl+Shift+V` to paste from local OS). In remote `tmux`, enable `set -s set-clipboard on`.
- **WSL**: Uses `win32yank.exe` when available, falling back to `xclip`.
