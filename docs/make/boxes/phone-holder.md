---
date: 2023-12-22
modified: 2023-12-22
description: Laser-cut phone and tablet stands, with saved designs and generator presets.
tags:
- Making
- DIY
---

# Phone Holder

![phone-holder](_phone-holder.webp)

These stands use the [Boxes.py PhoneHolder generator](https://boxes.hackerspace-bamberg.de/PhoneHolder). The saved SVG/CDR files document my designs; live preset links use the current generator and may not reproduce an older layout exactly.

The live links omit the obsolete `FingerJoint_angle` parameter, which the current generator rejects, and use a single `labels=1` setting. The archived files are unchanged.

The presets use 3 mm material and `burn=0.1` mm. All lengths below are in millimetres. They are **design fit dimensions**, not manufacturer specifications: measure your device with its case and check clearance for buttons, ports and the charging cable.

| Design | Height | Width | Depth |
| --- | --- | --- | --- |
| Nexus 7 | 195 | 122 | 16 |
| iPad A1489 | 222 | 136 | 10 |
| Samsung phone (model unverified) | 170 | 85 | 13 |
| Fire HD 10 (2021) | 250 | 173 | 12 |

The Nexus, iPad and Samsung values match the embedded settings in their SVGs; the Fire values are from the preset below. Check the imported SVG's physical size and your sheet's actual thickness. `burn` is a kerf correction, not laser power; see the [Boxes.py manual](https://florianfesti.github.io/boxes/html/usermanual.html). Some files have large artboards: do not shrink the design to fit a page or cutting bed.

## Nexus 7

Settings ([direct link](https://boxes.hackerspace-bamberg.de/PhoneHolder?FingerJoint_style=rectangular&FingerJoint_surroundingspaces=2.0&FingerJoint_edge_width=1.0&FingerJoint_finger=2.0&FingerJoint_play=0.0&FingerJoint_space=2.0&FingerJoint_width=1.0&phone_height=195&phone_width=122&phone_depth=16&angle=25&bottom_margin=30&tab_size=76&bottom_support_spacing=40&thickness=3.0&format=svg&tabs=0.0&debug=0&labels=1&reference=100&burn=0.1&render=1)):

![_nexus7_holder_lasercut](_nexus7_holder.webp)

Laser cutter file: [SVG](_nexus7_holder.svg) and [CDR](_nexus7_holder.cdr)

## iPad mini 2 (A1489) {#ipad-model-a1489}

[Apple identifies A1489 as the Wi-Fi iPad mini 2](https://support.apple.com/en-us/108043). The dimensions here are the holder's preset, not the bare iPad's dimensions.

Settings ([direct link](https://boxes.hackerspace-bamberg.de/PhoneHolder?FingerJoint_style=rectangular&FingerJoint_surroundingspaces=2.0&FingerJoint_edge_width=1.0&FingerJoint_finger=2.0&FingerJoint_play=0.0&FingerJoint_space=2.0&FingerJoint_width=1.0&phone_height=222&phone_width=136&phone_depth=10&angle=25&bottom_margin=30&tab_size=76&bottom_support_spacing=70&thickness=3.0&format=svg&tabs=0.0&debug=0&labels=1&reference=100&burn=0.1&render=1)):

![_ipad_holder](_ipad_holder.webp)

Laser cutter file: [SVG](_ipad_holder.svg) and [CDR](_ipad_holder.cdr)

## Samsung phone (model unverified) {#s10-note}

The original label "S10 Note +" mixes Galaxy S10 and Note10 naming. The exact device is unverified, so the original filename is retained; check the 170 x 85 x 13 mm fit against your device.

Laser cutter file: [SVG](_s10_note+.svg)

## Fire HD 10 (2021, 11th generation) {#fire-hd-10-2021-version-11}

Settings ([direct link](https://boxes.hackerspace-bamberg.de/PhoneHolder?FingerJoint_style=rectangular&FingerJoint_surroundingspaces=2.0&FingerJoint_edge_width=1.0&FingerJoint_finger=2.0&FingerJoint_play=0.0&FingerJoint_space=2.0&FingerJoint_width=1.0&phone_height=250&phone_width=173&phone_depth=12&angle=25&bottom_margin=40&tab_size=100&bottom_support_spacing=60&thickness=3.0&format=svg&tabs=0.0&debug=0&labels=1&reference=100&burn=0.1&render=1)):

![_fire_hd10-2021](_fire_hd10-2021.webp)

Laser cutter files:

- CDR files: [Part 1](_fire_hd10-2021-part1.cdr), [Part 1 (cut)](_fire_hd10-2021-part1-cut.cdr), [Part 1 (raster)](_fire_hd10-2021-part1-raster.cdr), [Part 2](_fire_hd10-2021-part2.cdr), [Part 3](_fire_hd10-2021-part3.cdr)
- SVG files: [Part 1 (cut)](_fire_hd10-2021-part1_cut.svg), [Part 1 (raster)](_fire_hd10-2021-part1-raster.svg), [Part 2](_fire_hd10-2021-part2.svg), [Part 3](_fire_hd10-2021-part3.svg)
