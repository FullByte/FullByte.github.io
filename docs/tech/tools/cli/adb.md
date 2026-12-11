---
date: 2023-12-22
modified: 2026-12-11
description: Android Debug Bridge setup, per-user app removal, device-specific bootloader operations, and driver troubleshooting.
tags:
- Tech
- Tools
---

# adb

| What     | Where                                                          |
|----------|----------------------------------------------------------------|
| Download | <https://developer.android.com/studio/releases/platform-tools> |
| Docs     | <https://developer.android.com/studio/command-line/adb>        |
| Windows  | `choco install adb`                                            |
| Ubuntu   | `sudo apt -y install adb`                                  |

Prerequisites

- Install the current **Android SDK Platform-Tools** from Google; a separate "Minimal ADB and Fastboot" bundle is not required.
- Enable Developer options and **USB debugging** on a device you own/administer.
- Unlock the phone and approve the computer's RSA debugging key. Use a data-capable USB cable and, on Windows, the appropriate signed OEM/Google USB driver.
- Check `adb devices -l`: `unauthorized` needs approval on the phone; `offline` is not a usable connection. With multiple devices, select one with `adb -s SERIAL ...`; `-d` requires exactly one USB device.

Turn off debugging or revoke computer authorisations when no longer needed. Debugging access grants substantial control over the device.

Recovery Mode

Button combinations vary by manufacturer/model. The following is a common pattern, not a universal procedure; follow your device's instructions.

1. Power off the phone
2. Hold the Power button + the Vol Down button to boot into the Bootloader
3. Select Recovery Mode and press the Power button
4. If you are trying to get into recovery mode, and see an android on his back with No Command, then press and hold Power, then tap Volume Up once, then release Power. This will display the Recovery Mode Menu

## Unlock bootloader

**Back up first: unlocking normally performs a factory reset and weakens the device's verified-boot protection.** Enable **OEM unlocking** if supported and follow the manufacturer's unlock policy; some devices cannot be unlocked.

``` sh
adb -d reboot bootloader
fastboot devices
fastboot flashing unlock
```

Confirm on the device if prompted. `fastboot oem unlock` is a **legacy, manufacturer-specific alternative**, not a command to run in addition to `fastboot flashing unlock`. Do not relock a bootloader with incompatible/custom images. See [Android's bootloader documentation](https://source.android.com/docs/core/architecture/bootloader/locking_unlocking).

## Delete an app on your android phone

These commands remove an app **for Android user 0**, not necessarily its APK from the device/system partition. `com.example.app` is a placeholder package identifier; verify the target and user first. Uninstalling can delete that user's app data or break essential functions.

``` sh
adb devices -l
adb -d shell pm list packages -3 --user 0
adb -d shell pm list packages -s --user 0
adb -d shell pm uninstall --user 0 com.example.app
```

`-3` lists third-party packages; `-s` lists system packages, not "hidden apps". If an APK remains installed on the device, it may be re-enabled for this user with `adb -d shell cmd package install-existing --user 0 com.example.app`; this does not restore deleted app data.

## Install CyanogenMod 12

**Historical only:** CyanogenMod 12 is based on obsolete Android 5.x and is not a current installation recommendation. <https://cyanogenmodroms.com> is a third-party archive reference, not an official trusted download source. The successor is <https://lineageos.org/>; use its exact device-specific guide and verify downloads.

The following illustrates preparation on an **older device with a dedicated recovery partition**, after the manufacturer-specific unlock has already completed. Unlocking must happen **before** copying the ZIP because the reset can erase it. These are not complete ROM-installation instructions; do not flash this recovery layout on an incompatible/A/B device.

``` sh
adb -d reboot bootloader
fastboot flash recovery twrp.img
fastboot reboot
```

After Android starts, re-enable/authorise USB debugging if needed, then copy the device-matching ZIP and enter recovery:

``` sh
adb -d push cm12.zip /sdcard/
adb -d reboot recovery
```

Continue only with the matching recovery/ROM instructions. Flashing the recovery alone does not install CyanogenMod.

## Troubleshooting

Prefer current signed USB drivers. The commands below **restore normal signing checks** after prior test-mode changes; they do **not** enable unsigned drivers. Run in an elevated Windows terminal only when these settings need restoring, and reboot afterward.

``` sh
bcdedit.exe /set testsigning off
bcdedit.exe /set nointegritychecks off
```

Do not disable Secure Boot/Memory Integrity merely to install an old ADB driver. Check [Microsoft's TESTSIGNING guidance](https://learn.microsoft.com/en-us/windows-hardware/drivers/install/the-testsigning-boot-configuration-option) and [BCDEdit options](https://learn.microsoft.com/en-us/windows-hardware/drivers/devtest/bcdedit--set) if policy blocks changes.
