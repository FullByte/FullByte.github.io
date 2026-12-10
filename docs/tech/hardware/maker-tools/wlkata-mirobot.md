---
date: 2023-12-22
modified: 2023-12-22
description: WLKATA Mirobot USB connection notes and a reference for Grbl-style controller commands.
tags:
- Tech
- Hardware
---

# WLKATA Mirobot

<https://www.wlkata.com/products/wlkata-mirobot-introduction>

Use the [WLKATA download center](https://www.wlkata.com/pages/download-center) for Studio and the USB serial driver, and the [model's manual](https://document.wlkata.com/) for firmware-specific commands.

## Commands

These are [Grbl-style controller commands](https://github.com/gnea/grbl/blob/master/doc/markdown/commands.md), not shell commands. Mirobot uses its own firmware; confirm support in its manual and the controller's responses rather than assuming every generic Grbl feature is available.

| Command | Meaning |
|---------|---------|
| `$$` | Read stored settings. |
| `$#` | Read coordinate offsets and related G-code parameters. |
| `$G` | Read active parser modes, such as units and absolute/relative motion. |
| `$I` | Read build information. |
| `$N` | Read startup blocks. |
| `$<number>=<value>` | Write a numbered setting; the angle-bracket fields are placeholders, not literal input. |
| `$N<index>=<line>` | Store a startup block; it can execute after startup/reset. |
| `$C` | Toggle G-code check mode in standard Grbl; check mode validates commands without normal motion execution. |
| `$X` | Clear the alarm lock; it does not correct the cause or establish a homed position. |
| `$H` | Run the supported homing cycle; this moves the arm. |
| `~` | Cycle start/resume. |
| `!` | Feed hold; this is not an emergency stop. |
| `?` | Request current status. |
| Ctrl+X | Send the soft-reset character (`0x18`), not the literal text `ctrl-x`. |

Send `$` commands as lines through the controller terminal. In standard Grbl, `~`, `!`, `?` and Ctrl+X are realtime characters rather than ordinary G-code lines.

## Connect

The Windows screenshot records a successful USB serial driver installation. WLKATA identifies the driver as CH340; a recent Windows installation may already provide it. Check Device Manager for the actual COM port and select that port in Studio:

![_WLKATA-Mirobot_DriverWindows](_WLKATA-Mirobot_DriverWindows.webp)

If Studio reports a connection error, first check the selected COM port, USB connection and robot power. Close any other application using that serial port, then retry. An installed driver alone does not prove that Studio has opened the correct device:

![_WLKATA-Mirobot_ConnectError](_WLKATA-Mirobot_ConnectError.webp)
