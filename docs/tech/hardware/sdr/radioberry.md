---
date: 2024-09-27
modified: 2024-12-17
description: Radioberry build notes for Raspberry Pi OS, including WDSP prerequisites and FPGA-specific installation.
tags:
- Tech
- Hardware
---

# Radioberry

Radioberry is an SDR radio board for the Raspberry Pi, using an AD9866 front end and a Cyclone 10LP FPGA. The [upstream wiki](https://github.com/pa3gsb/Radioberry-2.x/wiki) describes the supported hardware and software stack.

## Build prerequisites

The original setup used **Raspberry Pi OS, 64-bit**. The repository's root Makefile defaults to its `SBC/rpi-4` stack; this is not a universal Pi 5 installer. Check the [current Raspberry Pi setup notes](https://github.com/pa3gsb/Radioberry-2.x/wiki/Raspberry-PI-Setup) and the files for your hardware before building.

Install the compiler tools and development libraries. The original dependency list omitted FFTW3, which WDSP needs:

``` sh
sudo apt update &&
sudo apt install git build-essential pkg-config libpulse-dev libgtk-3-dev \
    libasound2-dev libcurl4-openssl-dev libusb-1.0-0-dev \
    libfftw3-dev libi2c-dev libgpiod-dev device-tree-compiler
```

The kernel module also needs headers matching the **running** kernel. Install the corresponding headers package for your OS release; the old `raspberrypi-kernel-headers` package name is not universal. Check the build directory before compiling:

``` sh
uname -r
ls -ld "/lib/modules/$(uname -r)/build"
```

## Obtain the source

Clone into a working directory you want to keep, rather than relying on `/tmp` across reboots. The WDSP and piHPSDR sources are submodules:

``` sh
git clone --depth=1 https://github.com/pa3gsb/Radioberry-2.x.git &&
cd Radioberry-2.x &&
git submodule update --init --recursive --depth=1
```

Record `git rev-parse HEAD` and `git submodule status` with the build notes. A shallow checkout does not pin future clones to the same revisions.

## Build the components

Build and install WDSP **before** linking piHPSDR. Merely building `wdsp/libwdsp.so` does not put its library and header in the compiler's system search paths. The [upstream Makefiles](https://github.com/pa3gsb/Radioberry-2.x/blob/master/Makefile) build several components, not a single application:

``` sh
make -C wdsp -j"$(nproc)" &&
sudo make -C wdsp install &&
sudo ldconfig &&
make CFLAGS="-g -Wno-deprecated-declarations -I../wdsp" -j"$(nproc)"
```

This builds the kernel module, firmware-loading program, WDSP and piHPSDR for the Makefile's selected stack. It does not by itself configure the device-tree overlay, install a boot service or prove that the radio works.

## Installation and FPGA selection

The original installation command was:

``` text
sudo make install FPGATYPE=CL016
```

`CL016` selects gateware for the 10CL16 FPGA; a 10CL25 board needs `CL025`. Use the actual FPGA fitted to the board, not a setting inferred from the Raspberry Pi model.

Do not treat that root install target as a complete installer without inspecting the checkout. The reviewed Makefile only **echoes** the driver-install command and does not install the firmware-loading executable through its component's install target. Gateware, kernel module/overlay, firmware loader and service configuration are separate installation steps. Follow the hardware-specific upstream procedure and verify each installed component before starting the service.

A successful compile is not an RF functional test, and these notes do not establish compatibility with every current Raspberry Pi OS/kernel combination.
