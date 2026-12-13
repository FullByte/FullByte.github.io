---
date: 2023-12-22
modified: 2023-12-22
description: My 2016 Raspberry Pi 1 gaming station with a seven-inch composite-video monitor.
tags:
- Making
- Games
---

# Pi Gaming Station

My 2016 gaming station uses a Raspberry Pi 1 and a seven-inch car monitor connected through the Pi's analogue composite-video output.

## Retro Gaming Stations

Choose an image built for your board:

- RetroPie: <https://retropie.org.uk/>
- Recalbox: <https://gitlab.com/recalbox/recalbox>
- Batocera: <https://batocera.org/>
- EmuELEC, for its [supported Amlogic and Rockchip devices](https://github.com/EmuELEC/EmuELEC/wiki/Supported-Devices), rather than the Raspberry Pi: <https://github.com/EmuELEC/EmuELEC/>

## Raspberry Pi Basics

Open the Raspberry Pi configuration utility:

``` sh
sudo raspi-config
```

On this legacy image, display settings go in `/boot/config.txt`. For HDMI output:

``` ini
hdmi_force_hotplug=1
hdmi_drive=2
```

## Setup 7 Inch Car Color Monitor

This is the composite-video configuration for my Raspberry Pi 1 and seven-inch car monitor, using the legacy firmware display driver.

Use these settings in `/boot/config.txt` for the composite connection instead of the HDMI settings above:

``` ini
# uncomment the following to adjust overscan. Use positive numbers if console
# goes off screen, and negative if there is too much border
overscan_left=22
overscan_right=38
overscan_top=-22
overscan_bottom=-24

# uncomment to force a console size. By default it will be display's size minus
# overscan.
framebuffer_width=480
framebuffer_height=300

# Force composite output even if an HDMI display is detected
hdmi_ignore_hotplug=1

# uncomment for composite PAL
sdtv_mode=2
sdtv_aspect=3
```

For more options see the [legacy Raspberry Pi video settings](https://www.raspberrypi.com/documentation/computers/legacy_config_txt.html#legacy-video-options) and <http://elinux.org/RPi_config.txt>.
