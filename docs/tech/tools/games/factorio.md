---
date: 2025-09-04
modified: 2025-09-05
description: Guest contribution by HiSch
tags:
- Tech
- Tools
---

# Factorio

## Headless Server on Proxmox (LXC)

*Guest contribution by [HiSch](https://github.com/HiSch)*

This guide will walk you through creating a Proxmox LXC container and setting up a **Factorio headless server** inside it.

Use an **unprivileged, x86-64** container with systemd. Debian 12 is the original example; use a supported, patched template. CPU/RAM/storage figures below are starting points, not guarantees for large factories. Keep clients, server, and enabled mods on exactly compatible versions.

### 1. Create a New Proxmox LXC Container

1. **Download a CT template**
    - In Proxmox, select your **host** → go to **local (hostname)** → click **CT Templates**.
    - Click **Templates** and download one.
    - For this guide, we’ll use:
**`debian-12`**
2. **Create a new container**
    - Right-click your Proxmox host → **Create CT**.
    - **Hostname**: choose a name (e.g. `factorio`).
    - **Password**: set root password. → **Next**
3. **Storage \& Template**
    - Pick your storage.
    - Select the `debian-12` CT template. → **Next**
4. **Disk Size**
    - Recommended: `20 GB`.
5. **CPU**
    - 2 Cores should be fine (unless you expect very heavy loads).
6. **Memory**
    - `4096 MB RAM` + `4096 MB Swap` is a good start.
    - You can always change later in Proxmox.
7. **Network**
    - Enable DHCP (default works for most setups).
    - Advanced users can configure a custom network.
8. **DNS Settings**
    - Default is fine.
9. **Finish**
    - Click **Finish** → wait for container creation.

### 2. Initial Container Setup

1. Click your new **LXC container** → **Console/Shell**.
2. Log in as `root` (default).
3. Update and install required dependencies:

```bash
apt update
apt install -y wget ca-certificates tar xz-utils nano util-linux
```

4. Create a new user for Factorio:

```bash
adduser factorio
```

Set a password when prompted.

### 3. Install Factorio Headless

1. Log in as the new user:

```bash
su - factorio
```

2. Download and extract into a **new** installation directory. This example pins a release; choose the version matching your clients/save rather than silently following a moving `stable` download:

```bash
(
    set -euo pipefail
    VERSION="2.1.25" # Review and change deliberately.
    if [[ -e "$HOME/server" || -L "$HOME/server" ||
          -e "$HOME/factorio-state" || -L "$HOME/factorio-state" ]]; then
        echo "Existing installation/state; preserve it and use the update procedure." >&2
        exit 1
    fi
    ARCHIVE="$(mktemp)"
    trap 'rm -f -- "$ARCHIVE"' EXIT
    wget -O "$ARCHIVE" "https://factorio.com/get-download/${VERSION}/headless/linux64"
    tar -tJf "$ARCHIVE" >/dev/null
    mkdir "$HOME/server"
    tar -xJf "$ARCHIVE" --strip-components=1 -C "$HOME/server"
)
```

3. Keep writable state **outside the replaceable installation**:

This is a fresh layout. For an existing installation, stop it and back up its actual write-data directory first; migrate the existing saves, mods, settings, and configuration rather than creating a replacement world. Older examples kept `my-save.zip` and `data/server-settings.json` under `~/server`; update the service paths only after that migration.

```bash
mkdir -m 0700 ~/factorio-state
mkdir ~/factorio-state/saves
cat > ~/factorio-state/config.ini <<'EOF'
[path]
read-data=/home/factorio/server/data
write-data=/home/factorio/factorio-state
EOF
```

4. Setup server config:

```bash
cp ~/server/data/server-settings.example.json ~/factorio-state/server-settings.json
chmod 0600 ~/factorio-state/server-settings.json
nano ~/factorio-state/server-settings.json
```

(Edit settings as needed: server name, visibility, authentication, etc. Set `visibility.public` to `false` for a private server unless public-list credentials are configured.)
5. Create your first map save:

```bash
~/server/bin/x64/factorio --config ~/factorio-state/config.ini --create ~/factorio-state/saves/my-save.zip
```

6. Logout back to `root`:

```bash
exit
```

### 4. Setup Systemd Service

As **root**, create a new `systemd` service:

```bash
tee /etc/systemd/system/factorio.service > /dev/null << 'EOL'
[Unit]
Description=Factorio Headless Server
After=network.target

[Service]
Type=simple
User=factorio
WorkingDirectory=/home/factorio/server
ExecStart=/home/factorio/server/bin/x64/factorio --config /home/factorio/factorio-state/config.ini --start-server /home/factorio/factorio-state/saves/my-save.zip --server-settings /home/factorio/factorio-state/server-settings.json
KillSignal=SIGINT
TimeoutStopSec=120
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
EOL
```

Reload `systemd`:

```bash
systemctl daemon-reload
systemctl start factorio
systemctl enable factorio
```

### 5. Done

Your Factorio headless server should now be running automatically on boot.

- To check status:

```bash
systemctl status factorio
```

- To stop/start:

```bash
systemctl stop factorio
systemctl start factorio
```

You now have a dedicated **Factorio server** running inside a Proxmox LXC container!

Check `journalctl -u factorio -n 100 --no-pager` and join with a compatible client; an active unit alone does not prove the map loaded. Back up `factorio-state` after a graceful stop, including saves, mods, configuration, and credentials. Retain a compatible installation and test restoration. Container snapshots are useful but not an independent backup.

# Port Forwarding for Factorio Server

By default, Factorio uses port **34197/UDP**.
If you want people outside your LAN to join your server, you need to make this port reachable from the internet.

## Port Forward on Your Router

On your home router/firewall:

1. Log in to your router admin panel.
2. Look for **Port Forwarding / NAT / Virtual Server** settings.
3. Add a new rule:
    - **Port**: `34197`
    - **Protocol**: `UDP`
    - **Destination IP**: IP address of your Factorio container (e.g., `192.168.1.50`).
    - **Forward To Port**: `34197`

Save and restart your router if necessary.

Reserve a stable LAN address for the container. Check both Proxmox and container firewall rules. Ordinary IPv4 forwarding will not solve upstream CGNAT/double NAT by itself; use a suitable public address or private VPN arrangement. Do not expose management interfaces or enable RCON merely to allow game traffic.

### Test External Connectivity

1. From outside your network (ask a friend, or use mobile hotspot):
    - Open Factorio → Multiplayer → Connect to your **public IP**.
    - Public IP can be found by searching *“what is my IP”* on Google.
2. Make sure your local firewall (Proxmox host or container) is not blocking UDP traffic on port `34197`.

### Optional: Register with the Official Server List

Inside `~/factorio-state/server-settings.json`, edit these fields in the existing JSON object:

```json
{
  "name": "My Awesome Factorio Server",
  "description": "Hosted on Proxmox LXC",
  "visibility": {"public": true, "lan": true},
  "require_user_verification": true
}
```

This is a partial settings example, not a replacement for the release's full template. Public listing also requires your Factorio username and authentication token (or password), not just port forwarding. Keep the token secret and the file private; `game_password` controls joining and is separate from account authentication. See the [official multiplayer guide](https://wiki.factorio.com/Multiplayer).

After completing this, you should be able to join by entering your **public IP (and port 34197)** in Factorio multiplayer.

### Updating Factorio Server Automatically

Updates are **opt-in maintenance**, not an unconditional daily upgrade to whatever `stable` happens to mean. Pin and review the target release, confirm client/mod/save compatibility, and test a restored copy before migration. An upgraded save may not load in an older release.

### Create the Update Script

Log in as **root** in your Proxmox LXC container and create the script:

```bash
nano /root/update.sh
```

Paste the following contents:

```bash
#!/bin/bash
set -euo pipefail

VERSION="2.1.25" # Change only after reviewing the release and compatibility.
BASE="/home/factorio"
LIVE="$BASE/server"
STATE="$BASE/factorio-state"
PREVIOUS="$BASE/server.previous"
BACKUP_ROOT="/var/backups/factorio"
WORK=""
STOPPED=0

if [[ "$EUID" -ne 0 ]]; then
    echo "Run as root inside the Factorio container." >&2
    exit 1
fi
exec 9>/run/factorio-update.lock
flock -n 9 || { echo "Another update is running." >&2; exit 1; }
systemctl is-active --quiet factorio || {
    echo "Server is not active; investigate rather than starting it implicitly." >&2
    exit 1
}
test -d "$STATE"
test -f "$STATE/config.ini"
test -f "$STATE/server-settings.json"
INSTALLED="$(runuser -u factorio -- "$LIVE/bin/x64/factorio" --version)"
if [[ "$INSTALLED" == "Version: $VERSION "* ]]; then
    echo "Target version already installed."
    exit 0
fi
if [[ -e "$PREVIOUS" || -L "$PREVIOUS" ]]; then
    echo "Retain/archive server.previous before another upgrade." >&2
    exit 1
fi

report_failure() {
    status=$?
    if [[ "$status" -ne 0 ]]; then
        echo "Update failed (exit $status). Staging retained: $WORK" >&2
        echo "Inspect installation paths: $LIVE and $PREVIOUS" >&2
        if [[ -n "${BACKUP:-}" ]]; then
            echo "Backup attempt: $BACKUP (verify integrity before restoring)." >&2
        fi
        if [[ "$STOPPED" -eq 1 ]]; then
            if systemctl stop factorio; then
                echo "Server left stopped. Inspect the journal; restore the matching installation AND state backup before rollback." >&2
            else
                echo "Could not stop service; inspect it immediately before touching installation/state." >&2
            fi
        fi
    fi
}
trap report_failure EXIT

# Download and validate before stopping the running server.
WORK="$(mktemp -d "$BASE/factorio-update.XXXXXX")"
chgrp factorio "$WORK"
chmod 0750 "$WORK"
install -d -o factorio -g factorio -m 0700 "$WORK/release"
wget -O "$WORK/headless.tar.xz" "https://factorio.com/get-download/${VERSION}/headless/linux64"
runuser -u factorio -- tar -xJf "$WORK/headless.tar.xz" --strip-components=1 -C "$WORK/release"
test -f "$WORK/release/data/server-settings.example.json"
CANDIDATE="$(runuser -u factorio -- "$WORK/release/bin/x64/factorio" --version)"
[[ "$CANDIDATE" == "Version: $VERSION "* ]] || {
    echo "Unexpected candidate version." >&2
    exit 1
}

STOPPED=1
systemctl stop factorio
[[ "$(systemctl show -p Result --value factorio)" == "success" ]] || {
    echo "Server did not stop cleanly; do not migrate this state." >&2
    exit 1
}
install -d -m 0700 "$BACKUP_ROOT"
BACKUP="$(mktemp "$BACKUP_ROOT/state.XXXXXXXX.tar.gz")"
tar -czf "$BACKUP" -C "$BASE" factorio-state
tar -tzf "$BACKUP" >/dev/null

# Same-filesystem renames; keep the complete previous installation.
mv -- "$LIVE" "$PREVIOUS"
mv -- "$WORK/release" "$LIVE"
systemctl start factorio
sleep 5
systemctl is-active --quiet factorio
rm -f -- "$WORK/headless.tar.xz"
rmdir -- "$WORK"
STOPPED=0
echo "Service active; verify the loaded map/client connection."
echo "Previous installation: $PREVIOUS"
echo "Pre-upgrade state backup: $BACKUP"
```

Save and exit (`CTRL+O`, then `CTRL+X`).

The script requires the separate state layout above. It preserves obsolete files only in the **previous** installation, rather than mixing releases with `rsync -u`. A failure after stopping leaves the server stopped and reports the retained staging/backup locations. Do not restart old binaries against potentially migrated state. Archive backups do not follow symlinks; back up external state targets separately. Keep backups off the container and manage their retention deliberately.

## Make the Script Executable

```bash
chmod +x /root/update.sh
```

### Schedule Daily Automatic Updates

First run `/root/update.sh` manually and verify a compatible client can join. Schedule only if automatic installation of your **explicitly pinned** target is appropriate. Install/enable Debian's `cron` package if needed; then edit root's **crontab**:

```bash
crontab -e
```

Add this line at the bottom to run the update daily at 4:00 AM:

```cron
0 4 * * * /root/update.sh >> /var/log/factorio-update.log 2>&1
```

- `0 4 * * *` → every day at **4:00 AM**
- Output is retained in `/var/log/factorio-update.log`; monitor failures and rotate the log. A cron entry alone does not provide alerting.

Save and exit the crontab editor.

## Verify Cron Setup

You can list cron jobs with:

```bash
crontab -l
```
