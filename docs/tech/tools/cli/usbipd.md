---
date: 2023-12-22
modified: 2023-12-22
description: Share USB devices from Windows with WSL 2 using usbipd-win, including binding, attachment, permissions, and cleanup.
tags:
- Tech
- Tools
---

# usbipd

| What    | Where                                                               |
|---------|---------------------------------------------------------------------|
| Source  | <https://github.com/dorssel/usbipd-win>                              |
| Docs    | <https://learn.microsoft.com/windows/wsl/connect-usb>               |
| Install | `winget install --interactive --exact dorssel.usbipd-win`           |

## Setup

### Prerequisites on Windows

These commands use usbipd-win 5.0 or newer and WSL 2 on a supported Windows installation. The WSL kernel must be at least 5.10.60.1; current Store WSL includes a suitable kernel.

- Update WSL: `wsl --update`.
- List installed distributions and their WSL versions: `wsl --list --verbose` (`wsl --list --online` lists available downloads).
- Optionally choose your installed default distribution: `wsl --set-default Ubuntu`.
- Open a WSL shell and keep it running while attaching the device.

Use the interactive installer so you can control a restart if driver installation requires one. Installation adds a service and a firewall rule allowing local subnets; review its scope, particularly on shared networks (USB/IP uses TCP port 3240).

### Prerequisites for WSL

``` sh
sudo apt update
sudo apt install usbutils
```

`usbutils` provides `lsusb` on Debian/Ubuntu. Current usbipd-win attachment does not require building Linux tools or manually selecting a Linux `usbip` client.

In Windows PowerShell, first identify the device:

``` ps1
usbipd list
```

Replace `4-4` below with its actual BUSID. Share it once from an **administrator** PowerShell:

``` ps1
usbipd bind --busid 4-4
```

Then attach from an ordinary Windows PowerShell while WSL is running:

``` ps1
usbipd attach --wsl --busid 4-4
```

Inside WSL, use `lsusb` or `lsusb -t` to verify detection. The device is unavailable to Windows while attached and is accessible to all WSL 2 distributions, not isolated to one distribution.

For a serial adapter, inspect the actual device and its group, for example `ls -l /dev/ttyUSB1`. On Ubuntu, membership in `dialout` commonly grants access:

``` sh
sudo usermod -aG dialout "$USER"
```

Start a new login session before testing permissions. Other devices may require vendor-specific udev rules or kernel drivers. Avoid transient `chown` changes and arbitrary writes such as `echo Test`: use a device-appropriate tool and confirm what it will do.

When finished, run in Windows:

``` ps1
usbipd detach --busid 4-4
```

Attachment does not persist after unplugging, device resets, or rebooting. Sharing with `bind` does persist; remove it from an administrator PowerShell when no longer needed:

``` ps1
usbipd unbind --busid 4-4
```
