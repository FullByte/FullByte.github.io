---
date: 2023-12-22
modified: 2023-12-28
description: OpenSSH installation, key authentication, forwarding and configuration examples.
tags:
- Tech
- Tools
---

# SSH

| What    | Where                                                                                      |
|---------|--------------------------------------------------------------------------------------------|
| Docs    | <https://man.openbsd.org/ssh.1>                                                            |
| OpenSSH | <https://www.openssh.com>                                                                  |
| Windows | <https://learn.microsoft.com/windows-server/administration/openssh/openssh_install_firstuse> |

Some SSH Tools:

- <https://github.com/jtesta/ssh-audit>

## Install and Configure

Windows 10/11 and supported Windows Server versions. Installation, service and firewall changes require an elevated PowerShell session. Install only the client for outbound SSH; the server is optional and enables inbound access.

### Install SSH

View Options: ```Get-WindowsCapability -Online | ? Name -like 'OpenSSH*'```

Install the client, and only if needed the server:

``` ps1
Add-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0
Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0
```

Skip capabilities already installed. Windows Server 2025 includes OpenSSH by default; enabling its service is separate from installation. Windows 10 instructions are historical unless you have a supported update channel.

### Configure SSH

``` ps1
Start-Service sshd
Set-Service -Name sshd -StartupType 'Automatic'
```

### Firewall settings

The installer normally creates `OpenSSH-Server-In-TCP`. Inspect it before adding anything:

``` ps1
Get-NetFirewallRule -Name OpenSSH-Server-In-TCP
```

If the rule is missing, create it once. Replace the example private subnet and network profiles with those appropriate to your authorized clients; this intentionally does not allow everyone on every profile:

``` ps1
New-NetFirewallRule -Name OpenSSH-Server-In-TCP -DisplayName 'OpenSSH Server (TCP 22)' `
  -Enabled True -Direction Inbound -Protocol TCP -Action Allow -LocalPort 22 `
  -Profile Private,Domain -RemoteAddress 10.20.30.0/24
```

## Login

Log in to `server` as `user` with the private key `private.key`. An encrypted key prompts for its passphrase unless an agent already holds it. Verify the server's host-key fingerprint over a trusted independent channel before accepting it:

``` sh
ssh -i private.key user@server
```

OpenSSH considers configured/default identity files and keys offered by an agent. Modern default identities include Ed25519, ECDSA and RSA; DSA is obsolete. `-i` selects an identity but does not by itself exclude agent keys; use `IdentitiesOnly=yes` when you want only configured identities.

Use `-L` for local forwarding. This binds only local loopback port 3000 and connects to `localhost:3000` **as seen by the SSH server**. `-N -T` runs a forwarding-only connection; startup failures are reported:

``` sh
ssh -N -T -o ExitOnForwardFailure=yes -L 127.0.0.1:3000:localhost:3000 user@server
```

`ExitOnForwardFailure` does not guarantee that the eventual target service is reachable. Stop a forwarding-only connection with `Ctrl+C`.

## Configuration

Edit ~/.ssh/config for multiple SSH Hops

``` sshconfig
Host bastion
    HostName bastion.example.com
    User bastion-user

Host server
    HostName server.local.lan
    User server-user
    ProxyJump bastion
```

On the server, add per-key restrictions in `~/.ssh/authorized_keys`. This example requires a real public-key value and a reviewed forced-command program; `restrict` disables PTY and forwarding features for this key:

``` txt
restrict,from="10.20.30.0/24,192.0.2.77",command="/usr/local/bin/whatever" ssh-ed25519 REPLACE_WITH_PUBLIC_KEY_BASE64
```

The source addresses are those seen by the server (possibly after NAT). These restrictions apply to this entry, not to every alternative login method for the account. A forced-command wrapper must validate any use of `SSH_ORIGINAL_COMMAND`.

Create Secure SSH Key

``` sh
ssh-keygen -o -a 100 -t ed25519
```

Add Key to remote server

``` sh
ssh-copy-id -i ~/.ssh/id_ed25519.pub username@remote
```

