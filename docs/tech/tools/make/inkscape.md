---
date: 2023-12-22
modified: 2026-12-12
description: Edit SVG vector graphics and export images with Inkscape.
tags:
- Tech
- Tools
---

# Inkscape

| What          | Where                                      |
|---------------|--------------------------------------------|
| Official Page | <https://inkscape.org/>                     |
| Source        | <https://gitlab.com/inkscape/inkscape>       |
| Download      | <https://inkscape.org/release/>             |
| Install       | Windows: `choco install inkscape`; Ubuntu: `sudo apt install inkscape` |

Keep the editable SVG as your source file; exporting a PNG does not preserve editable vector objects. Built-in lessons are available under **Help > Tutorials**.

### Export from the command line

For Inkscape 1.x, with `inkscape` on your PATH:

``` sh
inkscape input.svg --export-type=png --export-filename=output.png --export-width=1024
```

This exports the page at 1024 pixels wide. Add `--export-area-drawing` to crop to the drawing instead. Use distinct input/output filenames and quote paths containing spaces. The old `--export-png` option is obsolete; see the [current command-line reference](https://inkscape.org/doc/inkscape-man.html).

## Links

- [Simple Inkscape Scripting](https://github.com/spakin/SimpInkScr)
