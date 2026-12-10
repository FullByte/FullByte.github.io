---
date: 2023-12-22
modified: 2025-01-09
description: Esptool.py is a Python-based, open source, platform independent utility to communicate with the ROM bootloader in Espressif SoCs.
tags:
- Tech
- Hardware
---

# ESP32

Esptool is a Python-based, open-source utility for communicating with the ROM bootloader in [Espressif SoCs](https://www.espressif.com/en/products/socs). It can identify the chip and attached flash, as well as read or program firmware.

The current release requires Python 3.10 or newer. Install it in a dedicated virtual environment or use the esptool supplied by your ESP-IDF environment, rather than upgrading an SDK's dependencies independently. With the intended environment active:

```sh
python -m pip install esptool
```

Use the actual serial port from Windows Device Manager (`COM4` here), or a Linux device such as `/dev/ttyUSB0`. Close other applications using that port. With esptool v5:

```sh
python -m esptool --port COM4 flash-id
```

`flash-id` reads the external flash ID and detected size; the connection output also identifies the ESP chip. It does not verify the contents or compatibility of installed firmware. Boards without automatic bootloader entry may need their board-specific BOOT/EN procedure.

Older v4 instructions used `esptool.py -p COM4 flash_id`. The [v5 migration guide](https://docs.espressif.com/projects/esptool/en/latest/esp32/migration-guide.html) explains the command-name changes. The screenshot below is historical output:

![esptool](_esptool1.webp)

More information [here](https://docs.espressif.com/projects/esp-idf/en/latest/esp32/get-started/establish-serial-connection.html) and [here](https://docs.espressif.com/projects/esptool/en/latest/esp32/)
