---
date: 2023-12-22
modified: 2025-12-09
description: Install Syncthing on Debian with a dedicated service account and a private GUI.
tags:
- Tech
- Tools
---

# Syncthing

| What          | Where                                            |
|---------------|--------------------------------------------------|
| Official Page | [Syncthing](https://syncthing.net/)              |
| Source        | [Source](https://github.com/syncthing/syncthing) |
| Download      | [Download](https://syncthing.net/downloads/)     |

## Install Syncthing

A **fresh-install** script for a Debian server using systemd. Run as root after reviewing it; it deliberately refuses an existing account, home, or repository file rather than changing their ownership/configuration. For an existing installation, update the package and retain its configuration instead.

``` sh
#!/bin/bash
set -euo pipefail

# === VARIABLEN ===
S_USER="syncthinguser"     ## <-- Name des neuen Users für Syncthing
HOME_S="/home/${S_USER}"

if [[ "${EUID}" -ne 0 ]]; then
    echo "Run this reviewed installation script as root." >&2
    exit 1
fi
if getent passwd "${S_USER}" >/dev/null ||
   [[ -e "${HOME_S}" || -e /etc/apt/sources.list.d/syncthing.list ]]; then
    echo "Existing installation/account detected; refusing to overwrite it." >&2
    exit 1
fi

# 1) System aktualisieren + notwendige Pakete
apt update
apt install -y curl ca-certificates

# 2) GPG-Key und Syncthing-Repo hinzufügen
KEY_FILE="$(mktemp)"
trap 'rm -f -- "${KEY_FILE}"' EXIT
curl --fail --silent --show-error --location \
    https://syncthing.net/release-key.gpg --output "${KEY_FILE}"
install -d -m 0755 /etc/apt/keyrings
# The publisher supplies a binary keyring; do not dearmor it again.
install -m 0644 "${KEY_FILE}" /etc/apt/keyrings/syncthing-archive-keyring.gpg

echo "deb [signed-by=/etc/apt/keyrings/syncthing-archive-keyring.gpg] https://apt.syncthing.net/ syncthing stable-v2" \
    > /etc/apt/sources.list.d/syncthing.list

# 3) Paket-Liste aktualisieren und Syncthing installieren
apt update
apt install -y syncthing

# 4) System-User anlegen (ohne Login-Shell)
useradd --system --create-home --home-dir "${HOME_S}" --shell /usr/sbin/nologin --user-group "${S_USER}"

# 5) Nur das neu angelegte Home absichern
chmod 0700 "${HOME_S}"

# 6) Syncthing systemd-Service aktivieren für neuen User
systemctl enable "syncthing@${S_USER}.service"

# 7) Syncthing starten
systemctl start "syncthing@${S_USER}.service"

echo "=== Erfolg ==="
echo "Syncthing läuft jetzt als Benutzer '${S_USER}'."
echo "GUI: http://127.0.0.1:8384 (use an SSH tunnel for remote access)."
```

Keep the service user's `nologin` shell. Run CLI commands as the **same user** that owns the service/configuration, from your administrator account:

```sh
sudo -u syncthinguser -H syncthing cli config gui raw-address set 127.0.0.1:8384
sudo -u syncthinguser -H syncthing cli config gui raw-use-tls set false
sudo systemctl restart syncthing@syncthinguser.service
```

From your workstation, connect through SSH and open `http://127.0.0.1:18384`:

```sh
ssh -L 18384:127.0.0.1:8384 admin@server
```

Set a GUI username and strong password before adding any externally reachable proxy. Do not expose port 8384 publicly. The HTTP backend below is intentional **only on loopback**; external access remains HTTPS.

Synchronization is not a historical backup: edits and deletions propagate. Configure folder versioning where useful and keep independent backups. Preserve the service user's configuration and device identity (`cert.pem`/`key.pem`) securely. New Linux installations use `$HOME/.local/state/syncthing` (or `$XDG_STATE_HOME/syncthing`); older installations may still use `$HOME/.config/syncthing`. Check `syncthing paths` as the service user instead of assuming a location.

For direct synchronization, the usual ports are 22000/TCP, 22000/UDP for QUIC, and 21027/UDP for local discovery. Open only those your deployment needs; they are separate from GUI access. See the [firewall guide](https://docs.syncthing.net/users/firewall.html).

## Setup nginx

```sh
sudo apt update
sudo apt install -y nginx certbot python3-certbot-nginx
sudo systemctl enable --now nginx
```

Replace **every** `sync.example.com` with one hostname you control. Point its DNS to the server and allow the certificate authority's HTTP validation on port 80. On an existing nginx server, integrate this virtual host without replacing unrelated sites.

First create an **HTTP-only bootstrap** in `/etc/nginx/sites-available/syncthing`. It must not reference certificate files that do not exist yet, or expose the GUI before HTTPS is ready:

```nginx
server {
    listen 80;
    server_name sync.example.com;
    location / {
        return 404;
    }
}
```

Enable the new site (do not overwrite an existing symlink), test it, then obtain the certificate:

```sh
sudo ln -s /etc/nginx/sites-available/syncthing /etc/nginx/sites-enabled/syncthing
sudo nginx -t && sudo systemctl reload nginx
sudo certbot --nginx --redirect -d sync.example.com
```

**Only after successful certificate issuance and GUI authentication setup**, adapt the resulting virtual host to the following. Keep any TLS settings Certbot added:

```nginx
server {
    listen 80;
    server_name sync.example.com;
    return 301 https://sync.example.com$request_uri;
}
server {
    listen 443 ssl;
    server_name sync.example.com;

    ssl_certificate /etc/letsencrypt/live/sync.example.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/sync.example.com/privkey.pem;

    location / {
        proxy_pass http://127.0.0.1:8384;
        proxy_set_header Host            $host;
        proxy_set_header X-Real-IP       $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_read_timeout 600s;
        proxy_send_timeout 600s;
    }
}
```

Test and reload:

```sh
sudo nginx -t && sudo systemctl reload nginx
```

Test renewal:

```sh
sudo certbot renew --dry-run
```

Check the renewal scheduler provided by the Debian package:

```sh
sudo systemctl enable --now certbot.timer
sudo systemctl status certbot.timer
```

Open `https://sync.example.com` without `:8384` and verify GUI authentication. A redirect loop usually means a backend TLS/scheme mismatch: keep Syncthing on loopback HTTP for this configuration, with nginx terminating HTTPS. Do not work around errors by exposing the GUI or disabling external TLS. See the [reverse-proxy documentation](https://docs.syncthing.net/users/reverseproxy.html).
