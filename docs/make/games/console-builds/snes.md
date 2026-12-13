---
date: 2023-12-22
modified: 2023-12-22
description: SNES emulation, Super Mario World widescreen setup and ROM-hacking tools.
tags:
- Making
- Games
---

# SNES

[![xkcd](https://imgs.xkcd.com/comics/penny_arcade.jpg)](https://xkcd.com/)

Maps: <https://noclip.website/>

## Super Mario World Widescreen HD

To play the SNES game Super Mario World in widescreen using bsnes-hd:

- Start with your own dump of Super Mario World (USA), matching the patch's required ROM version.
- Download Vitor's Super Mario World widescreen [patch](https://github.com/VitorVilela7/wide-snes#download), including the matching `.bps` patch and `.bso` configuration for your chosen aspect ratio.
- Open [Floating IPS (FLIPS)](https://github.com/Alcaro/Flips/releases) and choose "Apply Patch". Select the `.bps` file, then the original ROM, and save the result as `smw-widescreen.sfc`. The [SnesLab FLIPS download](https://sneslab.net/tools/floating.zip) is another download source.
- Place the matching configuration beside the patched ROM and name it `smw-widescreen.bso`. The filenames must have the same base name; the ROM extension can be `.sfc` or `.smc`.
- Keep the `.bps` patch outside the folder from which you load the patched ROM, so the emulator does not try to patch it again.
- Open the patched ROM in [bsnes-hd](https://github.com/DerKoun/bsnes-hd), or use the `bsnes-hd beta` core in RetroArch. Adjust image-quality settings in the emulator.

The expanded view depends on bsnes-hd's widescreen support, rather than original SNES hardware.

## ROM Hacks

Tools for further ROM modifications:

- Lunar Magic: <https://fusoya.eludevisibility.org/lm/program.html>
- ROMPatcher: <https://github.com/marcrobledo/RomPatcher.js/>
- Asar: <https://github.com/RPGHacker/asar>
- SA1: <https://github.com/VitorVilela7/SA1-Root/releases>

Useful documents for understanding SA-1:

- SA-1 article at SnesLab: <https://www.sneslab.net/wiki/SA-1>
- SNES Dev. Book: <https://www.romhacking.net/documents/226/>
- SA-1 Registers: <https://wiki.superfamicom.org/sa-1-registers>
- SA-1 Doc: <https://github.com/VitorVilela7/SNES-SA-1-doc/>

Forums:

- smwcentral <https://www.smwcentral.net/>
- Mario Fan Games Galaxy: <https://mfgg.net>