---
date: 2023-12-22
modified: 2025-09-05
description: Debian WireGuard key generation, split-tunnel peer addressing, service lifecycle, and DNS caveats.
tags:
- Tech
- Tools
---

# Wireguard

| What          | Where                        |
|---------------|------------------------------|
| Official Site | <https://www.wireguard.com/> |
| Ubuntu        | `sudo apt install wireguard` |

## Links

Third-party installer: <https://github.com/angristan/wireguard-install>. Review/pin its source before any root execution; it changes network/firewall configuration. The [official quick start](https://www.wireguard.com/quickstart/) and [`wg-quick` manual](https://git.zx2c4.com/wireguard-tools/about/src/man/wg-quick.8) explain the underlying configuration.

## Debian: Install and Configure

Install Wireguard

``` sh
sudo apt-get update
sudo apt-get install -y wireguard
```

Generate a **WireGuard** key pair, not an SSH key pair. This creates a new private workspace and refuses an existing directory rather than silently replacing active keys:

```bash
(
set -euo pipefail
umask 077
mkdir "$HOME/.wireguard"
cd "$HOME/.wireguard"
wg genkey > privatekey
wg pubkey < privatekey > publickey
)
```

Create Wireguard config file

``` sh
sudo sh -c 'umask 077; exec nano /etc/wireguard/wg0.conf'
```

Example **server** config for a private tunnel subnet (replace both key placeholders, and choose a subnet that does not overlap your networks):

```ini
[Interface]
Address = 10.66.66.1/24
ListenPort = 51820
PrivateKey = REPLACE_WITH_SERVER_PRIVATE_KEY

[Peer]
PublicKey = REPLACE_WITH_CLIENT_PUBLIC_KEY
AllowedIPs = 10.66.66.2/32
```

Protect `/etc/wireguard/wg0.conf` with root ownership/mode 600. Never display/share private keys; exchange only public keys. `Address` is a **tunnel address**, not the server's public endpoint. The server's `AllowedIPs` assigns the client's permitted source addresses and routes to that peer; use a distinct `/32` per client, not a default route for every peer.

Example **client** config:

```ini
[Interface]
Address = 10.66.66.2/24
PrivateKey = REPLACE_WITH_CLIENT_PRIVATE_KEY

[Peer]
PublicKey = REPLACE_WITH_SERVER_PUBLIC_KEY
Endpoint = vpn.example.org:51820
AllowedIPs = 10.66.66.0/24
PersistentKeepalive = 25
```

Replace the endpoint with your server; allow/forward its **UDP** listening port as appropriate. `PersistentKeepalive = 25` is useful for a client behind NAT that needs to remain reachable, not mandatory for every peer. This is a **split tunnel** to the tunnel subnet, not an Internet gateway.

Forwarding to another LAN or the Internet additionally requires intentional forwarding/firewall/routing (and possibly NAT) configuration. A full-tunnel client default route (`0.0.0.0/0`, and IPv6 handling where applicable) is not a substitute for setting up the server gateway/DNS.

Manage the server interface through systemd, including startup:

``` sh
sudo systemctl enable --now wg-quick@wg0
sudo systemctl status wg-quick@wg0
```

Do not also run `wg-quick up wg0` for an interface already managed by that unit. `SaveConfig = true` is intentionally omitted: it can overwrite edits to the file when the interface shuts down.

For a **different**, manually managed client config `/etc/wireguard/US_NE_WG.conf`, turn it on with:

``` sh
sudo wg-quick up US_NE_WG
```

Show interface/peer status:

``` sh
sudo wg show
```

Turn off that manually managed client:

``` sh
sudo wg-quick down US_NE_WG
```

Stop a systemd-managed interface with `sudo systemctl stop wg-quick@wg0` instead. A recent handshake is useful diagnostic evidence, but an idle tunnel can be quiet; test the intended route/service too.

The basic example does not change DNS. If adding `DNS = ...`, `wg-quick` invokes `resolvconf`; use your distribution's compatible resolver integration. Do not blindly start a different DNS manager or create a global `resolvconf` symlink. WireGuard itself does not provide DNS, user/password authentication, or automatic Internet forwarding.
