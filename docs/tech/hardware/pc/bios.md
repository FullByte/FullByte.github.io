---
date: 2023-12-22
modified: 2023-12-22
description: Distinguish boot-device selection from BIOS/UEFI setup, with common startup keys and Framework-specific notes.
tags:
- Tech
- Hardware
---

# BIOS

## Boot Menu

The one-time boot menu selects a device for this boot; BIOS/UEFI setup changes firmware settings. Their keys are often different. The entries below are common starting points, not guarantees for every model. Check the startup prompt or the model's manual; some firmware requires enabling its boot-menu key first.

| Manufacturer | Key              |
|--------------|------------------|
| Acer         | F12 (may need enabling in setup) |
| Apple, Intel Mac | Hold Option at startup |
| Apple silicon Mac | Hold the power button until startup options appear |
| Asus         | Esc              |
| Clevo        | F7               |
| Dell         | F12              |
| Fujitsu      | F12, Esc         |
| HP           | F9               |
| Huawei       | F12              |
| Intel        | F10              |
| Lenovo       | F12, Novo        |
| MSI          | F11              |
| Samsung      | Esc or F12, model-dependent |
| Sony         | F11 or Esc, model-dependent |
| Toshiba      | F12              |
| Other models | Consult the model's manual |

`F2` on many Acer/Samsung models opens firmware setup rather than the one-time boot menu. Apple startup options are not a PC-style BIOS setup screen.

## Framework Laptop

The [Framework instructions](https://knowledgebase.frame.work/en_us/how-do-i-enter-the-bios-on-the-framework-laptop-HydmWf5Ad) distinguish these actions. Tap the key while starting from powered off; check Fn-lock behavior if the function keys are not recognized.

| Key | Action                                                          |
|-----|-----------------------------------------------------------------|
| F2  | Enter the BIOS setup menu                                       |
| F10 | (On Framework Laptops with i7-1185G7) Enter the vPro setup menu |
| F12 | Boot device selection screen                                    |
