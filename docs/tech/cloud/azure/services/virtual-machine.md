---
date: 2023-12-22
modified: 2025-01-10
description: Run a Windows Custom Script Extension to install IIS and URL Rewrite, with historical Marketplace image examples.
tags:
- Tech
- Cloud
---

# Azure VM

## Custom Script Extension for Windows

You can only have one [Custom Script Extension](https://learn.microsoft.com/en-us/azure/virtual-machines/extensions/custom-script-windows) attached to a VM at a time. It runs as **LocalSystem** and has a 90-minute execution limit.

The extension stores downloaded scripts and logs in these locations:

- Downloads: `C:\Packages\Plugins\Microsoft.Compute.CustomScriptExtension\<version>\Downloads\<sequence-number>`
- Logs: `C:\WindowsAzure\Logs\Plugins\Microsoft.Compute.CustomScriptExtension\<version>`

You can update the existing extension and run it again :D. Changing a downloaded file alone does not trigger execution; change the extension settings or use a new `-ForceRerun` value with `Set-AzVMCustomScriptExtension`.

Example for **Windows Server** with the ServerManager module: install IIS and URL Rewrite without an interactive prompt or an installer-triggered reboot.

```ps1
$ErrorActionPreference = 'Stop'
$tmpDir = "C:\temp"
New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null
Start-Transcript -Path (Join-Path $tmpDir "Install-IIS.log") -Append

try {
    $features = @("Web-Server", "Web-WebServer", "Web-Common-Http", "Web-Default-Doc", "Web-Dir-Browsing", "Web-Http-Errors", "Web-Static-Content", "Web-Http-Redirect", "Web-Health", "Web-Http-Logging", "Web-Custom-Logging", "Web-Log-Libraries", "Web-Request-Monitor", "Web-Http-Tracing", "Web-Performance", "Web-Stat-Compression", "Web-Dyn-Compression", "Web-Security", "Web-Filtering", "Web-Basic-Auth", "Web-IP-Security", "Web-Url-Auth", "Web-Windows-Auth", "Web-App-Dev", "Web-Net-Ext45", "Web-Asp-Net45", "Web-ISAPI-Ext", "Web-ISAPI-Filter", "Web-Mgmt-Tools", "Web-Mgmt-Console", "Web-Scripting-Tools", "NET-Framework-45-Features", "NET-Framework-45-Core", "NET-Framework-45-ASPNET", "NET-WCF-Services45", "NET-WCF-TCP-PortSharing45")
    $installation = Install-WindowsFeature -Name $features -Verbose -ErrorAction Stop
    if (-not $installation.Success) {
        throw 'IIS feature installation failed.'
    }

    $url = "https://download.microsoft.com/download/D/D/E/DDE57C26-C62C-4C59-A1BB-31D58B36ADA2/rewrite_amd64_en-US.msi"
    $installer = Join-Path $tmpDir "rewrite_amd64_en-US.msi"
    Invoke-WebRequest -Uri $url -OutFile $installer -UseBasicParsing -ErrorAction Stop
    $arguments = "/i `"$installer`" /qn /norestart /l*v `"$installer.log`" ACCEPTEULA=YES"
    $process = Start-Process -FilePath "$env:SystemRoot\System32\msiexec.exe" -ArgumentList $arguments -Wait -PassThru -ErrorAction Stop
    if ($process.ExitCode -notin @(0, 3010)) {
        throw "URL Rewrite installation failed with exit code $($process.ExitCode)."
    }
    if ($process.ExitCode -eq 3010 -or $installation.RestartNeeded -eq 'Yes') {
        Write-Output 'Installation completed; a restart is required.'
    }
} finally {
    Stop-Transcript
}
```

Exit code `3010` means installation succeeded and requires a restart. The script reports that condition rather than restarting during extension execution. IIS feature failures and other MSI exit codes fail the script, and the transcript is closed even on errors.

## Historical Marketplace image examples

The following image identifiers are older release examples, retained as a reference. `latest` selects the latest image version within that publisher/offer/SKU, not the latest OS release. Discover currently available images in the target region with the [Azure CLI image commands](../scripts/az-cli.md#marketplace-images).

``` json
{
    "Linux": {
        "CentOS": {
        "publisher": "OpenLogic",
        "offer": "CentOS",
        "sku": "7.5",
        "version": "latest"
        },
        "Debian": {
        "publisher": "Debian",
        "offer": "debian-10",
        "sku": "10",
        "version": "latest"
        },
        "Flatcar": {
        "publisher": "kinvolk",
        "offer": "flatcar-container-linux-free",
        "sku": "stable",
        "version": "latest"
        },
        "openSUSE-Leap": {
        "publisher": "SUSE",
        "offer": "openSUSE-Leap",
        "sku": "42.3",
        "version": "latest"
        },
        "RHEL": {
        "publisher": "RedHat",
        "offer": "RHEL",
        "sku": "7-LVM",
        "version": "latest"
        },
        "SLES": {
        "publisher": "SUSE",
        "offer": "SLES",
        "sku": "15",
        "version": "latest"
        },
        "UbuntuLTS": {
        "publisher": "Canonical",
        "offer": "UbuntuServer",
        "sku": "18.04-LTS",
        "version": "latest"
        }
    },
    "Windows": {
        "Win2019Datacenter": {
        "publisher": "MicrosoftWindowsServer",
        "offer": "WindowsServer",
        "sku": "2019-Datacenter",
        "version": "latest"
        },
        "Win2016Datacenter": {
        "publisher": "MicrosoftWindowsServer",
        "offer": "WindowsServer",
        "sku": "2016-Datacenter",
        "version": "latest"
        },
        "Win2012R2Datacenter": {
        "publisher": "MicrosoftWindowsServer",
        "offer": "WindowsServer",
        "sku": "2012-R2-Datacenter",
        "version": "latest"
        },
        "Win2012Datacenter": {
        "publisher": "MicrosoftWindowsServer",
        "offer": "WindowsServer",
        "sku": "2012-Datacenter",
        "version": "latest"
        },
        "Win2008R2SP1": {
        "publisher": "MicrosoftWindowsServer",
        "offer": "WindowsServer",
        "sku": "2008-R2-SP1",
        "version": "latest"
        }
    }
}
```
