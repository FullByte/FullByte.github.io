---
date: 2023-12-22
modified: 2023-12-28
description: Configure USB access and upload messages or graphics to a compatible LS32 LED name badge.
tags:
- Tech
- Hardware
---

# LED Name Tag

## Links

- <https://www.lednametags.de/>
- <https://lesun-led.en.alibaba.com/>
- <https://github.com/jnweiger/led-name-badge-ls32>

## Config

These instructions target the project's USB-HID badges, typically **44 × 11** or **48 × 12** LEDs with USB IDs **0416:5020**. Similar-looking USB-serial badges need a different tool. Clone the project first and run its commands from the checkout:

``` sh
git clone https://github.com/jnweiger/led-name-badge-ls32.git &&
cd led-name-badge-ls32
```

The upstream `99-led-badge-44x11.rules` grants everyone read/write access (`0666`). To restrict access to a device group instead, create a local `99-led-badge-local.rules` with the following content, using a group that exists on your system and includes your user (`plugdev` here):

``` text
SUBSYSTEM=="usb", ATTRS{idVendor}=="0416", ATTRS{idProduct}=="5020", GROUP="plugdev", MODE="0660"
KERNEL=="hidraw*", ATTRS{idVendor}=="0416", ATTRS{idProduct}=="5020", GROUP="plugdev", MODE="0660"
```

Install that rule, reload udev and unplug/reconnect the badge. Log out and back in if you have just changed group membership:

``` sh
sudo install -m 644 99-led-badge-local.rules /etc/udev/rules.d/
sudo udevadm control --reload-rules
```

On Debian/Ubuntu, the default PyUSB backend and image support can use distribution packages:

``` sh
sudo apt install python3-usb python3-pil
```

Alternatively, install Python dependencies in a virtual environment rather than using `sudo pip`. The optional HID backend also needs the native HIDAPI library for your platform:

``` sh
python3 -m venv .venv &&
. .venv/bin/activate &&
python -m pip install pyusb pillow pyhidapi
```

## Docs

Check `python3 ./led-badge-11x44.py --help` for your checkout's options. With the virtual environment active, use its `python` instead. `-p FILE` belongs to an older interface; current examples embed icon names or image paths between colons.

- **MESSAGE** Up to 8 message texts with embedded builtin icons or loaded images within colons(:) -- See -l for a list of builtins
- **-s SPEED** Scroll speed (Range 1..8). Up to 8 comma-separated values
- **-m MODE** Up to 8 mode values: Scroll-left(0) -right(1) -up(2) -down(3); still-centered(4); animation(5); dropdown(6); curtain(7); laser(8); See '--mode-help' for  more details.
- **-b BLINK** 1: blinking, 0: normal. Up to 8 comma-separated values
- **-a ANTS** 1: animated border, 0: normal. Up to 8 comma-separated values
- **-l** List named icons and exit; this flag takes no argument.

## Example

Hello World:

``` sh
python3 ./led-badge-11x44.py "Hello World!"
```

Beating Heart

``` sh
python3 ./led-badge-11x44.py -b0,1 -s1 -m5 "  :heart2:    :HEART2:" "  :HEART2:"
```

The filename is `led-badge-11x44.py`, without the extra hyphen in `11-x44`. The example uploads two message slots; select the badge's message-loop mode to cycle through them. With the access rule applied, the upload should not need root.
