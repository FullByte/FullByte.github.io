---
date: 2023-12-22
modified: 2025-09-05
description: Docker Desktop/Engine setup, WSL networking, scoped cleanup, Compose, and container references.
tags:
- Tech
- Tools
---

# Docker

| What          | Where                                                                    |
| ------------- | ------------------------------------------------------------------------ |
| Official Page | <https://www.docker.com/>                                                |
| Docs          | <https://docs.docker.com/get-started/>                                   |
| Download      | <https://docs.docker.com/desktop/setup/install/windows-install/> |
| Windows       | `choco install docker-desktop`                                           |

Links:

- More: <https://github.com/hexops/dockerfile>
- Many Images: <https://hub.docker.com/u/linuxserver/>
- how-to-clean-text-data-at-the-command-line <https://www.ezzeddinabdullah.com/posts/how-to-clean-text-data-at-the-command-line>

## Basics

``` txt
                  ##         .
            ## ## ##        ==
         ## ## ## ## ##    ===
     /"""""""""""""""""\___/ ===
~~~ {~~ ~~~~ ~~~ ~~~~ ~~~ ~ /  ===- ~~~
     \______ o           __/
       \    \         __/
        \____\_______/
```

### Network issues on Windows

Docker Desktop's Linux container addresses are normally inside its VM, not directly reachable Windows host addresses. Inspect the actual attached networks with:

```ps1
docker inspect --format '{{json .NetworkSettings.Networks}}' CONTAINER_NAME
docker port CONTAINER_NAME
```

Access published services through the host's mapped port, usually `localhost`. Containers on the same user-defined network use service/container names; `localhost` inside a container means **that container**. Docker Desktop provides `host.docker.internal` for reaching host services.

If a host port cannot be bound, inspect reservations and listeners:

```ps1
netsh interface ipv4 show excludedportrange protocol=tcp
Get-NetTCPConnection -LocalPort 50051 -State Listen -ErrorAction SilentlyContinue
```

A missing listener does not rule out a reservation. Prefer a different published host port (for example `127.0.0.1:8081:80`). Adding an excluded range reserves it **against binding**; it is not a generic fix for Docker. Do not stop WinNAT/IIS globally or alter system-wide reservations just to troubleshoot one container; identify the owner and impact first.

## Activate Docker in WSL2

Choose **one** model: Docker Desktop's WSL integration (recommended for Desktop users), or a separate Docker Engine inside a Linux distribution. Running both for the same workflow causes conflicting daemons, sockets and image stores.

From a Windows terminal, inspect WSL and install/convert a distribution only if needed:

``` ps1
wsl --version
wsl --list --verbose
wsl --set-default-version 2
wsl --install -d Ubuntu
wsl --set-version Ubuntu 2
```

