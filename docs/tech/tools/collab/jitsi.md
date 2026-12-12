---
date: 2023-12-22
modified: 2023-12-22
description: Install Jitsi Meet on a supported Linux server with DNS, TLS, firewall rules, and authenticated meeting creation.
tags:
- Tech
- Tools
---

# Jitsi Meet

| What          | Where                                 |
|---------------|---------------------------------------|
| Official Page | <https://meet.jit.si/>                |
| Source        | <https://github.com/jitsi/jitsi-meet> |
| Documentation | <https://jitsi.github.io/handbook/>   |

## Setup Server

- Use a dedicated supported server: current upstream supports **Ubuntu 24.04+ or Debian 12+**. Follow the [current installation guide](https://jitsi.github.io/handbook/docs/devops-guide/devops-guide-quickstart/) for package changes.
- Point a DNS `A` record such as `jitsi.example.com` at the server/router's **actual public IP**. `10.11.12.13` is a private address, not a public IP.
- If behind NAT, forward the required ports to the server's private address; DNS alone does not do this. Configure Videobridge's advertised addresses if automatic NAT discovery does not work.
- An optional local hostname mapping belongs in `/etc/hosts`, not `/etc/host`; it does not replace public DNS.
- Plan OS updates and check for existing web servers/port conflicts before installation.

Install prerequisites, including the upstream-required OpenJDK 17. On Ubuntu, enable `universe`; this repository command does not apply to Debian:

``` sh
sudo apt update
sudo apt install curl gnupg ca-certificates nginx-full openjdk-17-jre-headless
# Ubuntu only:
sudo apt install software-properties-common
sudo add-apt-repository universe
sudo apt update
```

Use a fresh working directory for the downloaded repository files. First add the current [Prosody repository](https://prosody.im/download/package_repository), whose signing key changed in August 2025. Review the downloaded source definition before installing it:

``` sh
curl --fail --show-error --location "https://prosody.im/downloads/repos/$(lsb_release -sc)/prosody.sources" --output prosody.sources
```

After reviewing it and ensuring no duplicate older Prosody repository entries conflict:

``` sh
sudo install -m 0644 prosody.sources /etc/apt/sources.list.d/prosody.sources
```

Download and inspect Jitsi's public key, then dearmor it and install a repository-specific keyring. Inspection parses the key; it is not independent verification of the publisher's identity:

``` sh
curl --fail --show-error --location https://download.jitsi.org/jitsi-key.gpg.key --output jitsi-key.asc
gpg --show-keys --with-fingerprint jitsi-key.asc
```

Proceed only after the download succeeded and the key/source match the official installation guidance:

``` sh
gpg --dearmor --output jitsi-keyring.gpg jitsi-key.asc &&
sudo install -m 0644 jitsi-keyring.gpg /usr/share/keyrings/jitsi-keyring.gpg
echo 'deb [signed-by=/usr/share/keyrings/jitsi-keyring.gpg] https://download.jitsi.org stable/' | sudo tee /etc/apt/sources.list.d/jitsi-stable.list > /dev/null
sudo apt update
```

Review host/provider/router rules. Allow your **actual SSH port** before enabling UFW on a remote server; keep a recovery console and test a second SSH session. Do not blindly change an existing firewall policy. These are the usual ports for a standard deployment:

``` sh
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw allow 10000/udp
sudo ufw allow 22/tcp
sudo ufw allow 3478/udp
sudo ufw allow 5349/tcp
```

Enable UFW only after reviewing the rules and confirming management access:

``` sh
sudo ufw enable
sudo ufw status numbered
```

Port 10000/UDP carries media; 80/443 TCP serve certificate validation and HTTPS. Coturn uses 5349/TCP for fallback and optionally 3478/UDP for STUN. A working landing page does not prove media connectivity.

## Install jitsi

Install Jitsi and enter its FQDN, such as `jitsi.example.com`, and choose a certificate option. Current upstream excludes the recommended `luarocks` package to avoid pulling in Lua 5.1, which current Prosody does not support:

``` sh
sudo apt install jitsi-meet luarocks-
```

The trailing `-` asks APT not to install `luarocks` (and to remove it if already installed); review the transaction before accepting it.

Prefer a trusted Let's Encrypt certificate during installation. If an older installation used a self-signed certificate and provides this helper, use it after DNS and port 80 are working:

``` sh
sudo /usr/share/jitsi-meet/scripts/install-letsencrypt-cert.sh
```

Open `https://jitsi.example.com` and test a meeting with at least three participants from different networks to exercise Videobridge, not just a peer-to-peer call. Self-signed certificates cause browser warnings and are not accepted by the mobile apps.

## Config Jitsi

By default, reachable installations may allow anyone to create meetings. For **new deployments**, upstream now recommends [JWT authentication](https://jitsi.github.io/handbook/docs/devops-guide/authentication/).

The steps below preserve the **legacy secure-domain setup for existing deployments**; upstream marks this method deprecated. Back up configuration files and merge settings into the existing sections, rather than replacing the generated configuration.

Edit as root `nano /etc/prosody/conf.avail/[your-hostname].cfg.lua` and:

- Inside the main `VirtualHost "jitsi.example.com"`, replace its anonymous authentication (`jitsi-anonymous` in newer packages, `anonymous` in older ones) with `authentication = "internal_hashed"`.
- Add a separate guest VirtualHost using `guest.` plus the current Jitsi FQDN:

    ``` lua
    VirtualHost "guest.jitsi.example.com"
        authentication = "jitsi-anonymous"
        c2s_require_encryption = false
    ```

The domain of the guest VirtualHost is internal only. There is no need to update your DNS for `guest.jitsi.example.com`.

Edit the **web client's** `/etc/jitsi/meet/[your-hostname]-config.js`, adding `anonymousdomain` inside the existing `hosts` object (including the required comma):

``` js
var config = {
    hosts: {
        domain: 'jitsi.example.com',
        anonymousdomain: 'guest.jitsi.example.com'
    }
};
```

This is a minimal structural example, not a replacement for the full file. Also enable authentication in the actual [Jicofo](https://github.com/jitsi/jicofo) configuration, `/etc/jitsi/jicofo/jicofo.conf`. Add the `authentication` block inside the existing `jicofo` block:

``` hocon
jicofo {
  authentication {
    enabled = true
    type = XMPP
    login-url = "jitsi.example.com"
  }
}
```

Create an account with an interactive password prompt instead of exposing its password as a shell argument:

``` sh
sudo prosodyctl adduser fab1@jitsi.example.com
sudo prosodyctl check config
sudo nginx -t
```

Only after checks succeed, restart the affected services:

``` sh
sudo systemctl restart prosody jicofo jitsi-videobridge2
```

Verify an unauthenticated browser cannot create a new room, an authenticated account can, and guests can join that room. Authenticated creation does not mean every participant is authenticated; use lobby/room controls if that is required.
