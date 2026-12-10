---
date: 2023-12-22
modified: 2025-03-25
description: Explore MapSCII, watch Star Wars asciimation, and distinguish local Nyan Cat playback from Telnet serving.
tags:
- Tech
- Art
---

# Telnet

Telnet clients can connect to interactive terminal services, usually on port 23. To leave a connection, press **Ctrl+]** to open the Telnet prompt, then enter `quit`.

## MapSCII

MapSCII renders vector maps using Unicode Braille patterns and ASCII characters.

- Link: [mapscii.me](https://github.com/rastapasta/mapscii)
- Use: ```telnet mapscii.me```
- Download: <https://github.com/rastapasta/mapscii/releases>

Use the arrow keys to pan, **A/Z** to zoom in/out, **C** to toggle block-character mode, and **Q** to quit. Mouse dragging and scroll-wheel zoom work in terminals that support mouse events.

For local execution with Node.js installed:

```sh
npx mapscii
```

Alternatively, install with `npm install -g mapscii` and run `mapscii`. On Windows, the project recommends [PuTTY](https://www.chiark.greenend.org.uk/~sgtatham/putty/latest.html) for the Telnet connection.

## Star Wars

- Original animation: [Simon Jansen's Star Wars ASCIIMATION](https://www.asciimation.co.nz/)
- Use: ```telnet towel.blinkenlights.nl```
- View: <https://asciinema.org/a/569727>

The website plays the original animation in a browser; `towel.blinkenlights.nl` streams a Telnet adaptation. Another recording:

<script id="asciicast-8" src="https://asciinema.org/a/8.js" async></script>

## Nyan Cat

- Local playback: install the native [nyancat](https://github.com/klange/nyancat) with `sudo apt install nyancat` on Debian/Ubuntu, then run `nyancat`. See the [ASCII page](ascii.md#nyancat) for setup.
- Telnet serving: `nyancat -t` uses stdin/stdout for a connected client; it does not open a listening socket itself. An inetd/xinetd/systemd service launches it for each connection. Debian/Ubuntu provide a separate `nyancat-server` package for service setup.
- Get [nyancat.cast](_nyancat.cast) or view below:

<script id="asciicast-3" src="https://asciinema.org/a/3.js" async></script>

![nyancat-terminal](_nyancat-terminal.webp)
