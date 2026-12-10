---
date: 2023-12-22
modified: 2026-12-10
description: PowerShell scripting guidance for localization, variables, privileges, signing, logging and debugging.
tags:
- Tech
- Scripting
---

# PowerShell Scripting Advice

This section does not aim to teach PowerShell. Rather, the scope is to teach proper scripting techniques, troubleshooting, and collaboration when scripting.

## Languages

Native command output can vary by Windows display language. Prefer cmdlets that return objects when available; otherwise check the output language instead of assuming it matches your culture.

Create a hash table with an expected search string entry per language:

``` ps1
$keyword = @{"de-DE" = 'Schlüsselinhalt'; "en-US" = 'Key Content'}
```

Look up the current culture and fail explicitly if it is unsupported:

``` ps1
$cultureName = (Get-Culture).Name
if (-not $keyword.ContainsKey($cultureName)) {
    throw "Unsupported output culture: $cultureName"
}
$pattern = [regex]::Escape($keyword[$cultureName])
# Apply $pattern to the native command's actual output with Select-String.
```

## Variables

**Path variables**

PowerShell default paths:

- Script location: ```$PSScriptRoot```
- Current location when the script is running: ```$PWD```
- User's home directory: ```$HOME```
- Full path of the currently executing script: ```$PSCommandPath```
- Calling script's path, when invoked by a script: ```$MyInvocation.PSCommandPath```

.NET Environment paths:

