---
date: 2025-12-22
modified: 2026-02-24
description: Unscii fonts for Unicode character-cell art, with variants, formats, and encoding notes.
tags:
- Tech
- Art
---

# Unscii

[Unscii](https://viznut.fi/unscii/) is Viznut's family of Unicode fonts based on classic system fonts. It is designed for character-cell art and can also be used for terminals and programming.

## Variants

| Variant | Glyph grid | Use |
| --- | --- | --- |
| unscii-8 | 8×8 pixels | Classic low-resolution character art |
| unscii-16 | 8×16 pixels | Taller terminal/VGA-style text |
| unscii-16-full | 8×16 pixels | Larger Unicode coverage, incorporating Fixedsys Excelsior and GNU Unifont |

There are also thin, alternative, and game-inspired styles of unscii-8. Download the [local font archive](_unscii.7z), or use the [official downloads](https://viznut.fi/unscii/) and [source repository](https://github.com/viznut/unscii).

`unscii-16-full` is GPL-licensed because it incorporates GNU Unifont; the other variants are public domain.

## Formats and rendering

HEX and PCF are bitmap formats. The TTF, OTF, and WOFF downloads contain vectorized versions of the pixel shapes. Crisp rendering depends on the font renderer, smoothing, and scale; the font alone does not guarantee pixel-perfect output. Native sizes or integer multiples best preserve the original grid.

The PCF files omit characters above U+FFFF. Unscii retains Private Use Area mappings for legacy graphics; the official `uns2uni.tr` file maps them to their Unicode equivalents. Unscii 2.x also uses the legacy-computing graphics added in Unicode 13.

## ASCII vs. ANSI vs. Unscii

| Term | What it supplies |
| --- | --- |
| [ASCII](ascii.md) | A 7-bit character set. Art approximates shapes with characters such as `@`, `#`, `+`, and `-`; dedicated box-drawing and block glyphs are not included. |
| [ANSI art](ansi.md) | Text with terminal control sequences for colors and cursor movement. Historical PC files often use CP437, but Unicode ANSI art is possible too. |
| Unscii | Glyphs for Unicode text, including blocks, line drawing, and legacy graphics inspired by PETSCII and Teletext. |

A font does not decode CP437 or PETSCII bytes or interpret ANSI escape sequences. Convert the character encoding first, then use a suitable font and terminal/viewer. Correct decoding and glyph coverage are separate requirements.
