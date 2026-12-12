---
date: 2023-12-22
modified: 2023-12-22
description: Run Screego on a Linux Docker host with HTTPS, authentication, and the required TURN relay ports.
tags:
- Tech
- Tools
---

# screego

| What          | Where                               |
|---------------|-------------------------------------|
| Official Page | <https://screego.net/>              |
| Source        | <https://github.com/screego/server> |

Screego provides browser screen sharing, not a full voice/video conferencing suite. HTTPS is required for browser capture outside localhost. Configure TLS in Screego or use an HTTPS reverse proxy with WebSocket support.

## Docker

This example is for a **Linux Docker host** with host networking. It is not a drop-in command for default Docker Desktop networking. Choose a tested release tag; the example uses 1.12.6, replacing the old 1.7.0 deployment.

Create a private configuration directory and generate a user's bcrypt hash interactively (no `--pass` argument containing a real password):

``` sh
umask 077
mkdir screego-config
cd screego-config
docker run --rm -it ghcr.io/screego/server:1.12.6 hash --name fab1
```

Copy only the printed `fab1:<bcrypt hash>` line into a file named `users`. Do not redirect the interactive TTY output into that file, since it can include prompts. Keep this directory and its files private and outside source control.

Create `screego.env`, replacing both placeholders before starting. Obtain a cryptographically random cookie secret, for example with `openssl rand -hex 32`; do not use a published example secret. The external IP must be the address clients can actually reach, not an old hard-coded cloud address:

``` ini
SCREEGO_EXTERNAL_IP=YOUR_REACHABLE_PUBLIC_IP
SCREEGO_SECRET=REPLACE_WITH_A_RANDOM_SECRET
SCREEGO_SERVER_ADDRESS=127.0.0.1:5050
SCREEGO_SERVER_TLS=false
SCREEGO_TURN_ADDRESS=0.0.0.0:3478
SCREEGO_TURN_PORT_RANGE=50000:50200
SCREEGO_AUTH_MODE=all
SCREEGO_USERS_FILE=/etc/screego/users
```

Run with the environment file and a read-only users mount:

``` sh
docker run -d --name screego --restart unless-stopped --network host \
  --user "$(id -u):$(id -g)" \
  --env-file ./screego.env \
  --mount "type=bind,source=$(pwd)/users,target=/etc/screego/users,readonly" \
  ghcr.io/screego/server:1.12.6
```

Variable names contain ordinary underscores, **not** `SCREEGO\_EXTERNAL\_IP`. Configure the host's HTTPS reverse proxy to reach `127.0.0.1:5050` and forward WebSocket upgrades. The application is intentionally loopback-only; do not expose plaintext 5050 as the public UI.

Run this from a non-root account. The UID/GID override lets the container read that account's private `users` file without making it world-readable (the image otherwise uses UID 1001). Access to the Docker daemon itself is highly privileged.

Allow HTTPS (normally 443/TCP), TURN/STUN on **3478/TCP and UDP**, and the configured UDP relay range (here 50000-50200) through host/provider firewalls and NAT. With host networking, `-p` mappings are not used. Without it, explicit TCP/UDP mappings and relay address behavior need careful testing; see the upstream [installation guide](https://github.com/screego/server/blob/master/docs/install.md).

Inspect `docker logs screego`, sign in through HTTPS, and test screen sharing between clients on different networks so TURN fallback is exercised. Successful login alone does not prove relay connectivity. See the [configuration reference](https://github.com/screego/server/blob/master/screego.config.example) for external TURN and proxy-header settings.

## Azure deployment

The former ACI command for `screengo125615` was incomplete: it opened TCP ports only, omitted the UDP relay range and HTTPS/authentication configuration, and hard-coded an obsolete address. It should not be treated as a working deployment recipe.

For the Linux host-network setup above, an Azure VM running Docker is a straightforward option; configure its NSG, host firewall, DNS, and certificate consistently. Azure Container Instances does not offer Docker host networking, and its [reserved ports](https://learn.microsoft.com/azure/container-instances/container-instances-faq#does-the-aci-service-reserve-ports-for-service-functionality) overlap the example's 50000-50200 relay range. An ACI design would require a separately validated networking/relay configuration, not just correcting `az container create --ports`.
