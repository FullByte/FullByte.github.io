---
date: 2023-12-22
modified: 2023-12-22
description: M5Stack Core2 ESP32 IoT Development Kit
tags:
- Tech
- Hardware
---

# M5Stack Core2

The original [M5Stack Core2](https://docs.m5stack.com/en/core/Core2) is an ESP32 IoT development kit with a 2-inch capacitive touch display, speaker, microphone, RTC, vibration motor and IMU. It has 16 MB flash and 8 MB PSRAM. The three front dots are touch regions, not separate mechanical buttons.

## Getting started

Use the model-specific instructions for [Arduino](https://docs.m5stack.com/en/arduino/m5core2/program) or [UIFlow](https://docs.m5stack.com/en/uiflow/m5core2/program). Select Core2 rather than Core/CoreS3 when choosing a board or firmware image, and check whether your hardware is the original Core2 or a later revision before using power-management and peripheral examples.

Connect with a USB-C data cable and identify the serial port. A charging connection alone does not prove that the computer can communicate with the device. The display, touch controller, power manager and internal peripherals require the Core2-specific initialization provided by its libraries.

Module compatibility is also model-specific: the manufacturer notes that Core2's vibration motor interferes with the original Base-series bases. Check the documented stacking arrangement instead of assuming every M5Stack base fits.

<https://m5stack.com/>
