---
date: 2024-09-18
modified: 2024-12-17
description: HackRF One host tools, firmware updates and persistent recovery after DFU boot.
tags:
- Tech
- Hardware
---

# HackRF One

HackRF One is a half-duplex software-defined radio: it can receive or transmit, but not both simultaneously. Its supported radio range is 1 MHz to 6 GHz; see the [device documentation](https://hackrf.readthedocs.io/en/latest/hackrf_one.html).

Get host software and firmware from the [HackRF releases](https://github.com/greatscottgadgets/hackrf/releases). When upgrading, use matching `libhackrf`, host tools and firmware from the intended release. These instructions target **HackRF One**, not HackRF Pro; select the `hackrf_one_usb` files even if current upstream examples show a different model.

## Kali

For a broad collection of software-defined radio tools, install the `kali-tools-sdr` metapackage:

``` sh
sudo apt install kali-tools-sdr
```

For just the HackRF command-line tools, install the smaller [`hackrf` package](https://www.kali.org/tools/hackrf/):

``` sh
sudo apt install hackrf
```

This package contains a set of command line utilities:

- hackrf_clock: HackRF clock configuration utility
- hackrf_cpldjtag: program the CPLD on applicable older firmware
- hackrf_debug: chip register read/write/config tool
- hackrf_info: probe device and show configuration
- hackrf_operacake: control an Opera Cake antenna-switching board
- hackrf_spiflash: read and write SPI-flash images
- hackrf_sweep: perform frequency sweeps
- hackrf_transfer: file-based SDR receive/transmit

Check whether the host can enumerate the device and inspect the reported board and firmware versions:

``` sh
hackrf_info
```

If access fails, check the package's udev rules and reconnect the device before assuming the firmware is broken. Enumeration is not a test of RF reception or transmission.

## Firmware

A working HackRF already has firmware. Kali also provides a `hackrf-firmware` package containing firmware images; installing it on the host does **not** flash the device:

``` sh
sudo apt install hackrf-firmware
```

Use either the appropriate packaged images or a matching upstream release. The [official update procedure](https://hackrf.readthedocs.io/en/latest/updating_firmware.html) distinguishes persistent SPI-flash updates (`.bin`) from temporary DFU loads (`.dfu`).

## Regular Firmware Update

To update the firmware on a working HackRF One, use the hackrf_spiflash program.

Get the latest firmware `hackrf_one_usb.bin` (should be in subfolder `firmware-bin`) from the [latest release package](https://github.com/greatscottgadgets/hackrf/releases/latest) and run:

``` sh
hackrf_spiflash -w hackrf_one_usb.bin
```

Run this from the directory containing the extracted image, or supply its full path. After a successful write, reset or reconnect the HackRF and run `hackrf_info` again to check the reported firmware.

Firmware before release 2021.03.1 can require a separate CPLD update; follow the instructions for that release rather than treating it as a mandatory step for current firmware.

## Recovering the SPI Flash Firmware for HackRF One

DFU boot mode is normally only needed if the firmware is not working properly or has never been installed.

The LPC4330 microcontroller on HackRF is capable of booting from several different code sources. By default, HackRF boots from SPI flash memory (SPIFI). It can also boot HackRF in DFU (USB) boot mode. In DFU boot mode, HackRF will enumerate over USB, wait for code to be delivered using the DFU (Device Firmware Update) standard over USB, and then execute that code from RAM. The SPIFI is normally unused and unaltered in DFU mode.

Make sure `dfu-util` is installed:

``` sh
sudo apt-get install dfu-util
```

Start the HackRF One in DFU boot mode:

1. With the device connected, press and hold the DFU button.
2. While holding DFU, press and release RESET.
3. Release DFU; the 3V3 LED should illuminate.
4. Run `dfu-util --list` to verify that a DFU device is present.

Get the latest firmware from the [latest release package](https://github.com/greatscottgadgets/hackrf/releases/latest).
You should only use a firmware image with a filename ending in ".dfu" over DFU, not firmware ending in ".bin".
Use `hackrf_one_usb.dfu` from the release's `firmware-bin` directory. Keep the corresponding `.bin` file for the persistent write afterward.

Check whether the USB device is visible with `lsusb`. Mine showed up as:

``` text
Bus 003 Device 004: ID 1fc9:000c NXP Semiconductors LPC4330FET180 [ARM Cortex M4 + M0] (device firmware upgrade mode)
```

Run `dfu-util --list` to inspect the DFU device ID. Example output:

``` text
dfu-util 0.11

Copyright 2005-2009 Weston Schmidt, Harald Welte and OpenMoko Inc.
Copyright 2010-2021 Tormod Volden and Stefan Schmidt
This program is Free Software and has ABSOLUTELY NO WARRANTY
Please report bugs to http://sourceforge.net/p/dfu-util/tickets/

Found DFU: [1fc9:000c] ver=0100, devnum=4, cfg=1, intf=0, path="3-2", alt=0, name="DFU", serial="ABCD"
```

With the downloaded `.dfu` file, use `dfu-util` to load firmware into **RAM**. Select the actual DFU device ID:

``` sh
dfu-util --device 1fc9:000c --alt 0 --download hackrf_one_usb.dfu
```

Example output:

``` text
dfu-util 0.11

Copyright 2005-2009 Weston Schmidt, Harald Welte and OpenMoko Inc.
Copyright 2010-2021 Tormod Volden and Stefan Schmidt
This program is Free Software and has ABSOLUTELY NO WARRANTY
Please report bugs to http://sourceforge.net/p/dfu-util/tickets/

dfu-util: Warning: DFU suffix CRC does not match
dfu-util: A valid DFU suffix will be required in a future dfu-util release
Opening DFU capable USB device...
Device ID 1fc9:000c
Device DFU version 0100
Claiming USB DFU Interface...
Setting Alternate Interface #0 ...
Determining device status...
DFU state(2) = dfuIDLE, status(0) = No error condition is present
DFU mode device DFU version 0100
Device returned transfer size 2048
Copying data from PC to DFU device
```

This historical transcript includes a DFU suffix CRC warning and ends during transfer. It is not evidence of a completed download; use an unmodified release image and check the command's result rather than ignoring a checksum warning.

After a successful RAM load, `lsusb` should identify the running HackRF firmware, for example:

``` text
Bus 003 Device 005: ID 1d50:6089 OpenMoko, Inc. Great Scott Gadgets HackRF One SDR
```

That change of USB identity does **not** make the recovery persistent. While the RAM-loaded firmware is running, write the matching `.bin` to SPI flash:

``` sh
hackrf_spiflash -w hackrf_one_usb.bin
```

After a successful write, reset or reconnect normally, without holding DFU, and check with `hackrf_info`. A DFU-only load is lost when the device is reset or powered off.
