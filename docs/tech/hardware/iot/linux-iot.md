---
date: 2023-12-22
modified: 2023-12-22
description: Identify Linux USB serial ports, grant group-based access and diagnose a busy device.
tags:
- Tech
- Hardware
---

# Linux IoT

## Identify the serial device

USB serial adapters commonly appear as `/dev/ttyUSB0` or `/dev/ttyACM0`; the number can change after reconnecting. Check the device and its owning group first:

``` sh
PORT=/dev/ttyUSB0
ls -l "$PORT"
id -nG
```

`/dev/tty` is the process's controlling terminal, and `/dev/tty0` is a virtual-console device. Neither is a generic name for an ESP32 or other USB serial adapter. An error naming one of them can mean the wrong port was selected.

## Permissions

On Debian/Ubuntu systems where the serial device belongs to `dialout`, add your user to that group, then log out of the session and log back in:

```sh
sudo usermod -aG dialout "$USER"
```

Confirm the new group membership with `id -nG`. Other distributions can use a different group or udev access rules; follow the device's actual permissions rather than assuming `dialout`.

Do not use `chmod a+rw /dev/tty` as a serial-device fix. It targets the wrong device, grants access to everyone and does not establish persistent permissions for a reconnecting USB adapter.

## Busy port

Find which process has the selected device open:

```sh
fuser -v "$PORT"
```

Close the corresponding serial monitor, terminal or IDE connection, then retry. If process details are hidden, repeat the inspection with `sudo`. `fuser -k` kills processes using a device; it does not “kill a port” and should not be the first diagnostic step.
