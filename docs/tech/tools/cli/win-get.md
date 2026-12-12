---
date: 2023-12-22
modified: 2023-12-22
description: Install or troubleshoot WinGet and select exact packages for installation and upgrades.
tags:
- Tech
- Tools
---

# WinGet

| What          | Where                                                          |
|---------------|----------------------------------------------------------------|
| Official Page | <https://learn.microsoft.com/windows/package-manager/winget/> |
| Source        | <https://github.com/microsoft/winget-cli>                      |
| Download      | <https://apps.microsoft.com/detail/9NBLGGH4NNS1>                |

## Install

WinGet is delivered with **App Installer**, available on Windows 11, supported Windows 10 versions (1809/build 17763 or later), and Windows Server 2025. Install or update [App Installer](https://apps.microsoft.com/detail/9NBLGGH4NNS1), then open a new terminal and check `winget --version`. For manual installation, follow the instructions and dependencies in the official [releases](https://github.com/microsoft/winget-cli/releases).

If `winget` is not found, verify that App Installer is installed for your user, its execution alias is enabled in Windows settings, and `%LOCALAPPDATA%\Microsoft\WindowsApps` is in your user `Path`. PATH changes alone cannot repair missing package registration. After a first Windows login, asynchronous registration may not yet have completed; Microsoft's [installation guidance](https://learn.microsoft.com/windows/package-manager/winget/#install-winget) includes the registration command for that case.

## Use

Use an ordinary terminal. Searching and listing do not need administrator privileges; installers that need elevation request it through UAC. Do not pre-elevate every installation.

Search, inspect, and select an exact ID and source rather than installing an ambiguous name:

``` ps1
winget search powertoys --source winget
winget show --id Microsoft.PowerToys --exact --source winget
winget install --id Microsoft.PowerToys --exact --source winget --interactive
```

Inspect installed packages and available upgrades before updating a selected application:

``` ps1
winget list
winget upgrade
winget upgrade --id Microsoft.PowerToys --exact --source winget --interactive
```

`winget upgrade` without a package lists available upgrades; `--all` performs bulk upgrades and should not be added unless that is intended. `--scope user` works only when the selected package provides a user-scope installer. Review agreements and publisher details; do not bypass installer hash checks.
