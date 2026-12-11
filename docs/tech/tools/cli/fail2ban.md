---
date: 2026-04-15
modified: 2026-04-15
description: Fail2ban is a Daemon to ban hosts that cause multiple authentication errors.
tags:
- Tech
- Tools
---

# Fail2ban

[Fail2ban](https://github.com/fail2ban/fail2ban) monitors logs and temporarily bans matching source IP addresses through configured actions, commonly firewall rules. It complements, rather than replaces, SSH keys and secure service configuration.

This Bash script targets Debian/Ubuntu hosts running systemd, with SSH authentication events in the journal and Fail2ban logging to `/var/log/fail2ban.log`. Package installation may start the service automatically.

Before running it, review existing jails and firewall actions, keep an authenticated SSH session open and arrange console access. Add only trusted management IPs/CIDRs to the existing `ignoreip` allowlist; do not replace it blindly. Set the `[sshd]` `port` to your actual SSH port if it is not the default. `recidive` counts repeated bans and normally bans all ports, so it can also lock out administration.

The script creates a dedicated drop-in without overwriting `jail.local`. It retains the distribution's firewall actions instead of forcing iptables on systems using nftables.

Run this script to install and configure Fail2ban:

``` sh
chmod +x setup_fail2ban.sh
./setup_fail2ban.sh
```

`setup_fail2ban.sh` script:

``` bash
#!/bin/bash

set -euo pipefail

config=/etc/fail2ban/jail.d/sshd-recidive.local
if sudo test -e "$config"; then
    echo "Abbruch: $config existiert bereits; zuerst prüfen." >&2
    exit 1
fi

echo "[1/5] Installiere Fail2Ban..."
sudo apt update
sudo apt install -y fail2ban python3-systemd

echo "[2/5] Prüfe Logziel und erstelle $config..."

log_target=$(sudo fail2ban-client get logtarget)
if [ "$log_target" != /var/log/fail2ban.log ]; then
    echo "Abbruch: recidive benötigt /var/log/fail2ban.log; Logziel ist $log_target." >&2
    exit 1
fi
sudo install -d -m 0755 /etc/fail2ban/jail.d
sudo sh -c 'umask 022; set -C; cat > "$1"' sh "$config" << 'EOF'

[sshd]
enabled = true
backend = systemd
maxretry = 3
findtime = 10m
bantime = 1h

[recidive]
enabled = true
backend = polling
logpath = /var/log/fail2ban.log
bantime = 7d
findtime = 1d
maxretry = 5
EOF

echo "[3/5] Prüfe Konfiguration und starte Fail2Ban neu..."
sudo fail2ban-client -t
sudo systemctl enable fail2ban
sudo systemctl restart fail2ban

echo "[4/5] Prüfe Status..."
sudo fail2ban-client status

echo "[5/5] Prüfe Jails..."
sudo fail2ban-client status sshd
sudo fail2ban-client status recidive
sudo fail2ban-client get sshd actions

echo "Fertig."
```

If the log-target check cannot contact the daemon, inspect `sudo systemctl status fail2ban` before proceeding. File-backed `recidive` must not inherit the `systemd` backend used by `sshd`; journal-only installations need a different recidive configuration. Configuration tests do not prove that journal matching or firewall enforcement works: inspect jail counters and the actual firewall rules. If activation fails, review the error and the new drop-in before retrying; do not overwrite existing configuration or clear the firewall.
