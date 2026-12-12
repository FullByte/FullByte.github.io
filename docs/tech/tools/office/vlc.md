---
date: 2024-01-08
modified: 2026-12-12
description: Stream an authorized video to Chromecast with yt-dlp and VLC.
tags:
- Tech
- Tools
---

# VLC

Stream an authorized video to a Chromecast using **Bash on Linux**, yt-dlp and VLC 3.x with Chromecast support. `cvlc` is VLC's command-line wrapper; it may not be available on other platforms.

Replace the example URL and IP with your video and Chromecast's LAN address:

```sh
set -o pipefail
VIDEO_URL='https://stream.example/video'
CAST_IP='10.20.30.40'
yt-dlp --no-playlist -f 'b[ext=mp4]/b' -o - "$VIDEO_URL" |
  cvlc --sout "#chromecast{ip=$CAST_IP}" --play-and-exit -
```

The format selector requests a **combined audio/video** stream, preferring MP4, so a separate merge is not silently assumed when writing to stdout. Some sites offer only separate streams; this selection can fail or provide lower quality. In that case download/merge to a file first, then play it in VLC.

`pipefail` reports a failed downloader even if VLC exits successfully. The final `-` tells VLC to read stdin; `--play-and-exit` exits when a finite input finishes. Live streams do not have that natural end.

The Chromecast must be able to reach VLC's local streaming server; guest-network/client isolation and firewalls can block it. Container/codec compatibility can require transcoding. In the GUI, use **Playback > Renderer** to select the Chromecast.

Avoid this binary pipe in Windows PowerShell 5.1 and older PowerShell 7 releases, where native output can be converted to text. Download to a file and use VLC's GUI instead. Only stream media you are authorized to access; this is not a DRM bypass.
