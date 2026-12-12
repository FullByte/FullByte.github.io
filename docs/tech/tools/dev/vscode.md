---
date: 2023-12-22
modified: 2023-12-22
description: Useful VS Code shortcuts, diagram extensions, and Settings Sync limitations.
tags:
- Tech
- Tools
---

# VS Code {#vscode}

| What          | Where                                  |
|---------------|----------------------------------------|
| Official Page | <https://code.visualstudio.com/>       |
| Source        | <https://github.com/Microsoft/vscode>  |
| Download      | <https://aka.ms/win32-x64-user-stable> |
| Install       | `choco install vscode`                   |

## Shortcuts

These are default **Windows** bindings; Linux, macOS, and custom keymaps differ. Check the command's binding in Keyboard Shortcuts (`ctrl+k`, then `ctrl+s`) if the OS or another application intercepts it.

- Command Palette: `F1` or `ctrl+shift+p`
- Insert cursor to select vertically (multi-cursor): `ctrl+alt+up/down`
- Move selection a line up/down: `alt+arrow`
- Duplicate a line or block of text above or below: `alt+shift+arrow`
- Select next instance of a word: `ctrl+d`
- Hide/show the entire Panel (Terminal, Problems, Output, etc.): `ctrl+j`
- Toggle the integrated terminal: ``ctrl+` `` (Ctrl + backtick)
- Find files: `ctrl+p`

## Extensions

Diagram/drawing editors (install only extensions you trust):

- [tldraw](https://marketplace.visualstudio.com/items?itemName=tldraw-org.tldraw-vscode)
- [drawio](https://marketplace.visualstudio.com/items?itemName=hediet.vscode-drawio)

## Use a GitHub or Microsoft account to sync settings {#user-github-or-microsoft-account-to-sync-settings}

Use **Backup and Sync Settings...** in the Accounts/Manage menu and sign in with a GitHub or Microsoft account. Select the categories you want to sync, such as user settings, extensions, snippets, keyboard shortcuts, and UI state. Review merge conflicts before replacing local or cloud data.

[Settings Sync](https://code.visualstudio.com/docs/configure/settings-sync) is not a backup of project files or every machine setting. Machine-specific settings are excluded by default, keyboard shortcuts sync separately by OS, and extensions are not synced to/from remote SSH, container, or WSL windows. Keep repository/workspace settings under appropriate version control and avoid putting secrets in synced settings.

See the [Windows shortcut reference](https://code.visualstudio.com/shortcuts/keyboard-shortcuts-windows.pdf). Extensions and user keybindings can change the defaults.
