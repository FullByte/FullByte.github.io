---
date: 2023-12-22
modified: 2023-12-22
description: Vim editing basics, save and quit commands, search, undo, and browser integrations.
tags:
- Tech
- Tools
---

# VIM

| What          | Where                        |
|---------------|------------------------------|
| Official Page | <https://www.vim.org/>       |
| Source        | <https://github.com/vim/vim> |

Vim is a modal text editor: commands below assume **Normal mode**, reached with `Esc`. Use `vim filename.txt` to open a file and `vimtutor` for the interactive tutorial if your installation includes it. Current reference documentation is at <https://vimhelp.org/>; inside Vim, use `:help`.

## Basics

| Task | Keys or command |
|------|-----------------|
| Insert before/after the cursor | `i` / `a`, then `Esc` to stop inserting |
| Open a new line below | `o` |
| Move left/down/up/right | `h` / `j` / `k` / `l` (arrow keys also work) |
| Move by words | `w` / `b` |
| Start/end of line or file | `0` / `$`, `gg` / `G` |
| Delete/copy a line; paste after | `dd` / `yy`; `p` |
| Undo/redo | `u` / `Ctrl+r` |
| Search; next/previous match | `/text` then Enter; `n` / `N` |
| Save; quit; save and quit | `:w` / `:q` / `:wq`, then Enter |
| Replace throughout the file, confirming each match | `:%s/old/new/gc`, then Enter |

`:q` normally refuses to abandon a modified buffer. `:q!` quits without saving and **may discard unsaved changes**; `:qa` quits all windows, subject to unsaved-change checks. Search and substitution patterns are regular expressions, not necessarily literal text.

## Links

- [Vimium: Vim-style browser navigation, not a full Vim editor](https://github.com/philc/vimium)
- [Firenvim: Neovim in browser text fields; requires Neovim, not plain Vim](https://github.com/glacambre/firenvim)
- [VIM online editor](https://github.com/programmerhat/vim-online-editor)
