---
date: 2025-01-16
modified: 2025-01-21
description: Favorite unusual Doom ports, including playable PDF and Microsoft Word versions.
tags:
- Tech
- Art
---

# Doom

There are already plenty of collections of things running [Doom](https://de.wikipedia.org/wiki/Doom): [DoomWiki](https://doomwiki.org/wiki/Doom_on_legacy_systems), [Can It Run Doom?](https://canitrundoom.org/), and [r/itrunsdoom](https://www.reddit.com/r/itrunsdoom/) with its [collection thread](https://www.reddit.com/r/itrunsdoom/comments/6u6mhs/sticky_can_it_run_doom/).

So this is just my list of favorite things that run Doom or versions of Doom.

## PDF

[Doom in a PDF](_doom.pdf) by ading2210 runs a Doom port compiled to JavaScript (`asm.js`, not WebAssembly). Its 320x200 framebuffer is rendered as monochrome ASCII characters, with a PDF text field for each screen row.

The project targets the PDF viewer in Chromium-based browsers. See the [source](https://github.com/ading2210/doompdf) and [online version/custom-WAD generator](https://doompdf.pages.dev/). More [PDF games](pdf-games.md) are collected separately.

## Word

[Doom in Word](https://github.com/wojciech-graj/doom-docm) uses a macro-enabled `.docm` document. VBA extracts an embedded native Doom library and game data, then replaces a document image with successive game frames.

The project's stated requirements are Windows x64 and the latest Microsoft Word; it has no sound. Download the document from the project's [releases](https://github.com/wojciech-graj/doom-docm/releases). Controls: arrow keys to move, Ctrl to fire, Space to use, and 1-7 to select weapons.