## Security

### Server Hardening

The original recipe targeted Ubuntu 22.04 LTS; OpenSSH and distribution defaults change. Keep the system patched, verify key-based administrator access and keep a second session/console available before changing server policy. Administrative commands below require root.

Do **not** delete healthy host keys as a routine hardening step: rotation changes the server identity and triggers client warnings. If rotation is genuinely required, stage new keys under different filenames, preserve backups and arrange trusted fingerprint distribution:

```sh
umask 077
ssh-keygen -t rsa -b 4096 -f /etc/ssh/ssh_host_rsa_key.new -N ""
ssh-keygen -t ed25519 -f /etc/ssh/ssh_host_ed25519_key.new -N ""
```

These only create staged files; they do not install/activate the replacements. Unencrypted host keys are intentional for unattended daemon startup and must be protected by filesystem permissions.

Filtering small finite-field Diffie-Hellman groups is an optional, policy-specific step, not a change to Curve25519/hybrid exchanges. Create a candidate file for review, rather than immediately overwriting the installed moduli:

```sh
awk '$5 >= 3071' /etc/ssh/moduli > /etc/ssh/moduli.filtered
test -s /etc/ssh/moduli.filtered
```

A failed `test` means stop; do not install an empty candidate. Consult your installed `moduli(5)` and distribution policy before replacing the file, and retain a backup.

If intentionally selecting existing RSA/Ed25519 host keys, edit `sshd_config` rather than relying on a fragile substitution:

``` txt
HostKey /etc/ssh/ssh_host_ed25519_key
HostKey /etc/ssh/ssh_host_rsa_key
```

Normally prefer the vendor-maintained algorithm defaults. The old pasted allowlist included version/build-specific GSS algorithms and could prevent startup. Inspect effective settings before considering a policy-specific allowlist:

``` bash
set -o pipefail
sshd -T | grep -E '^(kexalgorithms|ciphers|macs|hostkeyalgorithms) '
```

Validate before reloading the Ubuntu service, then test a **new** connection before closing the existing one. Ensure the main configuration actually includes any drop-in directory; earlier matching settings may take precedence:

```sh
sshd -t && systemctl reload ssh
```

### Client Config

During public-key authentication a server can observe candidate public keys offered by the client, including agent identities. SSH does not scan every key file on disk or send private keys. Too many candidates can also exhaust a server's authentication-attempt limit.

To offer only explicit per-host identity files, place specific hosts **before** general defaults. OpenSSH normally uses the first obtained value for scalar options; `IdentityFile` entries are additive:

``` sshconfig
Host github.com
    User git
    IdentityFile ~/.ssh/github_ed25519

Host *
    IdentitiesOnly yes
    IdentityFile none
```

`IdentityFile none` prevents loading the default identity filenames; it does not cancel the explicit GitHub identity. Unlisted key-only hosts need their own entry. This deliberately changes automatic identity selection, so do not apply it blindly to an existing setup.

