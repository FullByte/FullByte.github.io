---
date: 2023-12-22
modified: 2026-12-11
description: Install asciinema, record terminal output locally, and replay recordings without automatically publishing them.
tags:
- Tech
- Tools
---

# asciinema

| What    | Where                                     |
|---------|-------------------------------------------|
| Docs    | <https://docs.asciinema.org/manual/cli/> |
| Source  | <https://github.com/asciinema/asciinema> |
| Install | Debian/Ubuntu: `sudo apt install asciinema`; other platforms: [installation guide](https://docs.asciinema.org/manual/cli/installation/) |

Current asciinema CLI 3.x is a native Rust application; the PyPI package supplies the older 2.x client. Distribution packages may also lag upstream. Do not use `sudo pip` to modify the system Python installation.

Recordings contain terminal output/events, **not ordinary video frames**. Review them for tokens, personal data, filenames, and echoed secrets before sharing. Input capture, when explicitly enabled, needs particular care.

## Examples

Record a session to a local file. Run the first command, then type the remaining commands in the recorded shell; `exit` (or Ctrl+D) ends the recording.

``` sh
asciinema rec demo.cast
echo "hello world"
exit
```

Play existing recordings (local/online):

``` sh
asciinema play demo.cast
asciinema play https://asciinema.org/a/237459
```

`asciinema play -i 2 demo.cast` caps idle pauses during playback. Uploading is separate and optional: `asciinema upload demo.cast` sends the recording to the configured server (asciinema.org by default). A secret/unlisted link is not a substitute for removing sensitive content. See the [quick start](https://docs.asciinema.org/manual/cli/quick-start/).
