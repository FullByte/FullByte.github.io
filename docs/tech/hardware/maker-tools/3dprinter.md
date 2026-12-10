---
date: 2023-12-22
modified: 2023-12-22
description: 3D printer firmware, Anycubic Cura profiles and the differences between skirts, brims and rafts.
tags:
- Tech
- Hardware
---

# 3D Printing

## 3D printer firmware

Klipper splits printer control between a host computer and firmware on the printer's microcontroller. It requires a configuration matching the controller, pin assignments and printer mechanics; it is not a drop-in firmware image for every printer.

- <https://github.com/Klipper3d/klipper>
- <https://www.klipper3d.org/>

## Slicer

A slicer turns a model into layer-by-layer toolpaths and printer-specific G-code. SuperSlicer is one option:

- <https://github.com/supermerill/SuperSlicer>

## Anycubic Vyper

[Cura profile](_vyper.curaprofile) for the Anycubic Vyper.

This is a PLA print-settings profile, not firmware or a full machine definition. It records a 200 °C nozzle, 60 °C bed and 80 mm/s print speed; individual features such as outer walls use different speeds.

Firmware upgrade: don't forget the display :) Use the matching mainboard and display packages and the update order specified for the Vyper release.

![Anycubic Vyper](_anycubic-vyper-fw-upgrade1.webp)

## Anycubic Kobra 2

[Cura profile](_kobra2.curaprofile) for the Anycubic Kobra 2.

Set up the machine before importing the print profile. The screenshot uses a 222 × 222 × 250 mm build volume, 1.75 mm filament and Marlin-flavored G-code. Check these against your exact model; Kobra 2 variants are not interchangeable.

The supplied profile retains `anycubic_vyper` in its internal entry names. Those names do not define the build volume or start/end G-code. Import it with the correct machine active, then inspect the effective settings. It records 215 °C nozzle temperature, 150 mm/s general print speed, 60 mm/s outer-wall speed and 6 mm retraction; these are saved values, not recommendations for every filament or extruder.

The screenshots show machine settings, setting visibility, then profile import/activation:

![Kobra2Cura](_kobra_cura_setting1.webp)

![Kobra2Cura](_kobra_cura_setting2.webp)

![Kobra2Cura](_kobra_cura_setting3.webp)

## Skirt, brim and raft

| Option | Placement | Purpose |
|--------|-----------|---------|
| Skirt | Separate lines around the model | Prime extrusion and inspect first-layer consistency; it does not hold the model to the bed. |
| Brim | Lines attached to the model's first-layer edges (or separated by a configured small gap) | Increase the first-layer footprint to help adhesion and resist lifting. |
| Raft | A sacrificial platform underneath the model | Separate the model from the bed surface; uses more material and can leave a rougher underside after removal. |

Uneven or poorly adhered skirt lines can indicate an incorrect nozzle-to-bed distance, but also extrusion, temperature or bed-cleanliness problems. A skirt does not replace bed leveling, nozzle cleaning or waiting for the bed and nozzle to reach their intended temperatures.

Setting in Cura:

![skirt_brim](_skirt_brim_setting.webp)

Different Setting options:

![skirt_brim](_skirt_brim_example.webp)