Follow the [Desktop WSL guide](https://docs.docker.com/desktop/features/wsl/): enable the WSL 2 engine and the intended distribution under **Settings > Resources > WSL Integration**. Do not also install Docker Engine inside that distribution.

Test Docker in your Ubuntu WSL:

```sh
docker run --rm hello-world
```

Inspect `docker version`/`docker context ls` and Desktop's status first. If a WSL restart is needed, save work and run this in **Windows**:

```ps1
wsl --shutdown
```

This stops **all** WSL distributions and can interrupt containers. Do not use a silent root command in `.profile` to start a competing daemon.

To limit resources create a file in the user's folder `C:\Users\<User>\.wslconfig` and add the following information.

Use standalone comments rather than inline values:

```ini
[wsl2]
# Limits the WSL 2 VM, not one distribution/container.
memory=4GB
processors=2
```

Save and apply with `wsl --shutdown` from Windows after saving work. Container-specific limits belong in Docker/Compose configuration.

### Install Docker & Docker-compose on Ubuntu

This is the **separate Engine** model for a supported Ubuntu host, not a step after enabling Desktop integration. Review [package conflicts and firewall implications](https://docs.docker.com/engine/install/ubuntu/) first; installation can start the daemon.

Use the scoped signing key/repository, not deprecated `apt-key`, a hardcoded architecture, or the old standalone Compose package:

```bash
(
set -euo pipefail
sudo apt-get update
sudo apt-get install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
. /etc/os-release
sudo tee /etc/apt/sources.list.d/docker.sources > /dev/null <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: ${UBUNTU_CODENAME:-$VERSION_CODENAME}
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
)
```

Do not force `iptables-legacy` as a universal workaround; Docker supports the documented nft/legacy compatibility paths, with important firewall caveats. Published ports can bypass ufw rules.

On a systemd host, inspect `sudo systemctl status docker`, then test with `sudo docker run --rm hello-world`. The optional `docker` group grants effectively **root-level host access**; do not treat membership as an ordinary unprivileged permission fix.

### Settings

For the separate Engine model on a systemd-enabled host:

``` sh
sudo systemctl enable --now docker
```

Modern WSL supports systemd; if your distribution needs it enabled, merge `[boot]` / `systemd=true` into `/etc/wsl.conf`, then restart WSL from Windows. Desktop manages its own daemon instead. Use the `.wslconfig` example above for VM limits; do not restart a version-specific Windows service as the default method.

## Maintainance

Inspect usage first with `docker system df`. Prune commands delete data; review scope and back up needed container/volume state. By default, image prune removes dangling images:

``` sh
docker image prune
```

`docker image prune -a` additionally removes **all images not referenced by any container**, including tagged ones. It does not keep unused tagged images. `--volumes` is not an image-prune flag; volume pruning is separate and can destroy application data.

Images available locally:

``` sh
docker image ls
```

Remove a specific image:

``` sh
docker image rm IMAGEID
```

Storage used by images locally:

``` sh
docker system df
```

To remove all stopped containers (including their writable layers) in the selected daemon/context, after review:

``` sh
docker container prune
```

Images referenced by stopped containers are protected until those containers are removed. Named volumes are not removed by `docker container prune`; that does not make unbacked-up container layers safe to delete.


Prefer an explicitly selected container or `docker compose stop` for one project, not an unqualified all-container command:

``` sh
docker ps
docker stop CONTAINER_NAME
```

Remove a selected stopped container:

``` sh
docker container ls -a
docker rm CONTAINER_NAME
```

## Create Docker Compose Container

Keep Dockerfile instructions, shell commands, and Compose YAML in **separate files/blocks**. Put only intended public site files under `html/`; copying the entire project could publish source/configuration/secrets.

`Dockerfile`:

```dockerfile
FROM nginx:stable-alpine
COPY ./html/ /usr/share/nginx/html/
```

`compose.yaml`:

```yaml
services:
  web:
    image: img-static-site-example
    build: .
    container_name: my-static-site
    restart: unless-stopped
    ports:
      - "127.0.0.1:8080:80"
```

Compose v2 uses `docker compose`; the top-level `version` key is obsolete. `nginx:stable-alpine` is a moving tag: pin a reviewed digest for production/reproducible builds.

Build Container(s)

```sh
docker compose config --quiet
docker compose build
```

Run Container(s)

```sh
docker compose up -d
```

Open `http://localhost:8080`. `docker compose down` removes this project's containers/network; adding `--volumes` also removes its declared/anonymous volumes and is not a routine cleanup step.

## Container

A list with some cool containerized applications. These are **Bash-oriented development/catalog examples**, not complete production deployments. Review image provenance, maintenance, actual ports, persistence and required initialization. Moving tags/community images can change; pin reviewed versions/digests. Bind administrative interfaces to loopback and do not mount an entire home directory just for convenience.

| Application                                                                        | Description                                                                                                  | Run example instance                                                                                                                                                                                                                        |
|------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| [Mathics](https://hub.docker.com/r/mathicsorg/mathics) | Computer algebra system; historical UI entrypoint, verify the image version. | `docker run --rm -it --name mathics-web -p 127.0.0.1:8000:8000 -v mathics-data:/usr/src/app/data mathicsorg/mathics --mode ui` |
| [PowerShell](https://mcr.microsoft.com/en-us/product/powershell/about) | PowerShell 7, without assuming Azure modules. | `docker run --rm -it mcr.microsoft.com/powershell` |
| [Azure PowerShell](https://mcr.microsoft.com/en-us/product/azure-powershell/about) | Azure ready command line                                                                                      | ```docker run -it mcr.microsoft.com/azure-powershell```                                                                                                                                                                                     |
| [webtop](https://github.com/linuxserver/docker-webtop) | Browser desktop; follow current HTTPS/authentication setup, not an unprotected public desktop. | `docker run -d --name webtop -e PUID=1000 -e PGID=1000 -e TZ=Europe/London -e CUSTOM_USER=demo -e PASSWORD="${WEBTOP_PASSWORD:?Set WEBTOP_PASSWORD securely}" -p 127.0.0.1:3001:3001 -v webtop-config:/config --shm-size=1gb --restart unless-stopped lscr.io/linuxserver/webtop:latest` |
| [drawio](https://github.com/fjudith/docker-draw.io) | Diagram editor; historical community image. | `docker run --rm -it --name draw -p 127.0.0.1:8080:8080 -p 127.0.0.1:8443:8443 fjudith/draw.io` |
| [Archive Box](https://github.com/ArchiveBox/ArchiveBox) | Web archiving; initialize the data directory first and archive only authorized content. | `docker run --rm -v "${PWD}/archivebox-data:/data" -p 127.0.0.1:8000:8000 archivebox/archivebox server 0.0.0.0:8000` |
| [Wireguard](https://github.com/linuxserver/docker-wireguard) | VPN image; needs deliberate capabilities, peer/routing and firewall configuration. | `docker pull lscr.io/linuxserver/wireguard` |
| [IPFS](https://registry.hub.docker.com/r/ipfs/go-ipfs) | Kubo (formerly go-ipfs); peer ports are public here, administration API/gateway are local. | `docker run -d --name ipfs_host -v ipfs-staging:/export -v ipfs-data:/data/ipfs -p 4001:4001 -p 4001:4001/udp -p 127.0.0.1:8080:8080 -p 127.0.0.1:5001:5001 ipfs/kubo:latest` |
| [Matrix Synapse](https://registry.hub.docker.com/r/matrixdotorg/synapse/) | Generates homeserver configuration; this command does not start the service. | `docker run --rm -it --mount type=volume,src=synapse-data,dst=/data -e SYNAPSE_SERVER_NAME=my.matrix.host -e SYNAPSE_REPORT_STATS=no matrixdotorg/synapse:latest generate` |
| [Jellyfin](https://github.com/jellyfin/jellyfin) | Media server; config/cache persist, media is read-only. | `docker run -d --name jellyfin -v jellyfin-config:/config -v jellyfin-cache:/cache -v /media:/media:ro -p 127.0.0.1:8096:8096 jellyfin/jellyfin:latest` |
| [Nextcloud](https://hub.docker.com/_/nextcloud/) | File collaboration; development example, configure database/backups before production. | `docker run -d -p 127.0.0.1:8080:80 -v nextcloud-data:/var/www/html nextcloud` |
| [Collabora Online](https://www.collaboraoffice.com/code/docker) | CODE document editing server; separate from Nextcloud, usually listens on 9980 and needs WOPI/TLS integration. | `docker pull collabora/code` |
| [Burpsuite](https://portswigger.net/burp) | Historical unofficial GUI image; prefer PortSwigger's supported installer. Review X11/workspace access before any run. | `docker pull alexandreoda/burpsuite` |
| [mitmproxy](https://mitmproxy.org/) | Intercepting proxy; use only with authorized clients/traffic and deliberate CA trust. | `docker run --rm -it -p 127.0.0.1:8080:8080 mitmproxy/mitmproxy` |
| [pytorch](https://pytorch.org/) | GPU example requires a compatible NVIDIA host/runtime; avoid host IPC by default. | `docker run --gpus all --rm -it --shm-size=1g pytorch/pytorch:latest` |
| [Archivebox](https://archivebox.io/) | Historical initialization/server workflow; verify the selected release's setup commands. | `docker run --rm -v "${PWD}/archivebox-data:/data" -it archivebox/archivebox init --setup && docker run --rm -v "${PWD}/archivebox-data:/data" -p 127.0.0.1:8000:8000 archivebox/archivebox server 0.0.0.0:8000` |
| [Kali](https://www.kali.org/) | Base distribution image, not a complete desktop/tools installation. | `docker pull kalilinux/kali-rolling` |
| [Croc](https://schollz.com/software/croc/) | Transfer/relay tool; relay deployment needs its documented ports and a private strong credential. | `docker pull schollz/croc` |
| [Standard Notes](https://standardnotes.com/) | Historical web-client image; not the complete self-hosted service stack. Protect its environment file. | `docker run -d -p 127.0.0.1:3001:3001 --env-file=your-env-file standardnotes/web:stable` |
| [Windows 2000](https://hub.docker.com/r/hectormolinero/qemu-win2000) | Historical emulated OS; Linux/KVM access and appropriate guest licensing required, isolate the obsolete guest. | `docker run --detach --name qemu-win2000 --device /dev/kvm --publish 127.0.0.1:3389:3389/tcp --publish 127.0.0.1:5900:5900/tcp --publish 127.0.0.1:6080:6080/tcp docker.io/hectormolinero/qemu-win2000:latest` |
| [Katana](https://github.com/projectdiscovery/katana) | Authorized web crawling; headless mode additionally needs a compatible browser setup/image. | `docker run --rm projectdiscovery/katana:latest -u https://0xfab1.net` |
| thelounge | Browser IRC client with persistent configuration. | `docker run --detach --name thelounge --publish 127.0.0.1:9000:9000 --volume thelounge-data:/var/opt/thelounge --restart unless-stopped thelounge/thelounge:latest` |
| nativefier | Archived desktop-wrapper project; retain only as a historical example. | `docker run --rm -v "${HOME}/nativefier-apps:/target" nativefier/nativefier https://0xfab1.net/ /0xfab1.net/` |

More examples:

Webtop's current HTTPS endpoint is `https://localhost:3001`; verify that a self-signed certificate belongs to your own container. Its basic-auth variables do not make an Internet-facing desktop safe; use the image's documented hardening/authentication setup.

- Trigger a script from a Windows PowerShell terminal with a read-only workspace mount: `docker run --rm --mount "type=bind,source=C:\Users\username\src,target=/src,readonly" mcr.microsoft.com/powershell pwsh -File /src/script.ps1`.
- For a webtop image using Unix account `abc`, `docker exec -it webtop passwd abc` changes that **account's** password. The argument to `passwd` is a username, not a new password. Browser authentication uses the image's `CUSTOM_USER`/`PASSWORD` configuration; a Unix password change is not its reset procedure and may not survive recreation.

[NoteCalc](https://github.com/bbodi/notecalc3)

``` sh
git clone https://github.com/bbodi/notecalc3.git
cd notecalc3
docker build . --tag notecalc3
docker run --rm -d -p 127.0.0.1:5000:5000 notecalc3
```

This NoteCalc recipe is historical; review the repository's current Dockerfile/runtime before building. Do not reuse demonstration ports, credentials or moving tags as production configuration.
