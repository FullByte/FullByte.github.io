---
date: 2025-06-02
modified: 2025-06-02
description: Some basics about tmux (terminal multiplexer), a command-line tool that lets you manage multiple terminal sessions from a single window.
tags:
- Tech
- Tools
---

# tmux

Some basics about tmux (terminal multiplexer), a command-line tool that lets you manage multiple terminal sessions from a single window.

See the [official project](https://github.com/tmux/tmux) and [manual](https://man.openbsd.org/tmux.1). Install through your Unix/macOS package manager; Windows users commonly run it inside WSL rather than as a native Windows console program.

You can...

- split your terminal into multiple panes (either horizontally or vertically).
- run multiple programs (like shells, editors, logs, etc.) side-by-side in the same terminal.
- detach from a tmux session (leave it running in the background), then reattach later—even after disconnecting from SSH.
- have multiple windows within a session, each with its own set of panes.

**Default Prefix Key:** `Ctrl+b`
(press this, then the next key)

The tables below assume default bindings. `:command` means press the prefix, then `:`, then type the command **without** the leading colon. Ordinary shell commands such as `tmux attach` do not use the prefix. Configuration can change all these bindings.

```sh
tmux source-file ~/.tmux.conf    # Reload config file
```

Separately, this terminates **all sessions on that server**, not just the current one:

``` sh
tmux kill-server                 # Kill every session on this tmux server
```

`kill-server`, `kill-session`, `kill-window` and `kill-pane` terminate associated work; detaching does not. Session persistence does not survive a reboot or termination of the tmux server.

| Command                     | Description             |
| --------------------------- | ----------------------- |
| `tmux`                      | Start new tmux session  |
| `tmux new -s name`          | Start session with name |
| `tmux ls`                   | List sessions           |
| `tmux attach -t name`       | Attach to session       |
| `tmux kill-session -t name` | Kill session            |
| `exit`                      | Close tmux pane         |

## Sessions

| Command                      | Description         |
| ---------------------------- | ------------------- |
| `:new -s name`               | Create new session  |
| `:rename-session -t old new` | Rename session      |
| `:kill-session -t name`      | Kill session        |
| `:switch -t name`            | Switch session      |
| `:detach` or `d`             | Detach from session |

## Windows

| Command    | Description           |
| ---------- | --------------------- |
| `c`        | Create new window     |
| `,`        | Rename window         |
| `w`        | List windows          |
| `&`        | Kill current window   |
| `p`        | Previous window       |
| `n`        | Next window           |
| `l`        | Last window           |
| `<number>` | Go to window <number> |

## Panes

| Command | Description         |
| ------- | ------------------- |
| `%`     | Split into side-by-side panes |
| `"`     | Split into stacked panes |
| `o`     | Go to next pane     |
| `;`     | Return to last active pane |
| `{`     | Swap with previous pane by index |
| `}`     | Swap with next pane by index |
| `x`     | Kill current pane   |
| `q`     | Show pane numbers   |
| `space` | Toggle pane layouts |
| `z`     | Zoom/unzoom pane    |

## Resizing Panes

| Command                                          | Description        |
| ------------------------------------------------ | ------------------ |
| `Ctrl+b` then `:`                                | Enter command mode |
| `resize-pane -L`                                 | Resize left        |
| `resize-pane -R`                                 | Resize right       |
| `resize-pane -U`                                 | Resize up          |
| `resize-pane -D`                                 | Resize down        |
| `Ctrl+b`, then `Ctrl+arrow`                     | Resize using default bindings |

Plain prefix + arrow keys select panes; they do not resize them. Add a count such as `resize-pane -L 5` at the command prompt to resize by several cells.

## Copy Mode

| Command | Description |
| ------- | ----------- |
| Prefix + `[` | Enter copy mode |
| `Ctrl+Space` (emacs) / `Space` (vi) | Start selection inside copy mode |
| `Alt+w` (emacs) / `Enter` (vi) | Copy selection and leave copy mode |
| `q` or `Ctrl+c` | Leave copy mode without copying |
| Prefix + `]` | Paste the tmux buffer |

Check `tmux show-options -gw mode-keys` for the active emacs/vi mode. Inside copy mode, selection/copy keys do **not** use the prefix. The tmux buffer is not automatically the operating system's clipboard.

## Miscellaneous

| Command | Description           |
| ------- | --------------------- |
| `?`     | List all key bindings |
| `:`     | Command prompt        |
| `t`     | Show clock            |
| `~`     | Show tmux message log (not shell history) |
| `s`     | Select session        |
| `$`     | Rename session        |
