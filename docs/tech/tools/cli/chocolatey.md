---
date: 2023-12-22
modified: 2026-12-11
description: Install Chocolatey deliberately and use Chocolatey 2.x commands to search, list, install, and upgrade packages.
tags:
- Tech
- Tools
---

# Chocolatey

| What          | Where                                       |
| ------------- | ------------------------------------------- |
| Official Page | <https://chocolatey.org/>                   |
| Packages      | <https://community.chocolatey.org/packages> |
| Source        | <https://github.com/chocolatey/choco>       |
| Docs          | <https://docs.chocolatey.org/en-us/>        |

Get Chocolatey

The examples target **Chocolatey CLI 2.x**, which requires .NET Framework 4.8. Use the [official setup instructions](https://docs.chocolatey.org/en-us/choco/setup/) and an approved administrative shell for a normal machine-wide installation.

Rather than immediately executing downloaded text with `iex`, download the installer to a unique file and review it first:

``` ps1
[System.Net.ServicePointManager]::SecurityProtocol =
    [System.Net.ServicePointManager]::SecurityProtocol -bor [System.Net.SecurityProtocolType]::Tls12
$Installer = Join-Path $env:TEMP "chocolatey-install-$([guid]::NewGuid()).ps1"
Invoke-WebRequest -UseBasicParsing -Uri "https://community.chocolatey.org/install.ps1" `
    -OutFile $Installer -ErrorAction Stop
Get-Content -LiteralPath $Installer
```

Only after reviewing/trusting it and satisfying your organisation's execution policy:

``` ps1
& $Installer
Remove-Item -LiteralPath $Installer
```

Do not blindly bypass an enforced script policy. The installer and package scripts can run with administrative privileges; HTTPS alone does not establish that their contents are appropriate.

- Update Chocolatey: ```choco upgrade chocolatey```

Get Packages

- Find a repository package: `choco search 7zip`; exact ID: `choco search 7zip --exact`. `find` is an alias for `search`; `-v` means verbose, not "all versions".
- Install a Package: ```choco -y install 7zip```
- List installed Chocolatey packages: `choco list`; filter locally: `choco list 7zip`. In CLI 2.x, `list` is local and `--local-only` was removed.
- Uninstall a Package: ```choco uninstall 7zip```
- Update all Packages: ```choco upgrade all```

`upgrade all` upgrades Chocolatey-managed packages, not every installed Windows application. `-y` automatically confirms prompts; omit it when you want to review changes. Check [search](https://docs.chocolatey.org/en-us/choco/commands/search/) and [list](https://docs.chocolatey.org/en-us/choco/commands/list/) for version-specific options.
