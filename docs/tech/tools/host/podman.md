---
date: 2023-12-22
modified: 2025-09-05
description: Rootless Podman, platform-specific machine requirements, and fully qualified container images.
tags:
- Tech
- Tools
---

# Podman

| What        | Where                                  |
|-------------|----------------------------------------|
| Source      | <https://github.com/containers/podman> |
| Website     | <https://podman.io>                    |
| Documents   | <https://docs.podman.io>               |
| Desktop GUI | <https://podman-desktop.io/>           |

``` txt
         .--"--.
       / -     - \
      / (O)   (O) \
   ~~~| -=(,Y,)=- |
    .---. /`  \   |~~
 ~/  o  o \~~~~.----. ~~
  | =(X)= |~  / (O (O) \
   ~~~~~~~  ~| =(Y_)=-  |
  ~~~~    ~~~|   U      |~~
```

## Examples

Podman supports rootless containers on Linux. Windows/macOS use a Linux VM; follow the [Podman machine documentation](https://docs.podman.io/en/latest/markdown/podman-machine.1.html). For a new installation, `podman machine init` creates a VM and `podman machine start` starts it; inspect existing machines first with `podman machine list` rather than resetting them. These steps are not required for native Linux.

Run the hello world example:

``` sh
podman run --rm quay.io/podman/hello
```

Historical 0xfab1.net image example, using the **same fully qualified reference** for pulling and running:

``` sh
podman pull docker.io/0xfab1/0xfab1.net:latest
podman run --rm docker.io/0xfab1/0xfab1.net:latest
```

`podman run 0xfab1.net` names a different short-name image and may trigger registry resolution. Check that the historical image/tag is still available; pin a reviewed tag/digest for reproducibility. Running an image does not publish its ports: add a loopback-bound mapping for the image's documented service port if needed. Bind mounts and published ports still grant access to host data/networking; rootless is not an absolute security boundary.
