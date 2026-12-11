---
date: 2023-12-22
modified: 2023-12-22
description: A terminal Spotify client with Premium-account requirements and setup references.
tags:
- Tech
- Tools
---

# ncspot

| What          | Where |
|---------------|-------|
| Official Page | <https://github.com/hrkfdn/ncspot> |
| Source        | <https://github.com/hrkfdn/ncspot> |
| Documentation | <https://github.com/hrkfdn/ncspot/blob/main/doc/users.md> |

`ncspot` is an unofficial terminal Spotify client written in Rust using librespot. It requires a **Spotify Premium** account; it is not a local-library player or a way to bypass account restrictions. Authentication and playback can change when Spotify changes its services.

Use your platform's package manager where available; the upstream guide covers Windows, macOS, Linux and BSD. For example, Windows offers `winget install hrkfdn.ncspot`, while Homebrew offers `brew install ncspot`.

After installation:

``` sh
ncspot --version
ncspot --help
ncspot
```

Follow the current login flow for your own account. Protect cached credentials/tokens and do not commit them with configuration files. Consult upstream documentation for configuration paths, audio backends and platform-specific dependencies.

Press `?` for help and `Q` to quit. Default bindings and appearance may differ from the historical screenshot below; respect Spotify's terms when using an unofficial client.

Example running ncspot:

![ncspot](_ncspot.webp)