Some additional settings, with the historical [Mozilla guide](https://infosec.mozilla.org/guidelines/openssh) as background rather than a current algorithm policy:

```txt
Host *
# Hash hostname/address fields; this is not encryption of known_hosts.
HashKnownHosts yes
ForwardAgent no
# Leave algorithm lists at maintained defaults unless a policy requires otherwise.
```

Hashing applies to newly written entries; `ssh-keygen -H -f ~/.ssh/known_hosts` converts an existing file and leaves a `.old` backup containing unhashed names. Hashes can still be guessed against candidate hostnames. Agent forwarding grants access to the agent's signing capability; do not enable it globally.

The algorithms supported by a particular OpenSSH version can be listed with the following commands:

```sh
ssh -Q cipher
ssh -Q cipher-auth
ssh -Q mac
ssh -Q kex
ssh -Q key
```

`-Q` lists supported algorithms, not the subset enabled by your effective configuration. Inspect a target without connecting using `ssh -G server`.

### Server Config

A minimal policy example, not a universal drop-in. First verify that a non-root administrator can log in with a key and use sudo. Keep algorithm defaults and inspect actual host-key paths on the target OS:

```txt
# Supported HostKey algorithms by order of preference.
HostKey /etc/ssh/ssh_host_ed25519_key
HostKey /etc/ssh/ssh_host_rsa_key
# Password based logins are disabled - only public key based logins are allowed.
AuthenticationMethods publickey
PubkeyAuthentication yes
PasswordAuthentication no
KbdInteractiveAuthentication no

# LogLevel VERBOSE logs user's key fingerprint on login. Needed to have a clear audit track of which key was using to log in.
LogLevel VERBOSE

# Log sftp level file access (read/write/etc.) that would not be easily logged otherwise.
Subsystem sftp internal-sftp -f AUTHPRIV -l INFO

# Root login is not allowed for auditing reasons. This is because it's difficult to track which process belongs to which root user:
#
# On Linux, user sessions are tracking using a kernel-side session id, however, this session id is not recorded by OpenSSH.
# Additionally, only tools such as systemd and auditd record the process session id.
# On other OSes, the user session id is not necessarily recorded at all kernel-side.
# Using regular users in combination with /bin/su or /usr/bin/sudo ensure a clear audit track.
PermitRootLogin no
```

Replace an existing `Subsystem sftp` directive instead of appending a duplicate. `internal-sftp` avoids distro-specific executable paths. `LogLevel VERBOSE` logs key fingerprints and session information, not every shell command; protect and retain logs appropriately. Validate with `sshd -t`, inspect conditional policy with `sshd -T -C user=USER,host=HOST,addr=CLIENT_IP`, and test before disconnecting.

## SSH Escape Sequences

With an interactive PTY, press `Enter`, then `~?` to list the installed client's escape sequences. The exact set varies by version; `~C` is disabled by default in recent OpenSSH unless `EnableEscapeCommandline` is enabled.

``` txt
 ~.   - terminate connection (and any multiplexed sessions)
 ~B   - send a BREAK to the remote system
 ~C   - open a command line
 ~R   - request rekey
 ~V/v - decrease/increase verbosity (LogLevel)
 ~^Z  - suspend ssh
 ~#   - list forwarded connections
 ~&   - background ssh (when waiting for connections to terminate)
 ~?   - this message
 ~~   - send the escape character by typing it twice
(Note that escapes are only recognized immediately after newline.)
```

## Creating an SSH key

- Generate a key: `ssh-keygen -t ed25519 -a 100 -f ~/.ssh/id_ed25519`
- Generate a key in the current directory: `ssh-keygen -t ed25519 -a 100 -f "$PWD/renameme"`
- Generate a key with a given name: `ssh-keygen -t ed25519 -a 100 -f "$PWD/deploy_key_1" -C deploy_key_1`

Choose a strong passphrase and a fresh filename. `-a` strengthens protection of an encrypted key; it has no benefit with an empty passphrase. Unencrypted deployment keys are an explicit automation tradeoff, requiring narrow scope and protected storage.

### Creating an SSH key for Github

``` sh
mkdir -p ~/.ssh
chmod 700 ~/.ssh
ssh-keygen -t ed25519 -a 100 -C "GitHub key" -f ~/.ssh/github_ed25519
chmod 600 ~/.ssh/github_ed25519
```

Add **only `github_ed25519.pub`** in GitHub's account SSH-key settings (or as a deliberately scoped deploy key). GitHub does not accept `ssh-copy-id`; that command is for SSH servers/accounts you administer.

Add this to `~/.ssh/config`, before broader `Host *` defaults:

``` sshconfig
Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/github_ed25519
    IdentitiesOnly yes
```

On Unix/Git Bash, use an existing agent or, if needed, start one for this shell:

``` sh
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/github_ed25519
ssh -T git@github.com
```

Native Windows uses the OpenSSH `ssh-agent` service rather than this shell setup. GitHub's successful authentication test reports that shell access is unavailable and exits with status **1**; verify the greeting, not just a zero exit code.

Get public keys published by a GitHub user. This is a public-key listing, not independent proof of a person's identity:

```sh
curl --fail --silent --show-error --output fullbyte-github.key https://github.com/fullbyte.keys
ssh-keygen -l -E sha256 -f fullbyte-github.key
```

Historical example output (published keys may change):

``` txt
256 SHA256:GsiF6Lligv7mFffk8WYLjhIpa4kgjxnfjHD4HXfgmi0 no comment (ED25519)
```

## Helpful commands

Add `-v`, `-vv` or `-vvv` for more output details.

- Change Password: ```ssh-keygen -p -f C:\Users\0xfab1\.ssh\id_ed25519```
- Forward Multiple Ports Over SSH: `ssh -N -T -o ExitOnForwardFailure=yes -L 127.0.0.1:3000:localhost:3000 -L 127.0.0.1:9009:localhost:9009 dev@server.example.com`
- Test SSH (e.g. to gitlab): ```ssh -vT git@gitlab.com```
- Close stuck SSH session: Press: ```Enter``` then ```~``` then ```.```
- Get SSH key fingerprint: `ssh-keygen -l -E sha256 -f ~/.ssh/my-ssh-key.pub`
- Get server fingerprints (unverified until checked independently): `ssh-keyscan sshtest.0xfab1.net | ssh-keygen -l -E sha256 -f -`
- Generate SSHFP DNS entries from a server's actual host public key: `ssh-keygen -r sshtest.0xfab1.net -f /etc/ssh/ssh_host_ed25519_key.pub`
- Get SSHFP entries: ```ssh-keyscan -D sshtest.0xfab1.net```
- Get specific SSHFP entries: `ssh-keyscan -D -t ecdsa,ed25519 sshtest.0xfab1.net`
- Read SSHFP DNS entries: ```dig @localhost sshtest.0xfab1.net sshfp +noall +answer +dnssec```
- Login and check SSHFP (requires DNSSEC): ```ssh -i sshtest_key.pem -o VerifyHostKeyDNS=yes fabian@sshtest.0xfab1.net```

`ssh-keyscan` does not authenticate the server; do not blindly append its output to `known_hosts`. `dig +dnssec` requests DNSSEC records but does not itself validate them. Automatic SSHFP trust requires secure DNSSEC validation through a trusted resolver and client support; insecure records are not equivalent to verified host identity.

## Restart SSHD

Different options to restart the SSH daemon for various OS:

Service names vary by installation. Validate configuration first; a reload is usually enough for supported configuration changes. Legacy commands below may require root or sudo. `kill -HUP` asks a running daemon to reload/re-exec and is not a generic full service restart.

| OS         | native/old                         | using service            | using systemd                       |
|------------|------------------------------------|--------------------------|-------------------------------------|
| CentOS     |                                    | service sshd restart     | sudo systemctl restart sshd         |
| RHEL       |                                    | service sshd restart     | sudo systemctl restart sshd         |
| Fedora     |                                    | service sshd restart     | sudo systemctl restart sshd         |
| Redhat     | /etc/init.d/sshd restart           | service sshd restart     | sudo systemctl restart sshd         |
| Alma       |                                    | service sshd restart     | sudo systemctl restart sshd         |
| Rocky      |                                    | service sshd restart     | sudo systemctl restart sshd         |
| Debian     | /etc/init.d/ssh restart            | sudo service ssh restart | sudo systemctl restart ssh          |
| Ubuntu     | /etc/init.d/ssh restart            | sudo service ssh restart | sudo systemctl restart ssh          |
| Mint       | /etc/init.d/ssh restart            | sudo service ssh restart |                                     |
| FreeBSD    | doas /etc/rc.d/sshd restart        |                          |                                     |
| UNIX       | kill -HUP $(cat /var/run/sshd.pid) |                          |                                     |
| OpenSUSE   |                                    |                          | sudo systemctl restart sshd         |
| SUSE       |                                    |                          | sudo systemctl restart sshd         |
| Arch Linux |                                    |                          | sudo systemctl restart sshd.service |
