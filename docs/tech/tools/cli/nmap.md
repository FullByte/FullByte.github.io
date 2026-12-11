---
date: 2023-12-22
modified: 2023-12-22
description: Install Nmap from packages or a verified source release.
tags:
- Tech
- Tools
---

# Nmap

| What          | Where |
|---------------|-------|
| Official Page | <https://nmap.org/> |
| Source        | <https://github.com/nmap/nmap> (official mirror) |
| Documentation | <https://nmap.org/book/man.html> |
| Download      | <https://nmap.org/download.html> |

Nmap discovers hosts and services and supports port scanning and service identification. Scan only systems you own or have explicit permission to test; results are not proof that a service is safe or vulnerable.

Prefer a maintained distribution package on Debian/Ubuntu:

``` sh
sudo apt update
sudo apt install nmap
nmap --version
```

On Windows, use the official installer and follow its Npcap guidance. Raw-packet scanning can require capture-driver support and elevated privileges; do not assume every scan mode works as an ordinary user.

For a source build on Unix, first install the compiler, make and other dependencies listed in the [source installation guide](https://nmap.org/book/inst-source.html). The original 7.93 example is historical; the following pins 7.993, listed as stable in December 2026. Check the official download page for later releases.

Before running this in a fresh working directory, obtain and independently verify the project's signing key following the [download-integrity instructions](https://nmap.org/book/install.html#inst-integrity). Missing keys or rejected signatures are reasons to stop, not to disable verification.

``` bash
set -euo pipefail
version=7.993
curl --fail --location --output "nmap-$version.tar.bz2" "https://nmap.org/dist/nmap-$version.tar.bz2"
curl --fail --location --output "nmap-$version.tar.bz2.asc" "https://nmap.org/dist/sigs/nmap-$version.tar.bz2.asc"
gpg --verify "nmap-$version.tar.bz2.asc" "nmap-$version.tar.bz2"
tar -xjf "nmap-$version.tar.bz2"
cd "nmap-$version"
./configure --prefix="$HOME/.local"
make
make install
"$HOME/.local/bin/nmap" --version
```

This installs into your user prefix rather than overwriting system packages; make sure the intended executable is on `PATH`. Check `nmap --help` and the reference guide before choosing scan options. Do not run service detection or NSE scripts against third-party systems merely to try an example.