You can also use the [.NET Environment.SpecialFolder](https://learn.microsoft.com/en-us/dotnet/api/system.environment.specialfolder) enum. Some folders are Windows-only or unavailable in a particular session, so check for empty results:

``` ps1
$DesktopPath = [System.Environment]::GetFolderPath([System.Environment+SpecialFolder]::Desktop)
$DocumentsPath = [System.Environment]::GetFolderPath([System.Environment+SpecialFolder]::CommonDocuments)
$ProgramFilesX86Path = [System.Environment]::GetFolderPath([System.Environment+SpecialFolder]::ProgramFilesX86 )
$ProgramFilesPath = [System.Environment]::GetFolderPath([System.Environment+SpecialFolder]::ProgramFiles)
$RecentFilesPath = [System.Environment]::GetFolderPath([System.Environment+SpecialFolder]::Recent)
$SendToPath = [System.Environment]::GetFolderPath([System.Environment+SpecialFolder]::SendTo)
$UserProfilePath = [System.Environment]::GetFolderPath([System.Environment+SpecialFolder]::UserProfile)
$StartupPath = [System.Environment]::GetFolderPath([System.Environment+SpecialFolder]::Startup)
```

**Other variables:**

- First token in the last line received by an interactive session: ```$^```
- Last token in the last line received by an interactive session: ```$$```
- Execution status (true/false) on if the last command succeeded: ```$?```
- Current object in the pipeline object: ```$_``` or```$PSItem```
- Array of error objects: ```$Error``` e.g. first error entry =```$Error[0]```
- Check OS in PowerShell 6+: ```$IsLinux```, ```$IsMacOS``` or ```$IsWindows``` (not defined in Windows PowerShell 5.1)
- Use True/False with these : ```$true``` and```$false```
- Details on user who started the PSSession: ```$PSSenderInfo```
- Get version details of the run environment: ```$PSVersionTable``` e.g.```$PSVersionTable.PSVersion``` or```$PSVersionTable.OS```

## Script Description

### Privileges

Make sure you are admin if required

``` ps1
#Requires -RunAsAdministrator
```

To run without elevation, open a separate non-elevated terminal. `runas /trustlevel` is not a reliable way to turn an elevated session into an ordinary user session.

Check the current privileges:

``` ps1
[bool]([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
```

Group membership alone does not prove that UAC elevation is active. Do not add `#Requires -RunAsAdministrator` to a diagnostic intended to report either state.

or as one-liner:

``` ps1
if (([Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent())).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {"admin"} else {"not admin"}
```

### Required Modules

Declare required modules for scripts that depend on them.

Some Examples:

``` ps1
#Requires -Modules @{ ModuleName="Az"; ModuleVersion="5.0.0" }
```

It is usually best to use ModuleVersion to include new Versions. Here are the other options:

- ModuleVersion = equal or greater version
- RequiredVersion = equal to this version
- MaximumVersion = equal or lower version

Source: <https://docs.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_requires?view=powershell-7>

**Import Modules**

PowerShell can auto-load modules when their exported commands are used. Import explicitly when initialization or a specific version is required; `#Requires` checks prerequisites.

Example:

``` ps1
Import-Module -Name Az
```

### Code Documentation

Follow the Microsoft best-practice guidelines for code documentation in PowerShell scripts:
<https://docs.microsoft.com/de-de/powershell/scripting/gallery/concepts/publishing-guidelines?view=powershell-7.1>

## Signing Script

Signing helps verify a script's origin and integrity. Execution policy is not a security boundary, and a signature does not prove a script is safe. These certificate-store examples are Windows-specific.

**Getting started**

- Current script execution policy: ```Get-ExecutionPolicy -List```
- Set execution policy for local user to signed only: ```Set-ExecutionPolicy -ExecutionPolicy AllSigned -Scope CurrentUser```
- Details on create certificate: ```certutil D:\cert.pfx```

**Create new self-signed cert.pfx**

``` ps1
$Password = Read-Host -Prompt "PFX export password" -AsSecureString
$SigningCert = New-SelfSignedCertificate -Subject "CN=LocalScriptSigning" -Type CodeSigningCert -CertStoreLocation Cert:\CurrentUser\My
Export-PfxCertificate -Cert $SigningCert -FilePath "D:\cert.pfx" -Password $Password
Export-Certificate -Cert $SigningCert -FilePath "D:\cert.cer"
```

**Import the private key and deliberately trust the public certificate**

Keep the PFX and password private. Trusting a self-signed certificate is suitable only for a controlled environment after verifying its identity; never add an unknown certificate to a trusted root store. Import the public `.cer`, not the private-key `.pfx`, into trust stores:

``` ps1
Import-PfxCertificate -FilePath "D:\cert.pfx" -CertStoreLocation "Cert:\CurrentUser\My" -Password $Password
Import-Certificate -FilePath "D:\cert.cer" -CertStoreLocation "Cert:\CurrentUser\Root"
Import-Certificate -FilePath "D:\cert.cer" -CertStoreLocation "Cert:\CurrentUser\TrustedPublisher"
```

**Sign script.ps1 with cert.pfx**

``` ps1
$MyCert = Get-PfxCertificate -FilePath "D:\cert.pfx"
Set-AuthenticodeSignature "script.ps1" -Certificate $MyCert
```

- Option 1: Use a compatible timestamp server: ```Set-AuthenticodeSignature "script.ps1" -Certificate $MyCert -TimestampServer "http://timestamp.digicert.com"```
- Option 2: Bulk sign scripts```get-childitem *.ps1 | Set-AuthenticodeSignature -Certificate $MyCert```

**Check the script signer details**

Inspect `Status` and `StatusMessage`; trust failures, missing signatures and modified files have different causes:

``` ps1
Get-AuthenticodeSignature "script.ps1" | select-object *

$Thumbprint = Get-AuthenticodeSignature "script.ps1" | Select-Object -First 1 -ExpandProperty SignerCertificate | Select-Object -First 1 -ExpandProperty Thumbprint
Get-ChildItem Cert:\CurrentUser\TrustedPublisher\ | Where-Object { $_.Thumbprint -eq $Thumbprint }
```

## Encrypt Files with PowerShell and Certificates

CMS document encryption requires an encryption certificate with the document-encryption EKU, not merely a code-signing certificate or arbitrary key-usage flags. Keep a protected backup of its private key; losing it means losing access to encrypted content.

See the [text-file encryption example](index.md#encryption) for certificate creation, PFX export and separate encrypted output. Do not overwrite the source file during encryption. CMS cmdlets handle text content and are not a general-purpose binary-file encryption tool.

## Parallel tasks and throttle limit

Example running 10x 1sec sleep single thread, parallel, parallel optimized:

``` ps1
#Requires -Version 7
Measure-Command -expression {1..10 | foreach-object {Start-Sleep -seconds 1}} # Serial Execution of 10 tasks of 1 seconds
Measure-Command -expression {1..10 | foreach-object -parallel {Start-Sleep -seconds 1}} # Parallel Execution of 10 tasks of 1 seconds
Measure-Command -expression {1..10 | foreach-object -parallel {Start-Sleep -seconds 1} -throttlelimit 10} #Setting Throttlelimit to 10 instead 5 (default value)
```

## Logging

Adding log (better: event-logs) helps understand what went wrong and why things are they way they currently are.

For Windows PowerShell 5.1, `Write-EventLog` writes to classic Windows event logs. It is not available in PowerShell 7. The log/source must already exist and you need permission to write to it:

``` ps1
function Write-EventLogEntry {
    param(
        [Parameter(Mandatory)]
        [string]$Message,
        [ValidateSet('Information', 'Warning', 'Error')]
        [string]$EntryType = 'Information'
    )
    $entry = "$Message Time: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') User: $env:USERDOMAIN\$env:USERNAME"
    Write-EventLog -LogName 'Windows PowerShell' -Source PowerShell -EventId 1999 -EntryType $EntryType -Message $entry -ErrorAction Stop
}
```

## Verbose and Debug

PowerShell supports two optional parameters that can provide information about the execution of the cmdlet:

- "-Verbose" → The -Verbose parameter displays any and all logging entries included by the cmdlet author, such as "Connecting to xyz"
- "-Debug"  → The -Debug parameter displays any trace code implemented with a Write-Debug statement in the cmdlet, such as dumping the content of a variable.

**Option 1)** With a value of 1 you get each line of code as it executes, e.g.:

``` ps1
Set-PSDebug -Trace 1
Get-Date
```

With a value of 2 you also get variable assignments and code paths:

``` ps1
Set-PSDebug -Trace 2
Get-Date
```

**Option 2)** Use the below in your script.

``` ps1
$VerbosePreference="Continue"
```

In advanced functions, use `[CmdletBinding()]` and `Write-Verbose` to support `-Verbose`. Do not assume `-v` is a supported alias for every command.

Also helpful to get further information is running this command after the expected error:

``` ps1
$Error[0].Exception | fl * -force
```

Start/Stop the debugger

``` ps1
Set-PSDebug -step

Set-PSDebug -Off
```
