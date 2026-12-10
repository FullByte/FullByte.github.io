---
date: 2023-12-22
modified: 2026-12-10
description: Install PowerShell on Windows and Ubuntu, manage modules and review older module versions.
tags:
- Tech
- Scripting
---

# PowerShell Setup

Install a supported PowerShell 7 release. It runs alongside Windows PowerShell 5.1 rather than replacing it; start PowerShell 7 with `pwsh`.

## Windows

Installation permissions depend on the method and scope. Installing modules for `CurrentUser` does not require elevation.

### 1. Install [PowerShell 7](https://github.com/PowerShell/powershell/releases)

On a Windows client with WinGet installed:

```cmd
winget install --id Microsoft.PowerShell --exact --source winget
```

- Latest Version: <https://aka.ms/powershell-release?tag=stable>
- Details: <https://learn.microsoft.com/en-us/powershell/scripting/install/install-powershell-on-windows>

For servers or managed deployments, choose the installer described in the official instructions. Do not enable PowerShell remoting as an incidental installation option.

### 2. Manage Modules

Check the package-management modules available in your session:

``` ps1
Get-Module -ListAvailable PowerShellGet, Microsoft.PowerShell.PSResourceGet
Get-PSRepository
```

The examples below use PowerShellGet's `Install-Module` and `Update-Module`. Recent PowerShell 7 releases also include PSResourceGet (`Install-PSResource`, `Update-PSResource`); do not mix their management commands blindly. A separate NuGet package source is not required to install modules from PSGallery.

### 3. Install Modules

Install the PowerShell modules you would like to use, e.g.:

``` ps1
Install-Module -Name Az -Repository PSGallery -Scope CurrentUser
Install-Module -Name Microsoft.Graph -Repository PSGallery -Scope CurrentUser
Install-Module -Name PSScriptAnalyzer -Repository PSGallery -Scope CurrentUser
```

`Az` manages Azure resources. Microsoft Graph PowerShell replaces the deprecated `AzureAD` module for Microsoft Entra ID and other Graph services; its commands are not drop-in replacements. Review requested permissions before authenticating.

- [Azure PowerShell installation](https://learn.microsoft.com/en-us/powershell/azure/install-azure-powershell)
- [Migration to Microsoft Graph PowerShell](https://learn.microsoft.com/en-us/powershell/microsoftgraph/migration-steps)

Consider updating them from time to time with this command:

``` ps1
Update-Module -Name Az, Microsoft.Graph, PSScriptAnalyzer
```

Use the same account and scope used for installation. Test scripts with the new versions before removing old ones; loaded modules may require a fresh session.

## Linux

Install from Microsoft's package repository on a supported Ubuntu release. Check the [current Ubuntu installation instructions](https://learn.microsoft.com/en-us/powershell/scripting/install/install-ubuntu) before adding a repository:

``` sh
set -e
. /etc/os-release
if [ "$ID" != ubuntu ]; then
    echo "These repository instructions require Ubuntu" >&2
    exit 1
fi
sudo apt update
sudo apt install wget ca-certificates
wget "https://packages.microsoft.com/config/ubuntu/${VERSION_ID}/packages-microsoft-prod.deb"
sudo dpkg -i packages-microsoft-prod.deb
sudo apt update
sudo apt install powershell
pwsh
```

Run the shell block as a script, not in a session where `exit` or `set -e` would unexpectedly close your shell. If Microsoft does not publish a repository package for your Ubuntu version, use the supported alternative installation method rather than substituting another release.

## Review Older Module Versions

Updates can leave multiple module versions installed. Keep versions needed by existing scripts; do not assume every older version is safe to remove.

**1. Update Az.Modules:**

``` ps1
Update-Module -Name Az
```

**2. Find out what versions you have installed**

``` ps1
Get-InstalledModule -Name Az -AllVersions | Select-Object -Property Name, Version
```

**3. Inspect before removing an exact version**

``` ps1
Get-InstalledModule -Name Az -AllVersions | Sort-Object Version -Descending
```

Use `Uninstall-Module -Name Az -RequiredVersion <version>` only after identifying a version you no longer need. `Az` is a rollup module; its dependent `Az.*` modules require separate dependency-aware review. Removing the rollup alone does not remove all of them.

## Tools

- [Pester](https://github.com/pester/pester) is the ubiquitous test and mock framework for PowerShell.
- [EPS](https://github.com/straightdave/eps) is a templating engine for PowerShell.
