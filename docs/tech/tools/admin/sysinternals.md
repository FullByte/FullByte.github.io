---
date: 2023-12-22
modified: 2026-12-11
description: Sysinternals tools, authorised PsExec administration, local signature checks, and Sysinternals Live access.
tags:
- Tech
- Tools
---

# Sysinternals

[Sysinternals Suite](https://www.microsoft.com/en-us/p/sysinternals-suite/9p7knl5rwt25#activetab=pivot:overviewtab) is a bundle of the Sysinternals utilities including Process Explorer, Process Monitor, Sysmon, Autoruns, ProcDump, all of the PsTools, and many more.

| What          | Where                                                                                           |
|---------------|-------------------------------------------------------------------------------------------------|
| Download      | <https://learn.microsoft.com/en-us/sysinternals/downloads/sysinternals-suite> |
| Install       | <https://www.microsoft.com/en-us/p/sysinternals-suite/9p7knl5rwt25#activetab=pivot:overviewtab> |

## PsExec

Create a local account and grant RDP access **only on a Windows server you administer**. `Server\LocalAdmin` is the existing administrator used by PsExec; `testuser2` is the account being created. PsExec requires appropriate remote administration access (including its service/SMB connectivity); it is not an ordinary SSH login.

Omit `-p` so PsExec prompts for its credential. `net user ... *` prompts for the new account's password; `-i` enables the interactive console operation. Do not put real passwords in scripts or command arguments.

``` ps1
PsExec.exe \\Server -u "Server\LocalAdmin" -h -i net user testuser2 * /add
PsExec.exe \\Server -u "Server\LocalAdmin" -h net localgroup "Remote Desktop Users" testuser2 /add
```

RDP must also be enabled and allowed by firewall/logon policy. Group names are localised; use the names on the target. Membership in **Administrators is not required for ordinary RDP access**. Only if this account genuinely needs administrator privileges:

``` ps1
PsExec.exe \\Server -u "Server\LocalAdmin" -h net localgroup "Administrators" testuser2 /add
```

Reference: [PsExec options](https://learn.microsoft.com/en-us/sysinternals/downloads/psexec).

## sigcheck

[Sigcheck](https://learn.microsoft.com/en-us/sysinternals/downloads/sigcheck) displays signatures, certificate chains, versions, and hashes. Download it from Microsoft and verify the executable before use:

``` ps1
Get-AuthenticodeSignature -FilePath "C:\Tools\SigCheck\sigcheck.exe" |
    Format-List Status, StatusMessage, SignerCertificate
```

Only run the downloaded tool after confirming its valid Microsoft signature:

``` ps1
& "C:\Tools\SigCheck\sigcheck.exe" -nobanner -a -h "C:\path\file.exe"
```

A valid signature identifies the signer and protects integrity; it does **not** prove a file is harmless.

For a simple automated colour/status result, use PowerShell's **structured Authenticode status** instead of parsing Sigcheck's human-readable/localised output. Save the following script as `C:\Tools\SigCheck\SigCheck.ps1` and trigger it as follows (`"%1"` is an Explorer/CMD file argument, not a PowerShell variable):

```ps1
powershell.exe -NoProfile -File "C:\Tools\SigCheck\SigCheck.ps1" "%1"
```

The script

For Windows PowerShell 5.1, save it as UTF-8 **with BOM** so the German messages retain their characters. Follow your organisation's script-execution policy rather than bypassing it.

``` ps1
param (
    [Parameter(Mandatory = $true)]
    [string]$Target
)

if (-not (Test-Path -LiteralPath $Target -PathType Leaf -ErrorAction Stop)) {
    Write-Output "ROT: Zieldatei nicht gefunden"
    exit 2
}

$FilePath = (Resolve-Path -LiteralPath $Target -ErrorAction Stop).ProviderPath
$Signature = Get-AuthenticodeSignature -LiteralPath $FilePath -ErrorAction Stop

switch ($Signature.Status.ToString()) {
    "Valid" {
        Write-Output "GRÜN: Signatur gültig; keine Aussage zur Schadsoftwarefreiheit"
        exit 0
    }
    { $_ -in "NotSigned", "HashMismatch", "NotTrusted" } {
        Write-Output "ROT: Signatur nicht vorhanden, verändert oder nicht vertrauenswürdig"
        exit 2
    }
    default {
        Write-Output "GELB: $($Signature.Status) – manuelle Prüfung empfohlen"
        exit 1
    }
}
```

Exit codes are `0` for a valid signature, `2` for a missing/unverified signature or missing file, and `1` for an inconclusive status. Unexpected file-access/cmdlet errors stop the script rather than returning a valid result. Unsigned software is not automatically malicious. See [Get-AuthenticodeSignature](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.security/get-authenticodesignature).

**VirusTotal is optional and separate**: Sigcheck's `-v` sends file hashes to VirusTotal; `-vs` can upload previously unknown files, and `-vt` accepts its terms. Do not query/upload confidential files or metadata without authorisation. The script above performs no VirusTotal query and does not execute the inspected file.

## Sysinternals live

Sysinternals Live exposes Microsoft's tools through a WebDAV UNC path. Access depends on network connectivity and Windows WebDAV/WebClient support; it is not guaranteed to work on every installation. Downloaded, verified local copies are often more reliable.

Map it to a free drive letter:

``` ps1
net use T: \\live.sysinternals.com\tools
```

Remove it with

``` ps1
net use T: /delete
```

In Explorer or the Run dialog, enter the tool's UNC path; in PowerShell, use the call operator (verify the publisher before executing):

``` ps1
& "\\live.sysinternals.com\tools\procexp.exe" -nobanner
```

Or zoom ...

``` ps1
& "\\live.sysinternals.com\tools\ZoomIt.exe" -nobanner
```
