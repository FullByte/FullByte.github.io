---
date: 2023-12-22
modified: 2023-12-22
description: Authorized network/web enumeration and isolated setup for repository and cloud assessment tools.
tags:
- Tech
- Tools
---

# Information Gathering

Active enumeration requires explicit authorization for the targets, request volume, and time window. Validate findings manually; access-denied or empty results are not proof that a service/resource does not exist.

## Network

### Nmap

#### Scan a network

([MAN pages](https://nmap.org/book/man.html) and [scripts](https://nmap.org/nsedoc))

Press `v` during an interactive scan to increase verbosity.

- In Bash, first set `IP="192.0.2.10"` to your authorized lab host (this documentation address is only a placeholder).
- Service/version detection with default scripts: `nmap -sC -sV "$IP"` (not a simple ping scan; scripts can send active application requests).
- Enumerate SMB shares/users where permitted: `nmap -p 445 --script=smb-enum-shares,smb-enum-users "$IP"`.

[Ncat](https://nmap.org/ncat/) is Nmap's connection/listener utility, not a port scanner. Its syntax differs from some `nc` variants.

#### Scan MYSQL users

`mysql-info` retrieves service metadata; `mysql-users` requires suitable authentication/permissions. `mysql-enum` is an intrusive, version-specific username-guessing script, not a reliable modern user listing. The historical combined example below requires that broader scope:

```sh
nmap -sV --script=mysql-info.nse,mysql-users.nse,mysql-enum.nse "$IP" -p 3306
```

#### Scan SMB

Attempts to obtain OS/host/domain/time information over SMB (TCP 445 or 139). Anonymous sessions may be denied, and reported metadata is not guaranteed to identify the host OS correctly.

``` sh
nmap --script smb-os-discovery -p 139,445 "$IP"
```

Attempts user enumeration over SMB/MSRPC; permissions, server version, and protocol configuration limit the results. It does not guarantee discovery of all accounts.

``` sh
nmap --script smb-enum-users -p 139,445 "$IP"
```

#### SSH Auth

Probes the authentication methods offered for the supplied username; this can be logged as an authentication attempt and may vary by account.

``` sh
nmap -p 22 --script ssh-auth-methods --script-args="ssh.user=<username>" "$IP"
```

### Dnscan

Wordlist-based DNS subdomain scanner. Zone-transfer attempts and recursive lookups are active enumeration, even when they do not contact the discovered web services.

``` sh
git clone https://github.com/rbsec/dnscan "$HOME/dnscan"
python3 -m venv "$HOME/dnscan/.venv"
"$HOME/dnscan/.venv/bin/python" -m pip install -r "$HOME/dnscan/requirements.txt"
```

Run example:

``` sh
"$HOME/dnscan/.venv/bin/python" "$HOME/dnscan/dnscan.py" -d dev-%%.example.org
```

`%%` is this tool's supported insertion point, not a shell variable. Use a domain in scope; the virtual environment isolates `dnspython`/`netaddr` without `sudo pip`.

## Website

Always check `robots.txt` :) It can reveal paths, but is advisory crawler guidance, not access control or permission to test those paths.

### GoBuster

Find dirs that work

- Source: <https://github.com/OJ/gobuster>
- Install: ```sudo apt-get install gobuster```

Example:

``` sh
gobuster dir -w /usr/share/dirbuster/wordlists/directory-list-2.3-medium.txt -u http://10.10.112.131
gobuster dir -w /usr/share/seclists/Discovery/Web-Content/big.txt -u http://10.10.225.77
gobuster dir -w /usr/share/wordlists/dirb/common.txt -u http://10.10.225.77
```

These are historical private lab hosts. Verify the wordlist exists, include the URL scheme, and limit concurrency/rate appropriately. Wildcard responses and redirects can produce misleading results; do not disable TLS verification merely to hide certificate errors.

### Dirbuster

[dirbuster](https://gitlab.com/kalilinux/packages/dirbuster)

Historical Java directory-enumeration tool. Its `-r` option disables recursion in supported builds; check your installed help. Current alternatives include Gobuster. Less recursion reduces coverage as well as runtime.

## Database

Database metadata enumeration and injection testing have different effects; an exposed service is not permission to access its data.

## SQLMap

[sqlmap](https://sqlmap.org/) automates SQL-injection testing; it is not a generic database inventory tool. Use only explicitly approved parameters/targets and avoid data extraction or modifying checks unless the assessment permits them.

## Social

### Reposcanner

``` sh
git clone https://github.com/dionach/reposcanner "$HOME/reposcanner"
python3 -m venv "$HOME/reposcanner/.venv"
"$HOME/reposcanner/.venv/bin/python" -m pip install GitPython
```

Run example:

``` sh
"$HOME/reposcanner/.venv/bin/python" "$HOME/reposcanner/reposcanner.py" -r https://github.com/FullByte/FullByte.github.io
```

Historical repository-secret scanner; check its current runtime/dependencies before use. Scan only authorized repositories and protect findings. A secret removed from the latest file can remain in Git history and may require revocation.

### Photon (web crawler)

<https://github.com/s0md3v/Photon>

Crawler/OSINT project; review its module behavior, URL scope, and external-service use before running. Crawling is active traffic, not an assurance that every collected URL may be security-tested.

## Cloud

### ScoutSuite (AWS, Azure, GCP)

See the [supported-runtime setup](https://github.com/nccgroup/ScoutSuite/wiki/Setup). This example assumes a compatible `python3.11` interpreter is installed and creates a user-local environment/wrapper:

```bash
(
set -euo pipefail
for target in "$HOME/.local/share/scoutsuite-venv" "$HOME/.local/bin/scout.sh"; do
    if [[ -e "$target" || -L "$target" ]]; then
        printf 'Refusing to replace existing path: %s\n' "$target" >&2
        exit 1
    fi
done
python3.11 -m venv "$HOME/.local/share/scoutsuite-venv"
"$HOME/.local/share/scoutsuite-venv/bin/python" -m pip install scoutsuite
mkdir -p "$HOME/.local/bin"
set -C # Refuse to replace an existing wrapper.
cat <<'EOT' > "$HOME/.local/bin/scout.sh"
#!/bin/sh
exec "$HOME/.local/share/scoutsuite-venv/bin/scout" "$@"
EOT
chmod +x "$HOME/.local/bin/scout.sh"
)
```

The quoted heredoc preserves `"$@"` for invocation time; no activation or unconditional Azure CLI installation is needed. Invoke `"$HOME/.local/bin/scout.sh" --help`, or add that directory to your user PATH deliberately. Use a least-privilege authorized identity for the selected provider. Reports contain cloud configuration and can expose sensitive identifiers/settings; store them privately.

### Prowler (AWS)

Prowler is no longer AWS-only; the maintained project supports additional providers including Azure and GCP. Use [current installation/provider guidance](https://github.com/prowler-cloud/prowler), not the old Bash-era clone plus unrelated global packages.

For a release supporting Python 3.12, with that interpreter and `pipx` already installed:

```sh
pipx install --python python3.12 prowler
prowler --help
```

Provider credentials/permissions must be configured separately. An audit report is not a certification and remediation commands can change resources; do not run them implicitly.
