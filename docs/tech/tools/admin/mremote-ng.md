---
date: 2023-12-22
modified: 2026-12-11
description: Launch the Windows OpenSSH client as an mRemoteNG external tool using connection variables.
tags:
- Tech
- Tools
---

# mRemoteNG

| What          | Where |
|---------------|-------|
| Official Page | <https://mremoteng.org/> |
| Source        | <https://github.com/mRemoteNG/mRemoteNG> |
| Download      | <https://github.com/mRemoteNG/mRemoteNG/releases> (check stable/prerelease status and requirements) |
| Install       | Use the installer or portable package from the project's releases. |

## OpenSSH

You can launch [OpenSSH](https://github.com/PowerShell/Win32-OpenSSH/releases) as an **external tool** instead of using the built-in [PuTTYNG](https://github.com/mRemoteNG/PuTTYNG) SSH session. This does not replace mRemoteNG's internal SSH engine; console/window integration depends on the external program and mRemoteNG version.

Install the Windows **OpenSSH Client** optional feature or another supported OpenSSH distribution first. Check the executable location with `Get-Command ssh.exe` in PowerShell.

Create a new external program with the following parameters:

- Name: OpenSSH
- Path: `C:\Windows\System32\OpenSSH\ssh.exe` (adjust to the actual installation)
- Arguments: `-p %PORT% -l "%USERNAME%" -- "%HOSTNAME%"`
- Working directory: your actual user-profile directory (for example `C:\Users\YourName`), or leave it blank

Then select **External Program** for the connection and choose **OpenSSH**. Set the connection's port to the SSH port (normally `22`) and supply the intended username/hostname. mRemoteNG substitutes `%PORT%`, `%USERNAME%`, and `%HOSTNAME%`; these are not PowerShell expressions. `$env:USERPROFILE` is not a literal working-directory path.

On 64-bit Windows, a 32-bit mRemoteNG process may need `C:\Windows\Sysnative\OpenSSH\ssh.exe` to avoid System32 filesystem redirection. Use SSH keys/agent or the client's password prompt; do not put `%PASSWORD%` in command arguments. See [external-tool variables](https://mremoteng.readthedocs.io/en/latest/user_interface/external_tools.html).

![mRemoteNG](_mRemoteNG.webp)
