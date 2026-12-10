---
date: 2023-12-22
modified: 2023-12-22
description: Access Azure Cloud Shell, persist files, run VM commands, and customize its PowerShell environment.
tags:
- Tech
- Cloud
---

# Azure Cloud Shell

| What              | Where                                                                                                                            |
|-------------------|----------------------------------------------------------------------------------------------------------------------------------|
| Official Page     | <https://azure.microsoft.com/en-us/features/cloud-shell/>                                                                        |
| Docs              | <https://learn.microsoft.com/en-us/azure/cloud-shell/overview>                                                                  |
| Online            | <https://shell.azure.com/> </br> <https://portal.azure.com/#cloudshell/>                                                         |
| Cloud Shell Tools | <https://learn.microsoft.com/en-us/azure/cloud-shell/features> <br> <https://build5nines.com/azure-cloud-shell-tips-and-tricks/> |

Further Links

- [Persist files in Cloud Shell](https://learn.microsoft.com/en-us/azure/cloud-shell/persisting-shell-storage)

## Cloud Shell options

Hosted Cloud Shell is available through the Azure web interface and Windows Terminal's Azure Cloud Shell profile. Running its Docker image locally gives you the tools, not the hosted service.

### Docker

Run the [Cloud Shell tools image](https://github.com/Azure/CloudShell) locally:

```ps1
docker run --rm -it mcr.microsoft.com/azure-cloudshell /bin/bash
docker run --rm -it mcr.microsoft.com/azure-cloudshell /usr/bin/pwsh
```

The local container has no automatic Azure authentication or mounted Cloud Drive. Sign in inside it with `az login` for Bash/Azure CLI or `Connect-AzAccount` for Azure PowerShell.

### Windows Terminal

The [Windows Terminal](https://learn.microsoft.com/en-us/windows/terminal/) Azure Cloud Shell profile connects to the hosted service.

Install Windows Terminal with `choco install microsoft-windows-terminal`, select the Azure Cloud Shell profile, and complete its sign-in flow. Signing into a local Azure CLI session is not a prerequisite for opening Windows Terminal.

### Azure Portal

Open <https://shell.azure.com> or the Cloud Shell button in the Azure portal, sign in, and choose **Bash** or **PowerShell**.

Open the integrated Monaco file editor with `code .`; this is not the full VS Code application.

Select the subscription for the tool you use:

```ps1
az account set --subscription "SUBSCRIPTION_ID"
Set-AzContext -SubscriptionId "SUBSCRIPTION_ID"
```

Azure CLI and Azure PowerShell keep separate contexts; setting one does not update the other.

## Attach storage

Cloud Shell can run with or without storage. An ephemeral session does not persist your files after the session ends. With mounted storage, an Azure Files share stores your `$HOME` disk image and is also accessible through `$HOME/clouddrive`.

Choose **Mount storage account** during initial setup and select or create a storage account and file share. To change an ephemeral setup, use **Settings > Reset User Settings** and select storage when prompted again.

Inspect the mounted share in PowerShell:

```ps1
Get-CloudDrive
```

Unmount it from Bash:

```sh
clouddrive unmount
```

Or from PowerShell:

```ps1
Dismount-CloudDrive
```

Unmounting terminates the session but does not delete the storage account or share.

Source: <https://learn.microsoft.com/en-us/azure/cloud-shell/persisting-shell-storage>

## Run commands on a VM

Use the standard **Az.Compute** Run Command cmdlet for a Windows VM. It requires a running VM with a working Azure VM Agent and permission to invoke Run Command; it does not require WinRM setup or a guest credential.

```ps1
Invoke-AzVMRunCommand -VMName MyVM1 -ResourceGroupName MyResourceGroup -CommandId RunPowerShellScript -ScriptString 'Get-ComputerInfo'
```

For a Linux VM, use `-CommandId RunShellScript -ScriptString 'uname -a'`.

For an interactive SSH session, use **Az.Ssh** and an existing local user's SSH key:

```ps1
Az.Ssh\Enter-AzVM -Name MyLinuxVM -ResourceGroupName MyResourceGroup -LocalUser azureuser -PrivateKeyFile "$HOME/.ssh/id_ed25519"
```

SSH requires connectivity to the VM and its SSH service. The module-qualified name selects the Az.Ssh command rather than an older Cloud Shell helper with the same name.

References:

- [Run Command](https://learn.microsoft.com/en-us/azure/virtual-machines/windows/run-command)
- [Enter-AzVM](https://learn.microsoft.com/en-us/powershell/module/az.ssh/enter-azvm)

## Basic settings

See [Azure PowerShell configuration](az-powershell.md#configuration) for subscription defaults, message preferences, telemetry, and settings import/export. Those settings apply to the Az PowerShell module, not Bash or Azure CLI.

## Enhance Cloud Shell PowerShell

[Az Predictor](https://www.powershellgallery.com/packages/Az.Tools.Predictor/) provides context-aware completion for Az cmdlets. It requires PowerShell 7.2 or later and PSReadLine 2.2.2 or later.

```ps1
Install-Module -Name PSReadLine -Scope CurrentUser
Install-Module -Name Az.Tools.Predictor -Scope CurrentUser
Import-Module PSReadLine
Import-Module Az.Tools.Predictor
Enable-AzPredictor -AllSession
Set-PSReadLineOption -PredictionViewStyle ListView
```

[Posh-Git](https://github.com/dahlbyk/posh-git) provides us with information at the command line about the state of the current repository we are in. It also provides tab completion for Git commands.

```ps1
Install-Module posh-git -Scope CurrentUser
Import-Module posh-git
```

[Oh-My-Posh](https://github.com/JanDeDobbeleer/oh-my-posh) allows you to theme your prompt with various color schemes, Git status indicators, Admin status and many other things.
Install its [Linux executable](https://ohmyposh.dev/docs/installation/linux), then initialize the prompt in PowerShell:

```ps1
oh-my-posh init pwsh --config jandedobbeleer | Invoke-Expression
```

The old `Install-Module oh-my-posh` / `Import-Module oh-my-posh` installation is superseded by the executable.

[Get-ChildItemColor](https://github.com/joonro/Get-ChildItemColor) is a simple tool which adds color coding to the get-childitem command. When you run this command, you get different colors used for folders vs. files and different file types.

```ps1
Install-Module Get-ChildItemColor -Scope CurrentUser
Import-Module Get-ChildItemColor
```

Put module imports and prompt initialization in `$PROFILE` to load them in future sessions. Profile and module files persist across Cloud Shell sessions only when persistent storage is configured.
