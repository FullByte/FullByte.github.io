---
date: 2023-12-22
modified: 2026-12-12
description: Record, stream and use OBS Studio as a virtual camera.
tags:
- Tech
- Tools
---

# OBS

OBS Studio records and streams scenes assembled from video, audio and other sources.

| What          | Where                                      |
|---------------|--------------------------------------------|
| Official Page | <https://obsproject.com/>                  |
| Source        | <https://github.com/obsproject/obs-studio> |
| Windows       | `choco install obs-studio`                   |
| Linux         | [Official installation guide](https://obsproject.com/kb/linux-installation) |

## Links

- OBS + [Restream](https://restream.io/) can stream to multiple destinations; free-plan limits and destination requirements vary. Check the current plan rather than assuming unlimited free streaming.
- VR Streaming <https://github.com/baffler/OBS-OpenVR-Input-Plugin>
- StreamFX: <https://github.com/Xaymar/obs-StreamFX/releases>
- Input overlay <https://github.com/univrsal/input-overlay>
- Historical Windows virtual-camera plugin: <https://github.com/CatxFish/obs-virtual-cam>. Modern OBS has a built-in virtual camera.

Check each plugin's maintenance status and compatibility with your OBS version and operating system before installing it. A Windows plugin is not interchangeable with a Linux plugin.

## OBS-virtual-cam

Use the [built-in virtual camera](https://obsproject.com/kb/virtual-camera-guide) in current OBS Studio:

1. Prepare a scene and check what it shows.
2. In **Controls**, select **Start Virtual Camera**.
3. In your conferencing app's camera settings, select **OBS Virtual Camera** (the exact device name can vary).
4. Select **Stop Virtual Camera** when finished.

The virtual camera carries video, not automatically OBS's mixed audio. Select an appropriate microphone/audio input separately in the conferencing app.

On Linux, virtual-camera output requires a compatible `v4l2loopback` kernel module. Use your distribution's instructions; kernel updates and Secure Boot can affect module loading. The old **Tools > v4l2 Video Output** workflow refers to a separate Linux plugin, not the CatxFish Windows plugin.

The camera's settings can output Program, Preview, a scene or a source. In particular, Preview output can expose scene edits in Studio Mode; choose deliberately and check for private windows before joining a call.

## Install on Ubuntu

For Ubuntu releases supported by the current OBS PPA:

``` sh
sudo add-apt-repository ppa:obsproject/obs-studio
sudo apt update
sudo apt install obs-studio
```

Alternatively, use the official Flathub package from the installation guide. Distribution packages may be older, and Flatpak plugins need to match that packaging; avoid mixing plugin installation paths.
