---
date: 2023-12-22
modified: 2026-12-11
description: MobaXterm local SSH forwarding through a jump host, with destination and listener scope explained.
tags:
- Tech
- Tools
---

# MobaXterm

MobaXterm combines a Windows terminal, SSH client, X server, and other remote-access tools.

| What          | Where |
|---------------|-------|
| Official Page | <https://mobaxterm.mobatek.net/> |
| Source        | Vendor-distributed application with separately licensed components; see [licences](https://mobaxterm.mobatek.net/license.html). |
| Download      | <https://mobaxterm.mobatek.net/download.html> |
| Install       | Installer or portable edition; see [documentation](https://mobaxterm.mobatek.net/documentation.html). |

## Port Forwarding

If you are connected to a machine via some kind of jump host it may be handy to forward ports to your work machine.

In the screenshot, the Kali VM is the **SSH server/jump host** on port 22. A local listener on your Windows machine, normally `127.0.0.1:8080`, forwards through SSH to `TargetIP:8080`, which must be reachable **from Kali**.

If the service runs on Kali's own loopback interface, use `127.0.0.1` as the **remote destination**. Otherwise use the target host's address. The left-hand port is the local listener; changing it avoids a local port conflict but does not bypass a firewall between Kali and the target.

Keep the local listener loopback-only unless sharing access is deliberate. Then connect your local application to `127.0.0.1:<local-port>`. The SSH server must permit TCP forwarding; SSH encrypts the client-to-Kali leg, not automatically the Kali-to-target leg.

![mobaxterm portforwarding settings](_mobaxterm_portforwarding1.webp)

Remember to add the SSH key to the tunnel session if that is how you authenticated to Kali.

After changing a running tunnel, **stop and then restart** it so the new settings apply. You can enable autostart if desired. Confirm the SSH host key rather than accepting an unexpected change.

![mobaxterm portforwarding details](_mobaxterm_portforwarding2.webp)
