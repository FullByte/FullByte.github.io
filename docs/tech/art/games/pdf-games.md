---
date: 2025-01-16
modified: 2025-01-16
description: Playable Tetris and Doom PDFs that use JavaScript and interactive form fields.
tags:
- Tech
- Art
---

# PDF Games

These PDFs use embedded JavaScript and interactive form fields as game displays and controls. Viewer support depends on the project:

| Game | Project's supported viewers |
| --- | --- |
| [Tetris](_tetris.pdf) | PDFium in Chromium-based browsers; PDF.js in Firefox |
| [Doom](_doom.pdf) | PDF viewer in Chromium-based browsers |

## Tetris

Thomas Rinsma's [PDF Tetris](https://github.com/ThomasRinsma/pdftris) uses a 10x20 grid of PDF buttons as monochrome pixels. Focus the text input field and enter lowercase letters: `w` to rotate, `a`/`d` to move, and `s` to lower a piece. The [author's explanation](https://th0mas.nl/2025/01/12/tetris-in-a-pdf/) covers the rendering and keyboard-input tricks.

## Doom

See [Doom](doom.md#pdf) for how its ASCII display works, the upstream source, and the online version.
