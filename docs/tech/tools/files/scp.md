---
date: 2023-12-22
modified: 2023-12-22
description: Copy files over SSH and use reviewed WinSCP scripts without embedded passwords.
tags:
- Tech
- Tools
---

# SCP

## File-Transfer with SCP

OpenSSH's `scp` command uses **SFTP over SSH by default since OpenSSH 9.0**. `-O` selects the legacy SCP protocol only when required for compatibility. Verify SSH host keys through a trusted channel; do not disable host-key checking to silence a warning.

Examples use shell-friendly relative paths. Copy a file to the remote user's home directory:

``` sh
scp "./SourceFile" "user@host:TargetFile"
```

Copy a file from the host, or a complete folder with `-r`:

``` sh
scp "user@host:remotefolder/SourceFile" "./SourceFile"
scp -r "user@host:remotefolder" "./TargetFolder"
```

Paths after `host:` are relative to the remote home directory unless absolute. Quote paths containing spaces. Directory nesting differs depending on whether the local destination already exists, and recursive SCP follows symlinks; check the resulting tree. Existing destination files can be overwritten.

Note that if the remote host uses a port other than the default of 22, it can be specified in the command. For example, copying a file from host:

``` sh
scp -P 666 "user@host:directory/SourceFile" "./TargetFile"
```

Use uppercase `-P` for the port; lowercase `-p` preserves times/modes. SSH aliases in `~/.ssh/config` can keep host, user, port, and identity settings out of repeated commands. See the [OpenSSH manual](https://man.openbsd.org/scp).

## WinSCP

| What          | Where |
|---------------|-------|
| Official Page | <https://winscp.net/> |
| Source        | <https://github.com/winscp/winscp> |
| Download      | <https://winscp.net/eng/download.php> |
| Install       | <https://winscp.net/eng/docs/guide_install> |

### Connect OneDrive over WebDAV

**Historical recipe, not a current supported setup.** WinSCP's [OneDrive tracker](https://winscp.net/tracker/2048) states that OneDrive support was removed. The old `d.docs.live.net` approach relied on personal OneDrive and legacy authentication; it is not a general OneDrive for Business/SharePoint connection.

For reference, the old settings were:

- A personal OneDrive URL such as `https://onedrive.live.com/?id=root&cid=0123456789ABCDEF`; the `cid` was an account identifier, not a password.
- A WinSCP WebDAV-over-HTTPS site with host `d.docs.live.net`.
- A remote directory such as `/0123456789ABCDEF`, configured under **Environment > Directories**.
- Microsoft account credentials, historically sometimes an app password for accounts using 2FA.

Do not assume app passwords restore modern OAuth support, disable MFA, or weaken TLS verification. Use the supported OneDrive client or [rclone's OneDrive backend](https://rclone.org/onedrive/) with its current authorization flow instead.

### Script

Use `winscp.com` for the console interface. It accepts commands directly or from a script file. For unattended jobs, provide credentials securely and check the process exit code; an interactive saved session alone is not a reproducible script.

#### Basic Examples

Save this [script](https://winscp.net/eng/docs/scripting) to a file (e.g. WinSCPWebDAVExample.txt)

``` txt
option batch abort
option confirm off
open davs://webdav.example.com/ -username=exampleuser -password="C:\Secrets\webdav-password.txt" -passwordsfromfiles
put "copythisfile.txt" "/path/destination/"
exit
```

Create the password file privately in UTF-8/UTF-16 and restrict its ACLs to the job account. It contains a secret; do not commit it or place the password in the URL/command line. Keep normal HTTPS certificate validation enabled.

Run the script with WinSCP like this from a Windows command prompt:

```cmd
winscp.com /ini=nul /script=WinSCPWebDAVExample.txt
```

You can also run this example as a one-liner as follows:

```cmd
winscp.com /ini=nul /command "option batch abort" "option confirm off" "open davs://webdav.example.com/ -username=exampleuser -password=""C:\Secrets\webdav-password.txt"" -passwordsfromfiles" "put copythisfile.txt /path/destination/" "exit"
```

These two launcher examples use **Windows cmd quoting**, not Bash quoting. `option confirm off` allows overwrites; review transfer destinations before running. WinSCP returns `0` for success and `1` for an error.

#### My settings

I trigger winscp.com in a batch file as follows:

```bat
@echo off
winscp.com /ini=nul /script=myscript.txt
exit /b %ERRORLEVEL%
```

- The old `/rawconfig Interface\SynchronizeParams=4096` workaround is unnecessary for explicit script switches: current `synchronize` supports `-mirror`, which overwrites older matching files, and the separate `-delete`, which removes destination-only files.
- Force scripting mode to start with the [default configuration](https://winscp.net/eng/docs/config#no) with `/ini=nul`

My example script file to upload to a WebDAV server:

```scp
# Settings
option batch abort
option confirm off

# Connect using a protected password file, not a password in the URL
open davs://myfiles.example.com/ -username=user@domain.com -password="C:\Secrets\webdav-password.txt" -passwordsfromfiles

# Set local dir
lcd "L:\o\c\a\l"

# Set remote dir
cd "/www"

# Sync Files
synchronize remote -preview -delete -mirror "L:\o\c\a\l" "/remote/"

# Exit WinSCP
exit
```

`remote` uploads local changes to the remote destination. This example is a **preview**: remove `-preview` only after verifying the local source and proposed remote deletions/overwrites. `-delete` plus an empty or incomplete source can destroy the remote copy; keep an independent backup. See [synchronize](https://winscp.net/eng/docs/scriptcommand_synchronize) for the exact switch semantics.
