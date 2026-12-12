---
date: 2023-12-22
modified: 2025-12-09
description: Install Teleport, enroll SSH servers, create users, and preserve cluster state during removal and upgrades.
tags:
- Tech
- Tools
---

# Teleport

| What          | Where |
|---------------|-------|
| Official Page | <https://goteleport.com/> |
| Source        | <https://github.com/gravitational/teleport> |

Teleport provides identity-based access to infrastructure. Select the appropriate edition and review its licensing/eligibility. Examples below use Community Edition **18.11.16** as a documented release, not a permanent "latest" version; check current support and patches before deploying.

## Install on Ubuntu

### Docker

This is a **fresh, local-only demo**, not a production deployment or an upgrade path for old v12 state. Current images are distroless and have no `/bin/sh`; invoke `teleport` directly. In Bash, choose a new configuration/data directory and protect it:

``` sh
umask 077
TELEPORT_DOCKER_IMAGE=public.ecr.aws/gravitational/teleport-distroless:18.11.16
mkdir -p ~/teleport/config ~/teleport/data
```

Do not overwrite an existing configuration. Generate it using the binary's output, without running a shell inside the image, and stop if generation fails:

``` sh
(
  set -o noclobber
  docker run --hostname localhost --rm \
    --entrypoint=/usr/local/bin/teleport \
    "${TELEPORT_DOCKER_IMAGE}" configure --roles=proxy,auth > ~/teleport/config/teleport.yaml
)
```

Only start after reviewing the generated configuration. Persistent data holds the cluster's identity; the configuration is mounted read-only:

``` sh
docker run --hostname localhost --name teleport \
  -v "$HOME/teleport/config:/etc/teleport:ro" \
  -v "$HOME/teleport/data:/var/lib/teleport" \
  -p 127.0.0.1:3080:3080 \
  "${TELEPORT_DOCKER_IMAGE}"
```

Open `https://localhost:3080` and inspect `docker logs teleport`. This demo uses a self-signed certificate: verify the local certificate before accepting it, and do not reuse that trust exception for remote infrastructure. The Auth Service's 3025 port remains internal; TLS routing avoids exposing the old example's extra SSH ports. See [current Docker instructions](https://goteleport.com/docs/installation/single-machine/docker/).

### Local

For a dedicated Linux server, download and inspect the official installer before executing it. This changes system packages/repositories; use a fresh download directory and stop on download failure:

``` sh
sudo apt update
sudo apt install curl ca-certificates
curl --fail --show-error --location https://cdn.teleport.dev/install.sh --output teleport-install.sh
```

After review, install the selected edition/version and verify it:

``` sh
sudo bash ./teleport-install.sh 18.11.16 oss
teleport version
```

For a new public cluster, point its DNS name at the host and make TCP 443 reachable for ACME and clients. Replace the example hostname/email; back up any existing `/etc/teleport.yaml` before configuration:

``` sh
sudo teleport configure -o file --acme --acme-email=you@example.com --cluster-name=teleport.example.com
sudo systemctl enable --now teleport
sudo systemctl status teleport --no-pager
```

Keep existing SSH/management access until Teleport has been tested. Review the [Linux installation](https://goteleport.com/docs/installation/single-machine/linux/) and [networking reference](https://goteleport.com/docs/reference/deployment/networking/) for your topology; do not expose the Auth Service publicly.

## Add a server

In the cluster's Web UI, use the resource-enrollment workflow for the intended server/service. It supplies a version-compatible installation command and an expiring join token. Do not copy a made-up `/scripts/<random-number>/...` path or reuse expired tokens.

For a generated node-enrollment URL, download the script over verified HTTPS and inspect it before running it as root. The placeholder below is deliberately not a working URL; use the exact one from your trusted cluster:

``` sh
curl --fail --show-error --location 'https://YOUR_CLUSTER/EXACT_GENERATED_ENROLLMENT_PATH' --output install-node.sh
```

Only after a successful download and review:

``` sh
sudo bash ./install-node.sh
```

Treat enrollment URLs/tokens as credentials and do not publish them in logs, screenshots, or source control. Check the configured node name; it is not automatically `test`.

- View Teleport status ```sudo systemctl status teleport.service --no-pager```
- View Teleport logs ```sudo journalctl -u teleport.service --no-pager -n 50```
- Stop Teleport ```sudo systemctl stop teleport.service```
- Start Teleport ```sudo systemctl start teleport.service```

After logging in with `tsh login --proxy=teleport.example.com --user=tele-user`, check `tsh ls` or the Web UI's server list. Service status alone does not prove successful enrollment. See [server enrollment](https://goteleport.com/docs/enroll-resources/server-access/).

## Add a Teleport user

From the Auth Service host as an authorized administrator, create a bootstrap administrator:

``` sh
sudo tctl users add tele-admin --roles=editor,access --logins=fab1
```

For the Docker demo, use `docker exec teleport tctl --config=/etc/teleport/teleport.yaml users add tele-admin --roles=editor,access --logins=fab1`.

`editor` grants broad administrative access and `access` grants resource access; use narrower roles for daily users. `fab1` must exist on the target OS (this command does not create it). Share the expiring invitation URL privately and complete password/MFA enrollment.

## Remove all files

Do **not** wipe state for an ordinary reinstall or upgrade. `/var/lib/teleport` can contain identity keys, cluster/backend state, and audit data; deleting an Auth Service's state can destroy the cluster's identity. Back up the configured backend and configuration using the [backup guidance](https://goteleport.com/docs/zero-trust-access/management/backup-restore/) first.

For a package-managed Community Edition installation, stop its exact service and remove its package:

``` sh
sudo systemctl stop teleport
sudo apt remove teleport
```

For Docker, stop/remove only the named container; keep bind-mounted configuration/data unless intentionally retiring the cluster. For manually extracted binaries, confirm their exact installation paths before removing files. Avoid process-name `pkill`, blanket `rm -rf`, and treating a binary file such as `tctl` as a directory. Decommission an enrolled node in the cluster as appropriate; removing files is not credential revocation.

## Update Teleport

Plan upgrades against the cluster's current major version, edition, and configured repository. For a package-managed Community Edition installation, inspect the candidate before upgrading:

``` sh
sudo apt update
apt-cache policy teleport
```

Only after backups and compatibility checks, install the approved version from the configured repository. Do not blindly change to "latest": upgrade major versions **one at a time**, with all Auth Service instances first, then Proxy Services, agents, and clients. Clients/agents must not run ahead of the control plane. Docker upgrades replace the image while preserving data; enrolled agents should follow the cluster's managed-update method. See [upgrade compatibility](https://goteleport.com/docs/upgrading/overview/).
