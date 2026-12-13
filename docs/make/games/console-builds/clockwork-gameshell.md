---
date: 2023-12-22
modified: 2023-12-22
description: ClockworkOS setup notes for GameShell networking, file transfers and PICO-8.
tags:
- Making
- Games
---

# Clockwork GameShell {#clockwork-gameshell}

I use ClockworkOS on my [ClockworkPi GameShell](https://www.clockworkpi.com/).

- Default user: cpi
- Default password: cpi

## Connect via WiFi

- Connect the GameShell to a 2.4 GHz Wi-Fi network. Open **TinyCloud** to see its IP address and login details.
- Connect from a PC on the same network, replacing the example address with the one shown: `ssh cpi@192.168.178.22`.

![gameshell-connect-shh](_gameshell-connect-shh.webp)

For graphical file transfers, use an SFTP client with the same address and SSH credentials.

## Connect via USB

### Windows

To connect via USB:

- Connect the GameShell to the PC with a USB data cable.
- On the GameShell, open **Settings** -> **Network gateway switch** -> **USB Ethernet**. Read the device's IP address from the screen.
- Windows may initially show an unidentified or incorrectly classified USB device:

![gameshell-com-device](_gameshell-com-device-found.webp)

- In Device Manager, identify the GameShell USB device and update its driver to **Remote NDIS Compatible Device**. ClockworkPi also provides an [RNDIS driver for Windows](https://github.com/clockworkpi/USB-Ethernet/blob/master/RNDIS%20driver%20for%20WIN.zip). The result should be a USB Ethernet adapter, not a serial COM connection.

![gameshell-update-driver](_gameshell-update-driver.webp)

- Give the PC's USB Ethernet adapter a different address in the same subnet. For example, if the GameShell shows `192.168.10.1`, use `192.168.10.2` with subnet mask `255.255.255.0` on the PC.
- Connect using SSH or SFTP to the address shown on the GameShell.

### Linux

This static USB setup uses `10.0.0.2` for the GameShell and `10.0.0.1` for the Linux PC, following the [original guide](https://forum.clockworkpi.com/t/usb-eth-connect-gameshell-to-linux-pc/1643).

On the GameShell, configure `usb0` in `/etc/network/interfaces`:

``` txt
allow-hotplug usb0
auto usb0
iface usb0 inet static
address 10.0.0.2
netmask 255.255.255.0
gateway 10.0.0.1
dns-nameservers 1.1.1.1
```

The DNS setting above uses `resolvconf` integration. On an image that manages `/etc/resolv.conf` directly, put `nameserver 1.1.1.1` in that file instead. Reconnect USB after applying the interface settings.

On the Linux PC, use `lsusb` to identify the USB Ethernet gadget and `ip -br link` to find its network-interface name.

Set these variables to the PC's actual Internet and GameShell interface names; these are examples:

``` sh
internet_interface=enp3s0
gameshell_interface=usb0
```

Assign the PC's USB address:

``` sh
sudo ip link set dev "$gameshell_interface" up
sudo ip addr add 10.0.0.1/24 dev "$gameshell_interface"
```

For Internet access through the PC, enable forwarding and add rules scoped to this USB subnet:

``` sh
sudo sysctl net.ipv4.ip_forward=1
sudo iptables -t nat -A POSTROUTING -s 10.0.0.0/24 -o "$internet_interface" -j MASQUERADE
sudo iptables -A FORWARD -i "$gameshell_interface" -o "$internet_interface" -s 10.0.0.0/24 -j ACCEPT
sudo iptables -A FORWARD -i "$internet_interface" -o "$gameshell_interface" -d 10.0.0.0/24 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
```

These commands set up the current session. Connect with `ssh cpi@10.0.0.2`; on the GameShell, use `ping -c 3 clockworkpi.com` to check connectivity and DNS.

## Settings

### Update

Update the package lists and installed packages over SSH:

``` sh
sudo apt-get update
sudo apt-get upgrade
```

Use the repositories and archive-keyring package for the distribution identified in `/etc/os-release`.

### WiFi power saving

Disable Wi-Fi power saving on `wlan0`:

``` sh
sudo iw dev wlan0 set power_save off
sudo iw dev wlan0 get power_save
```

For images using `ifupdown`, save this hook as `/etc/network/if-up.d/powersave_off`:

``` sh
#!/bin/sh
set -eu

[ "${IFACE:-}" = wlan0 ] || exit 0
[ "${MODE:-}" = start ] || exit 0
[ "${ADDRFAM:-}" = inet ] || exit 0

exec /sbin/iw dev "$IFACE" set power_save off
```

Make it executable:

``` sh
sudo chmod +x /etc/network/if-up.d/powersave_off
```

## Copy Games

For images with the `games` SMB share enabled, open `\\192.168.178.22\games` in Windows Explorer and copy games into the appropriate system folder. Replace the example address with the one shown in TinyCloud.

Alternatively, copy an SNES ROM over SSH with `scp`, using the GameShell's actual address:

``` sh
scp game.sfc cpi@192.168.178.22:~/games/snes/
```

## PICO-8

[PICO-8](https://www.lexaloffle.com/) is a fantasy console for making, sharing and playing tiny games and other computer programs. It feels like a regular console, but runs on Windows / Mac / Linux. When you turn it on, the machine greets you with a command line, a suite of cartridge creation tools, and an online cartridge browser called SPLORE.

- After purchasing PICO-8, download the Raspberry Pi archive from your downloads page.
- Use TinyCloud to find the GameShell's address, then copy the archive over SCP or SFTP to `~/games/PICO-8/`, keeping its original filename.
- Select PICO-8 in the GameShell launcher to install an archive supported by its installer. The supported filenames are listed in the launcher's [package information](https://github.com/clockworkpi/launcher/blob/master/Menu/GameShell/50_PICO-8/compkginfo.json).
- For manual installation, extract the archive so the executable is at `~/games/PICO-8/pico-8/pico8_dyn`. The launcher's [start script](https://github.com/clockworkpi/launcher/blob/master/Menu/GameShell/50_PICO-8/PICO-8.sh) runs that executable with `-splore -draw_rect 32,0,256,240`.
- To leave a game, press **MENU** and choose **Exit to Splore**. From Splore, press **MENU** again and choose **Shutdown PICO-8** to return to the GameShell launcher.

### Games

- Cab Ride: Drive a train, forever, through a dreamlike land <https://www.lexaloffle.com/bbs/?tid=41332> and <https://powersaurus.itch.io/cab-ride>
- Poom: Mars base, Union Aerospace Corporation experiments opened a portal to Hell. You appear to be the last human, fight your way out! <https://freds72.itch.io/poom>

### Tools

- Pico CAD: picoCAD is a program to build and texture lowpoly 3D models <https://johanpeitz.itch.io/picocad>
- z-machine interpreter <https://christopherdrum.itch.io/statusline>
