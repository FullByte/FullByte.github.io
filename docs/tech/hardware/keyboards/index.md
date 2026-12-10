---
date: 2023-12-22
modified: 2023-12-22
description: Keyboard sizes, physical layouts, switches, wireless connections and keycap compatibility.
tags:
- Tech
- Hardware
---

# Keyboard

``` txt
 _    _  _  _  _    _  _  _  _    _  _  _  _   _  _  _
|_|  |_||_||_||_|  |_||_||_||_|  |_||_||_||_| |_||_||_|   * * *
 _  _  _  _  _  _  _  _  _  _  _  _  _  ____   _  _  _   _  _  _  _
|_||_||_||_||_||_||_||_||_||_||_||_||_||____| |_||_||_| |_||_||_||_|
|___||_||_||_||_||_||_||_||_||_||_||_||_||  | |_||_||_| |_||_||_|| |
|____||_||_||_||_||_||_||_||_||_||_||_||____|     _     |_||_||_||_|
|___||_||_||_||_||_||_||_||_||_||_||_||_____|  _ |_| _  |_||_||_|| |
|__||__||__||_______________||__||__||__||__| |_||_||_| |____||_||_|
```

Standard layouts are usually easier to buy keycaps for, but “MX-compatible” alone does not guarantee a complete fit. Check switch stems, key widths, stabilizers and the kit's coverage.

See also [my keyboards](my-purchases.md), the [Kyria build](splitbk_kyria.md) and [keyboard-only workflow](keyboard-only.md).

## Keyboard layouts

### Key layout

Physical layout describes the positions and shapes of keys; a logical layout such as QWERTY or QWERTZ assigns characters to them. Firmware layers can give one physical key several functions.

- [ARTSEY](https://artsey.io/) is a one-handed keyboard system using 8 keys in a 2x4 layout. The system is designed to be easy to learn, comfortable to use, and fast enough for practical use.

### ISO vs ANSI

The common ANSI layout has a horizontal Enter key and a longer left Shift. ISO has a tall Enter key, shorter left Shift and an additional key beside it. These are physical differences, not simply English versus German legends.

![ANSI-vs-ISO](_keyboard_ANSI-vs-ISO-Keyboard-Layout.webp)

### Bottom Row

Key widths are commonly measured in units (`u`), with a normal letter key being `1u`. Match the spacebar and modifier sizes to the keyboard; a set for a standard bottom row may not cover a nonstandard one.

![keyboard-bottom-row-standard](_keyboard-bottom-row-standard.webp)

### Profile

![keyboard-keycap-profile](_keyboard-keycap-profile2.webp)

### Keyboard sizes

Percentages are conventional size categories, not exact percentages of a fixed key count. Individual layouts vary:

| Size | Typical arrangement |
|------|---------------------|
| 100% | Full-size: typing block, function row, navigation/arrow cluster and numpad. |
| 80% / TKL | Full-size layout without the numpad. |
| 75% | Function row and arrows in a more compact arrangement, with fewer or compressed navigation keys. |
| 65% | Typing block, arrows and some navigation keys; no dedicated function row. |
| 60% | Typing block; arrows, navigation and function keys usually accessed through layers. |
| 40% | Compact typing layout, usually without a dedicated number row; layers or combos supply missing keys. |

### Winkeyless (WKL)

A WKL keyboard omits the Windows/Super keys. Traditional WKL cases have blockers at those positions rather than replacement keys. The rest of the bottom row, including whether a Menu/Application key is present, depends on the layout; do not assume ordinary ANSI keycap coverage.

### Tenkeyless (TKL)

Tenkeyless keyboards omit the entire numpad, not just its ten digit keys. A common ANSI TKL has 87 keys versus 104 on its full-size counterpart; ISO counts and nonstandard layouts differ.

## Features

### Wireless

Bluetooth can connect without a dedicated USB receiver when the host supports it. Proprietary wireless connections, often using 2.4 GHz USB receivers, require a compatible receiver; they are not interchangeable with Bluetooth. Compare supported devices, switching between hosts, battery life and measured latency rather than assuming one mode is always faster.

### Backlit keyboard

Single-color LEDs and RGB lighting can be uniform, divided into zones or controlled per key. RGB does not automatically mean individually addressable keys. Keycaps also need translucent legends if you want the backlight to illuminate the characters.

## Switches

Linear switches have no deliberate tactile bump, tactile switches add a bump, and clicky switches add a click mechanism. Color names are manufacturer- and series-specific, so compare the actual switch's force, travel and construction rather than treating every “brown” or “blue” as identical.

Hot-swap sockets still need compatible switch pins and footprints. MX-style and Kailh Choc low-profile switches/keycaps are different systems.

### Gateron

![gateron-switches](_keyboard-gateron-switches.webp)

## Key Caps

### Form

Remember that sculpted profiles use different shapes for different rows. Uniform profiles let you move compatible keycaps between rows more easily.

![keycap-profile](_keyboard-keycap-profile.webp)

Depending on the brand, the key caps may not be standard. In this example there is a logitech cap (left) next to a regular cap (right):

![logitech-vs-standard](_keyboard-logitech-vs-standard-keycaps.webp)

### Printing

Double-shot keycaps mold the legend and body from separate plastics, so there is no printed legend layer to rub off. Laser engraving marks the surface; appearance and durability depend on the material, coating and any infill. Dye sublimation is another common method that embeds dye into the plastic.

### Material

ABS vs PBT Keycaps

| Property | ABS | PBT |
|----------|-----|-----|
| Surface wear | Often develops visible shine sooner. | Usually resists polishing longer, but can still wear. |
| Manufacturing | Common in double-shot sets, including premium ones. | Common in dye-sublimated sets; double-shot versions also exist. |
| Price, thickness and texture | Depend on the keycap set, not just the polymer. | Depend on the keycap set, not just the polymer. |
| Sound | Depends on geometry, thickness, switches and the keyboard assembly. | Depends on geometry, thickness, switches and the keyboard assembly. |

Neither material guarantees a matte finish, thick walls or a quieter keyboard.

### Keycap Profile

| Keycap Profile | Description                                                                                       |
|----------------|---------------------------------------------------------------------------------------------------|
| OEM            | Common sculpted profile on prebuilt mechanical keyboards; row shapes differ.                     |
| Cherry         | Very similar to OEM profile, but shorter.                                                         |
| DSA            | Low, usually uniform profile with spherical tops.                                                |
| XDA            | Uniform profile with broad spherical tops.                                                       |
| SA             | Tall profile with spherical tops; available in sculpted and uniform-row sets.                     |

**O-rings**

Compatible keycap O-rings can soften bottom-out noise and shorten travel. They do not remove a clicky switch's click or reliably silence its return stroke, and they can make bottoming out feel mushy.
