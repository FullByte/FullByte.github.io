---
date: 2023-12-22
modified: 2025-01-09
description: My wooden Hörbert case, built around purchased electronics and a Bluetooth module.
tags:
- Making
- Music
---

# Hörbert

I was looking for a simple music player for children. Many devices have a display, menus or buttons with several functions, which I wanted to avoid for small children. After comparing options, I chose [Hörbert](https://www.hoerbert.com). My second favourite was the [Phoniebox](http://phoniebox.de/).

I liked being able to buy the electronics separately and build my own case. These [creations](https://www.hoerbert.com/kreationen/) inspired me to build one as well.

Many creations resemble the original, with the buttons and speaker on the front; cubes are another popular shape. After considering materials and shapes, I chose a design similar to the original.

Purchases I made:

- Hörbert Electronics
- Hörbert Bluetooth Module
- Speaker Cover
- Bluetooth Headset

## Electronics

First, I ordered the electronics and connected them to check that everything worked.

After soldering the wires, I added insulating tubing. I also ordered a matching speaker cover.

These are all the electronic parts of the Hörbert:

![hoerbert_electronic_parts](_hoerbert_electronic_parts.webp)

## Build Case

Once I had all the parts and the electronics worked, I built the case.

### Schematics

The most challenging part was aligning the holes for the 11 buttons so they fitted through the wood without excessive clearance. I printed the drilling template below and used it as a stencil.

![hoerbert_schematics](_hoerbert_bohrschablone.webp)

If you want to build one yourself, these files may be helpful to you:

- [Drilling template image (WebP)](_hoerbert_bohrschablone.webp)
- [Schematics SVG](_hoerbert.svg)
- [Schematics PDF Part 1](_HoerbertFrontVorlage.pdf)
- [Schematics PDF Part 2](_HoerbertTastenVorlage1.pdf)

### Wood pieces

These are the wooden parts I made. The handle was the only wooden part I purchased. The case panels have 45-degree mitred edges for clean glued corners.

![hoerbert wood parts](_hoerbert_wood_parts.webp)

After checking the fit, I applied wood oil to the outside.

![hoerbert wood oil](_hoerbert_wood_oil.webp)

### Laser cutter

I wanted a picture on the back and used a laser cutter to engrave an image on the removable cover.

The Epilog Zing 6040 settings I used are as follows:

![hoerbert laser cutter settings](_hoerbert_lasercutter_settings.webp)

This is a time lapse video of the laser cutter engraving the image:

![hoerbert laser cutter timelapse](_hoerbert_lasercutter_timelapse.webp)

I installed the electronics while gluing the case together because they would not fit through the opening afterwards. Here they are mounted inside:

![_hoerbet inside](_hoerbet_inside1.webp)

## Configuration

These settings apply to the eight-switch Bluetooth module used in this build, described in the [module manual](https://www.hoerbert.com/wp-content/uploads/sites/5/2019/12/hoerbert_bluetooth_module_manual_EN.pdf).

![hoerbert bluetooth](_hoerbert_bluetooth.webp)

Switches

- 1-4: Sleep timer
- 5: Turn on/off Bluetooth
- 6: Bluetooth Pairing
- 7: Autoplay in Bluetooth-speaker mode: reconnect to the last paired source device and start playback if its app supports it.
- 8: Ni-MH rechargeable-battery protection against deep discharge. Set ON for Ni-MH batteries and OFF for alkaline batteries.

**Enable Auto-Shutdown**: I chose automatic shutdown after 100 minutes. Switches 1-4 select the sleep-timer duration; their labels are 10, 20, 50 and 100 minutes. These are the single-switch settings:

| Switch 1 (10) | Switch 2 (20) | Switch 3 (50) | Switch 4 (100) | Shutdown after |
|---------------|---------------|---------------|----------------|----------------|
| ON            | OFF           | OFF           | OFF            | 10 min         |
| OFF           | ON            | OFF           | OFF            | 20 min         |
| OFF           | OFF           | ON            | OFF            | 50 min         |
| OFF           | OFF           | OFF           | ON             | 100 min        |
| OFF           | OFF           | OFF           | OFF            | Disabled       |

This is the setup I went with:

![hoerbet_in.jpg](_hoerbet_inside2.webp)

## Final result

This is the final result of my Hörbert :)

![_hoerbert_first_version_front](_hoerbert_first_version_front.webp)

![_hoerbert_first_version_back](_hoerbert_first_version_back.webp)
