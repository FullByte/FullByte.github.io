---
date: 2024-12-04
modified: 2024-12-05
description: Flipper Zero experiments with an external GNSS module and a radio-scanning setup.
tags:
- Tech
- Hardware
---

# Flipper Zero

Flipper Zero is a handheld tool for exploring radio and hardware interfaces. Start with the [official first-start guide](https://docs.flipper.net/zero/basics/first-start), including microSD setup and firmware updates through qFlipper or the mobile app.

## External GNSS module

The first photo shows an external GNSS board connected to the Flipper's GPIO header. Its application displays position, speed, altitude and fix information. The GNSS module and compatible application are additional parts of this setup, not something supplied by the standard firmware alone.

![Flipper Zero with an external GNSS board and fix information](_flipper_gps.webp)

## Radio-scanning setup

The second photo also includes external radio hardware. Although the original filename calls it a Bluetooth scan, the exact board, application and firmware are not recorded; the photo alone is insufficient to identify the protocol or reproduce the setup.

![Flipper Zero alongside external radio hardware and scan displays](_flipper_bluetooth_scan.webp)

For module connections, use the [official GPIO pinout and electrical requirements](https://docs.flipper.net/zero/gpio-and-modules). Pin assignments and supply voltages must come from the particular module's documentation, not from the appearance of its connector.
