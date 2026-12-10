---
date: 2023-12-22
modified: 2024-02-23
description: Raspberry Pi OS headless setup, current and legacy display/network configuration, discovery and connection diagnostics.
tags:
- Tech
- Hardware
---

# Raspberry Pi

Alternative OS: <https://dietpi.com/>

The settings below depend on the operating system and release. Raspberry Pi OS uses NetworkManager by default from **Bookworm onwards**; older guides often assume a standalone `wpa_supplicant`/dhcpcd setup. DietPi and other distributions can differ.

## Config

### Display Rotation

For a current desktop installation, use its display configuration tool to select the monitor and orientation. Recent Raspberry Pi OS versions provide this under **Control Centre → Screens**; Bookworm uses its screen-configuration tools. For a console-only KMS installation, use the display settings in the kernel command line as described in the [official configuration guide](https://www.raspberrypi.com/documentation/computers/configuration.html).

`display_rotate` belongs to the legacy firmware display stack, not a general desktop-rotation command for modern KMS systems. On an older installation that supports it, put **one** selected value in `/boot/config.txt`:

``` ini
display_rotate=1
```

The legacy values are `0` for no rotation, `1` for 90°, `2` for 180° and `3` for 270°. Listing all four assignments would leave the last one effective rather than offer four choices. Current Raspberry Pi OS normally mounts its boot configuration under `/boot/firmware/`; changing the path does not make a legacy setting work with KMS.

### Headless Setup

When writing a fresh Raspberry Pi OS image, use **Raspberry Pi Imager's customization settings** to create your user, set a hostname, configure Wi-Fi/country and enable SSH with password or public-key authentication. Do not assume the old `pi`/`raspberry` credentials exist.

An empty file named `ssh` on the boot partition can also enable the SSH server. On a Linux computer with the SD card mounted, use its actual boot-volume mount point:

``` sh
touch "/path/to/sd/card/boot-volume/ssh"
```

The file must be named `ssh`, not `ssh.txt`. Enabling SSH alone does not create a user or configure networking. Once the device is reachable, connect with your configured username and hostname/IP.

### Configure WiFi

On a current Raspberry Pi OS installation, use the desktop network menu or NetworkManager. Check the actual interface name before using the example `wlan0`:

``` sh
nmcli device status
nmcli device wifi list ifname wlan0
sudo nmcli --ask device wifi connect "WiFi" ifname wlan0
ip -brief address show wlan0
```

`--ask` prompts for the password rather than placing it directly in the command. Set the WLAN country through Imager or `sudo raspi-config` if it has not been configured.

### Legacy Wi-Fi configuration

Only on an installation already using standalone `wpa_supplicant`, edit `/etc/wpa_supplicant/wpa_supplicant.conf` and add a network block like this, preserving its existing country and control-interface settings:

``` ini
network={
    ssid="WiFi"
    psk="WiFiPassword"
}
```

Ask that running instance to reload the configuration:

``` sh
sudo wpa_cli -i wlan0 reconfigure
```

This requires its control socket to be available. Do not launch a second `wpa_supplicant` over the instance managed by NetworkManager. Repeated `ifdown`/`ifup` or restarting `networking` does not fix an incorrect password, country setting or a different network manager, and can interrupt remote access.

## Helper

### Find Raspberry Pi in network

Start with the router's DHCP leases or the configured hostname, such as `raspberrypi.local`, when mDNS is available on your network. On the Pi itself, `hostname -I` prints its assigned addresses.

Windows' ARP cache can provide clues:

```cmd
arp -a
```

On Linux, `arp-scan` can discover IPv4 devices on the directly connected network. Use your actual network interface:

``` sh
sudo arp-scan --localnet --interface=eth0
```

The old filter `b8:27:eb` matches only some Raspberry Pi network adapters. Newer boards, USB adapters and randomized addresses can have other prefixes. Neither the Windows ARP cache nor an ARP scan guarantees identification of every Pi or reaches devices across routers.

### Stress test

Tools to stress test your Raspberry Pi:

- <https://github.com/nschloe/stressberry>
- <https://github.com/akopytov/sysbench>
- <https://github.com/ColinIanKing/stress-ng>

### Stable Wi-Fi and Bluetooth

Diagnose which layer failed before resetting anything: Wi-Fi association, DHCP addressing, routing, DNS or the remote service. A failed `ping google.com` can be a DNS, Internet or ICMP issue rather than a Wi-Fi failure, so it is not a sound trigger for an endless reconnect loop.

For a NetworkManager installation:

``` sh
nmcli device status
nmcli -f NAME,TYPE,DEVICE connection show
ip -brief address
ip route
journalctl -u NetworkManager -b --no-pager
```

Check that the intended saved profile permits autoconnection. If a manual reconnect is needed, use that profile's actual name:

``` sh
sudo nmcli connection up "WiFi"
```

Pairing and trusting a Bluetooth device with `bluetoothctl` does not guarantee automatic reconnection. It also depends on the device, Bluetooth profile and managing application. Inspect `bluetoothctl info` with the device address and `journalctl -u bluetooth -b --no-pager` for the actual state.

Check the power supply, radio signal and OS/firmware updates when investigating drops. A USB wireless adapter with an external antenna can help some setups, but the built-in radio does not necessarily provide an antenna connector. A DHCP reservation can make the address predictable; it does not repair a failing wireless link.
