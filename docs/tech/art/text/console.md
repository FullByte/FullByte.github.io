---
date: 2025-03-25
modified: 2025-03-25
description: Animate terminal text with TerminalTextEffects and customize effects from the command line.
tags:
- Tech
- Art
---

# Console

Effects for the console: animate text using terminal colors, cursor movement, and character transitions.

## TerminalTextEffects

[TerminalTextEffects](https://github.com/ChrisBuilds/terminaltexteffects) (TTE) is a Python terminal animation engine with a command-line application and a library API. The published 0.15.0 package requires Python 3.8 or newer and an ANSI-capable terminal.

Install the application with [pipx](https://pipx.pypa.io/), then pipe text into an effect:

```sh
pipx install terminaltexteffects
echo "Hello, terminal!" | tte beams
```

Read text from a file and choose a different effect:

```sh
tte --input-file message.txt decrypt
```

Global options go before the effect name; effect-specific options go after it. List effects and inspect their options with:

```sh
tte --help
tte beams --help
```

If installed into a Python environment rather than through pipx, `python -m terminaltexteffects` invokes the same CLI. See the [documentation](https://chrisbuilds.github.io/terminaltexteffects/) for effect previews and customization.
