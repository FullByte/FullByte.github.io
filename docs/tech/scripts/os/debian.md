---
date: 2025-09-04
modified: 2026-12-10
description: Configure Debian 13 APT repositories and safely update installed packages.
tags:
- Tech
- Scripting
---

# Debian

## Debian 13 APT Sources

These examples are for an existing Debian 13 "trixie" installation, not a release-upgrade procedure. Check your installed version first:

``` sh
cat /etc/os-release
```

Do not mix Debian releases or use these repositories on Ubuntu or Kali. For an upgrade from Debian 12, follow the [Debian 13 release notes](https://www.debian.org/releases/trixie/release-notes/upgrading.en.html).

Debian recommends the deb822 `.sources` format for trixie. Back up your existing APT configuration and inspect both `/etc/apt/sources.list` and `/etc/apt/sources.list.d/` before editing. Update existing Debian entries rather than adding duplicate repositories; keep third-party sources separate.

``` sh
sudo nano /etc/apt/sources.list.d/debian.sources
```

Example configuration with all four components enabled:

``` txt title="/etc/apt/sources.list.d/debian.sources"
Types: deb
URIs: https://deb.debian.org/debian
Suites: trixie trixie-updates
Components: main contrib non-free-firmware non-free
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg

Types: deb
URIs: https://security.debian.org/debian-security
Suites: trixie-security
Components: main contrib non-free-firmware non-free
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg
```

`contrib` and `non-free` are optional; use `main non-free-firmware` if you do not need them. To download source packages, change `Types: deb` to `Types: deb deb-src` in both stanzas.

The keyring is supplied by `debian-archive-keyring`, and HTTPS requires `ca-certificates`. Do not bypass signature verification if either repository reports a signing error.

The older `.list` format is still supported. On Debian 13, `sudo apt modernize-sources` can convert existing entries; review the resulting files and backups instead of maintaining both formats for the same repositories.

Source: [Debian APT sources documentation](https://wiki.debian.org/SourcesList).

## Update Installed Packages

Run these commands with administrator privileges. If `sudo` is not configured, use a root shell and omit `sudo`.

Refresh package indexes, then review available updates and the proposed upgrade:

``` sh
sudo apt update
apt list --upgradable
sudo apt full-upgrade
```

Only continue once `apt update` completes without repository errors. `full-upgrade` may remove packages to resolve dependencies, so inspect its proposal before confirming. Back up important data before major updates.

After a successful upgrade, review packages proposed for removal before cleaning up:

``` sh
sudo apt autoremove --purge
sudo apt autoclean
```

`--purge` also removes the removed packages' system configuration files. Reboot when required, for example after a kernel update.
