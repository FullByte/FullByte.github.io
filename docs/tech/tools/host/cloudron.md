---
date: 2023-12-22
modified: 2025-09-05
description: Dedicated-host Cloudron installation requirements and non-destructive setup troubleshooting.
tags:
- Tech
- Tools
---

# Cloudron

| What          | Where                                       |
| ------------- | ------------------------------------------- |
| Official Page | <https://www.cloudron.io/>                   |

Use a **fresh, dedicated server**, not a workstation or a host with existing applications. The [current installation guide](https://docs.cloudron.io/installation/) specifies Ubuntu **26.04 x64**, at least 2 GB RAM and 20 GB disk space. The old Ubuntu 22.04 example is historical; check the supported release before provisioning. ARM, LXC, Docker and OpenVZ are not supported installation targets.

Download the installer over HTTPS:

``` sh
wget https://cloudron.io/cloudron-setup
chmod +x cloudron-setup
```

Review its source/provenance before running it with root privileges; it changes the host's services, networking and package configuration:

```sh
sudo ./cloudron-setup
```

Allow the required HTTP/HTTPS ports (80/443) and configure a domain/DNS provider as documented. Verify that the initial IP/certificate belongs to your own freshly provisioned server before accepting its temporary self-signed certificate. Cloudron manages its base software and firewall; do not independently upgrade its Docker/Node.js installation using generic host guides.

![cloudron-setup](_cloudron1.webp)

If setup/restore appears stuck, inspect [troubleshooting guidance](https://docs.cloudron.io/troubleshooting/) and logs first:

``` sh
sudo cloudron-support --troubleshoot
sudo systemctl status box
sudo journalctl -u box -n 100 --no-pager
```

Restarting `box` is **not** a factory reset, rollback, or guaranteed way to clear setup/restore state. Do not interrupt a live restore or repeatedly rerun the installer. Use the documented backup/restore procedure or support guidance, and redact sensitive logs before sharing them.
