---
date: 2023-12-22
modified: 2026-12-10
description: Install WASM-4 and run a compatible WebAssembly game cartridge locally.
tags:
- Tech
- Scripting
---

# WebAssembly

## WASM-4

[WASM-4](https://wasm4.org/docs/getting-started/setup/) is a fantasy console that runs WebAssembly game cartridges. Its `w4` runner is not a general-purpose runtime for arbitrary `.wasm` modules.

Install the CLI with npm:

``` sh
npm install -g wasm4
```

Run an existing WASM-4 cartridge in PowerShell:

``` powershell
w4 run .\nyancat.wasm
```

Or in Bash:

``` sh
w4 run ./nyancat.wasm
```

Use the local URL printed by `w4` to open the game. The filename is an example: the cartridge must already exist. The setup page also offers standalone `w4` binaries for Windows, macOS and Linux.
