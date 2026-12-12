---
date: 2023-12-22
modified: 2025-01-09
description: Copy or synchronize files with rclone, configure client-side encryption, and protect remote credentials.
tags:
- Tech
- Tools
---

# rclone

rclone is a command-line tool for transferring files between local storage and many remote providers without installing each provider's desktop client. **rclone itself must be installed**, and transfers are not automatically client-side encrypted: configure a [crypt remote](https://rclone.org/crypt/) when that is required.

| What          | Where                                            |
|---------------|--------------------------------------------------|
| Official Page | <https://rclone.org/>                            |
| Docs          | <https://rclone.org/commands/>                   |
| Source        | <https://github.com/rclone/rclone>               |
| Download      | <https://rclone.org/downloads/>                  |
| Install Linux | <https://rclone.org/install/> |

Use a trusted package or verified official download. If using the installer script, download and review it before executing it; do not pipe a network response straight into an elevated shell.

## Copy versus sync

Configure and test a remote with `rclone config`. These examples assume an `encrypted` crypt remote wrapping a **dedicated** destination directory:

```sh
rclone copy "/path/to/data" "encrypted:backup" --dry-run
```

After reviewing the destination and planned changes:

```sh
rclone copy "/path/to/data" "encrypted:backup"
rclone cryptcheck "/path/to/data" "encrypted:backup" --one-way
```

`copy` preserves destination-only files, but can overwrite matching names. `sync` makes the destination match the source and can **delete destination files**; always preview with `--dry-run` first. Both copy directory contents, not an extra containing directory. Neither alone provides historical backup snapshots; use versioned backups such as [restic](restic.md) when needed.

`cryptcheck` validates transfers through a crypt remote; `--one-way` ignores intentional destination extras left by `copy`. For ordinary remotes, use `rclone check` (with `--one-way` if destination extras are intentional). Provider hash support affects verification; `--download` on ordinary `check` reads file contents when hashes are unavailable and may incur transfer costs.

## Restore rclone.conf

Run this command to find out where your `rclone.conf` file is.

``` sh
rclone config file
```

If you installed rclone and didn't configure anything yet you will get this information

``` txt
Configuration file doesn't exist, but rclone will use this path:
C:\Users\0xfab1\AppData\Roaming\rclone\rclone.conf
```

Otherwise, rclone reports the stored configuration, for example:

``` txt
Configuration file is stored at:
C:\Users\0xfab1\AppData\Roaming\rclone\rclone.conf
```

These are illustrative paths, not universal defaults. Use the path printed by your installed version and account, or select a configuration explicitly with `--config`.

Back up this file **securely**: it can contain OAuth refresh tokens, credentials, and crypt passwords/salt. Password obscuring in the configuration is reversible, not secure encryption. Consider configuration encryption and restrictive file permissions. Keep crypt recovery secrets separately; losing them can make encrypted data unrecoverable.

Back up the current configuration before restoring or carefully merging named remote sections. Do not overwrite unrelated remotes. Tokens can often refresh automatically; if a restored remote requires reauthorization, reconnect the actual remote name, for example `onedrive`:

``` sh
rclone config reconnect onedrive:
```

Complete the provider's authorization flow and test access, for example `rclone lsd onedrive:`. Reconnection does not recreate lost crypt keys, fix a wrong destination, or guarantee access if provider/account permissions have changed.
