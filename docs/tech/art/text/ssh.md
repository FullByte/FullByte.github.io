---
date: 2023-12-22
modified: 2023-12-22
description: Play SSHTron and classic Magnetic Scrolls adventures through an SSH terminal.
tags:
- Tech
- Art
---

# SSH

Interactive games and terminal graphics over SSH. The local terminal renders the colors and graphics sent by the hosted game.

## Tron

- Link: <http://sshtron.zachlatta.com>
- Play: ```ssh sshtron.zachlatta.com```
- Choose a color (e.g. red): ```ssh red@sshtron.zachlatta.com```
- Download [tron.json](_tron.json), get the [source](https://github.com/zachlatta/sshtron), or view below:

Move with **WASD** or **H/J/K/L**, not the arrow keys. **Escape** or **Ctrl+C** exits. Available colors are `red`, `green`, `yellow`, `blue`, `magenta`, `cyan`, and `white`; if a chosen color is occupied in all open games, the server assigns another one.

Tron example:

![tron](_tron.webp)

## Magnetic Scrolls

- Link: <https://magneticscrolls.net/>
- Play: ```ssh -p 8080 -l magnetic magneticscrolls.net```

The service runs classic text adventures such as *The Pawn* and *The Guild of Thieves* using [dMagnetic](https://www.dettus.net/dMagnetic/). Its [FAQ](https://magneticscrolls.net/faq/index.html) publishes the shared login password `scrolls` and explains the user ID used to save progress.

Sixel-capable terminals can display the game illustrations as images; the default UTF mode uses character graphics instead.

Magnetic Scrolls example:

![magneticscrolls](_magneticscrolls.webp)
