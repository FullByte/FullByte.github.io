---
date: 2023-12-22
modified: 2023-12-22
description: If you want to automate data transfers using WinSCP, you can use scripting.
tags:
- Tech
- Tools
---

# WinSCP

| What          | Where                |
|---------------|----------------------|
| Official Page | <https://winscp.net> |

## Script Examples

If you want to automate data transfers using WinSCP, you can use scripting.

The `text` blocks below are **WinSCP script files**, not Bash or PowerShell. Examples using `MySession` require a saved session with that exact name, available to the Windows account running the job. Verify its SSH host key and configure authentication first; scheduled tasks do not inherit another user's saved sessions.

### Basic Example

Here's a basic example of how you can write a script to transfer files:

Create a text file (e.g., myscript.txt), encoded as UTF-8 or UTF-16 **with a BOM**, with the following content:

```text
option batch abort
# Disable overwrite confirmations that conflict with the previous
option confirm off
# Connect using a stored session (replace 'MySession' with your session name)
open MySession
# Change remote directory
cd /path/to/remote/directory
# Download file to the local directory
get -transfer=binary "remote-file.txt" "C:\local\path\"
# Disconnect
close
# Exit WinSCP
exit
```

Use the WinSCP command-line interface to run the script:

```bat
winscp.com /script="path\to\myscript.txt" /log="path\to\log.log"
if errorlevel 1 exit /b 1
```

Logging:
Use `/log` to diagnose failures and protect logs from unauthorized access. With `batch abort`, check the executable's exit code: 0 means normal completion, 1 means an interrupted/error operation. `option confirm off` allows overwriting destination files; it is not an integrity check.

### Uploading Files with a Specific Extension

If you want to upload only .txt files from a local directory to a remote directory:

```text
option batch abort
option confirm off
option failonnomatch on
open MySession
lcd "C:\local\path"
cd /remote/path
put *.txt
close
exit
```

### Synchronizing Directories

To synchronize a local directory with a remote directory (uploads new and updated files):

```text
option batch abort
option confirm off
open MySession
lcd "C:\local\path"
cd /remote/path
synchronize remote -preview -criteria=time,size "C:\local\path" "/remote/path"
close
exit
```

Review the preview, then remove `-preview` to transfer. This is nondeleting unless you explicitly add `-delete` or `-mirror`. Size-only comparison misses same-size edits; time/size can also miss changes with preserved timestamps. Check content independently or use supported checksum comparison where appropriate.

### Handling Errors

For required transfers, keep `option batch abort`. The following **best-effort** example changes prompt handling to Skip/Ignore where available; it does not provide general try/catch or guarantee that every failed command continues:

```text
option batch continue
option confirm off
open MySession
get "/remote/path/nonexistent.txt" "C:\local\path\"
get "/remote/path/existent.txt" "C:\local\path\"
close
exit
```

Ignored/skipped errors can still lead to exit code 0. Do not use this mode to declare a backup complete; inspect transfer results/logs, or use the .NET assembly's `.Check()` for explicit failure handling.

### Conditional File Transfer

Transfer files only if a specific "flag" file exists:

WinSCP scripting has no shell-style `if`, `$?`, or `end`. Use its [.NET assembly from PowerShell](https://winscp.net/eng/docs/library_powershell). After opening a `WinSCP.Session` named `$session`, the conditional operation is:

```powershell
if ($session.FileExists("/remote/path/flag.txt")) {
    $session.GetFiles("/remote/path/data.txt", "C:\local\path\").Check()
} else {
    Write-Host "Flag file is absent; skipping this download."
}
```

See the [complete session initialization and disposal example](https://winscp.net/eng/docs/library_session_fileexists). Set the protocol, credentials, and verified SSH host-key fingerprint; always dispose the session in `finally`.

Use the .NET Framework assembly with Windows PowerShell 5.1, or the Automation package's **`netstandard2.0` assembly with PowerShell 7**. Keep it matched to `winscp.exe`; see the [assembly installation instructions](https://winscp.net/eng/docs/library_install). Loading the Framework DLL into PowerShell 7 can fail at session startup.

### Automating with Passwords

Do not embed passwords in session URLs, command lines, or source control. For unattended password authentication, keep a single-line password file outside the script, readable only by the job account and authorized administrators. The explicit SFTP connection below also works with `/ini=nul`, avoiding dependence on saved sessions:

```text
option batch abort
option confirm off
open sftp://username@sftp.example.com/ -hostkey="ssh-ed25519 255 SHA256:REPLACE_WITH_VERIFIED_FINGERPRINT" -password="C:\Secrets\sftp-password.txt" -passwordsfromfiles
lcd "C:\local\path"
cd /remote/path
put uploadfile.txt
close
exit
```

Replace the hostname/user/fingerprint with independently verified server details. Never use `-hostkey=*` to suppress verification. Plain FTP exposes credentials and file contents; if FTP is required, use properly verified FTPS instead. Protect SSH private keys/passphrases if using key-based authentication.

### Deleting Files After Successful Transfer

**Destructive, opt-in:** `put -delete` removes each successfully uploaded local file, even if a later upload fails. It is not an atomic move or a backup strategy. Prefer ordinary `put` and retain the source until you have verified the destination and recovery requirements.

```text
option batch abort
option confirm off
option failonnomatch on
open MySession
lcd "C:\local\path"
cd /remote/path
put -delete "*.txt"
close
exit
```
