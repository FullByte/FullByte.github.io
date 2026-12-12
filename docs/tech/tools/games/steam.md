---
date: 2023-12-22
modified: 2023-12-22
description: Install Steam on Debian and distinguish the client console from SteamCMD server updates.
tags:
- Tech
- Tools
---

# Steam

| What          | Where                                   |
|---------------|-----------------------------------------|
| Official Page | <https://store.steampowered.com/> |
| Download      | <https://store.steampowered.com/about/> |
| Install (Win) | `choco install steam`                   |
| Install (Deb) | <https://wiki.debian.org/Steam> |

On Debian amd64, follow the current distribution guide: enable the required `contrib` repository component, configure i386 multiarch/graphics libraries as needed, update package indexes, and install `steam-installer`. The old `steam` package name is not a universal current installation recipe. Run the client as your normal user, not root.

Proton compatibility varies by game, anti-cheat, and graphics support. Steam Cloud is game-dependent; back up saves separately before switching installations or platforms.

## CLI

<https://developer.valvesoftware.com/wiki/Command_Line_Options>

### SteamCMD

SteamCMD: <https://developer.valvesoftware.com/wiki/SteamCMD>

SteamCMD is a separate command-line client commonly used to install/update dedicated servers. It is not the Steam desktop console. Replace the path and `APP_ID` below with the intended dedicated-server application:

```sh
steamcmd +force_install_dir "/path/to/server" +login anonymous +app_update APP_ID validate +quit
```

Anonymous login works only for applications that permit it; others require an authorized account. Do not put a real account password into a command/script. `validate` checks installation files and can replace modified distribution files, so keep server configuration/saves backed up and plan downtime before updates.

### SteamCLI

- Open Console: ```steam://open/console```
- Historical console command: `app_info_update` concerns application metadata/cache, not a supported way to force game-file updates. Console commands are implementation-dependent; use the client's Downloads controls or **Properties > Installed Files > Verify integrity** as appropriate, and SteamCMD's `app_update` for dedicated servers.
