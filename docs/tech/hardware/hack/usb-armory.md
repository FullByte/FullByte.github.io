---
date: 2023-12-22
modified: 2023-12-22
description: Connect to a Linux-based USB armory over USB Ethernet from Windows.
tags:
- Tech
- Hardware
---

# USB Armory

<https://inversepath.com/usbarmory>
<https://github.com/usbarmory/armory-boot>
<https://groups.google.com/g/usbarmory?pli=1>

These notes concern a USB armory running a Linux image with Ethernet-over-USB enabled. USB functions, addresses and credentials depend on the installed image; a bare board or a different application need not expose the same interface. Use the [getting-started guide](https://github.com/usbarmory/usbarmory/wiki/Starting) for your Mk I/Mk II model and boot medium.

## Windows 10 Driver Issue

For the reference Linux image, Windows should expose a USB Ethernet/RNDIS network adapter. If it instead shows only a serial device such as COM3, check the image's USB gadget configuration and the interface's hardware IDs before changing drivers. A serial interface can be intentional; a COM port alone does not prove that Windows selected the wrong driver.

The old `mod-duo-rndis.zip` workaround was not accompanied by a source or version. Prefer the image-specific [host-communication instructions](https://github.com/usbarmory/usbarmory/wiki/Host-communication#setup--connection-sharing-windows-7-8-10), which link relevant RNDIS drivers, rather than applying an unrelated driver archive.

## Connect to USB armory

The [reference Debian image](https://github.com/usbarmory/usbarmory-debian-base_image/releases/latest) uses `10.0.0.1/24` on the armory and runs a DHCP server. Try automatic addressing on the USB network adapter first.

If manual addressing is needed, set the **host's USB network adapter**, not its normal Internet adapter, to:

``` text
IP:      10.0.0.2
Subnet:  255.255.255.0
Gateway: leave blank for a direct local connection
```

The armory's default gateway is `10.0.0.2`, the host. That is not a gateway to assign back to the host itself. SSH over this local link does not require Internet sharing.

For that reference image, connect with:

``` sh
ssh usbarmory@10.0.0.1
```

The reference image's initial username and password are both `usbarmory`, not `usbamory`. Other images can differ. Change the initial password with `passwd` after logging in.

## Optional Internet access

Internet access requires routing/NAT through the host, not just assigning an IP address. Windows Internet Connection Sharing normally uses `192.168.137.0/24`; following that route requires matching addresses and gateway settings on both sides instead of mixing it with the `10.0.0.0/24` example. Follow the upstream sharing procedure, then check DNS and package-repository access from the armory before running updates.
