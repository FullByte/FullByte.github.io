---
date: 2023-12-22
modified: 2023-12-22
description: Install and authenticate Tailscale, verify tailnet connectivity, and restrict public service exposure safely.
tags:
- Tech
- Tools
---

# Tailscale

| What          | Where |
|---------------|-------|
| Official Page | <https://tailscale.com/> |
| Source        | <https://github.com/tailscale/tailscale> |
| Download      | <https://tailscale.com/download> |
| Install       | <https://tailscale.com/docs/install/linux> |

## Setup

Clients do **not** need identical versions. Keep them supported and updated; particular features can require a minimum version on the participating devices.

On Debian/Ubuntu, first configure the official [stable repository for your actual distribution](https://pkgs.tailscale.com/stable/#linux). Download and review its key/source files before installing them; an unrelated Ubuntu release's repository is not interchangeable. Once that repository is configured, install or update:

```sh
sudo apt-get update && sudo apt-get install tailscale
```

On a systemd installation, ensure the daemon is enabled and running, then authenticate this device into your tailnet:

```sh
sudo systemctl enable --now tailscaled
sudo tailscale up
```

Open the displayed login URL yourself and check the device in the admin console; approval may be required by tailnet policy. Treat login links and auth keys as sensitive. Do not put reusable auth keys into shell history or source files.

Verify local status and connectivity to a device you own:

``` sh
tailscale version
tailscale status
tailscale ip -4
tailscale ping YOUR_PEER_NAME_OR_TAILSCALE_IP
```

Use the peer's Tailscale address or MagicDNS name for SSH/RDP. Test the actual application from another permitted device before removing public access, keep an out-of-band recovery path, and coordinate host/firewall/provider rules to avoid locking yourself out. Tailnet grants/ACLs and the application's own authentication still apply; Tailscale does not automatically secure every local service.

Ordinary OpenSSH over Tailscale is different from **Tailscale SSH**, which has separate platform support and policy configuration. Do not close all outbound networking or assume a specific inbound UDP port is always required: connections can use direct paths or relays. Consult [firewall guidance](https://tailscale.com/kb/1082/firewall-ports) for the deployment.
