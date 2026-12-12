---
date: 2023-12-22
modified: 2026-12-12
description: Install and manage Joplin plugins.
tags:
- Tech
- Tools
---

# Joplin

| What          | Where                                          |
| ------------- | ---------------------------------------------- |
| Official Page | <https://joplinapp.org/>                       |
| Source        | <https://github.com/laurent22/joplin/>         |
| Documentation | <https://joplinapp.org/help/>                  |
| Download      | <https://github.com/laurent22/joplin/releases> |
| Install       | `choco install joplin`                           |

## Plugins

Prefer searching the plugin repository from **Settings/Options > Plugins** and selecting **Install**, then restart when prompted. On Windows/Linux desktop, settings are under **Tools > Options**; menu labels differ on macOS.

For a manual **desktop** installation:

1. Download a compatible `.jpl` (Joplin Plugin Archive) from the plugin's trusted release page.
2. Open **Options > Plugins > Plugin tools** (gear icon) and select **Install from file**.
3. Select the `.jpl` and fully restart Joplin; minimizing to the system tray is not the same as exiting.

Android's manual-install control is under the Plugins tab's advanced settings. iOS allows only recommended plugins, and individual plugins may not support mobile. See the [official plugin guide](https://joplinapp.org/help/apps/plugins/).

Plugins execute code inside Joplin; check compatibility and maintenance before installing or updating, and keep a restorable notes backup. They can be disabled or removed from the Plugins page, followed by a restart.

[Plugins](https://github.com/joplin/plugins/blob/master/README.md#plugins) I use:

- [life-calendar](https://github.com/hieuthi/joplin-plugin-life-calendar)
- [drawio](https://github.com/marc0l92/joplin-plugin-drawio)
