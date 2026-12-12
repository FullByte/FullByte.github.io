---
date: 2023-12-22
modified: 2025-05-02
description: Download videos, playlists, audio, and subtitles with current yt-dlp options and predictable output filenames.
tags:
- Tech
- Tools
---

# yt-dlp

yt-dlp is a maintained downloader derived from youtube-dl/youtube-dlc. These examples target **yt-dlp**; the tools' options and defaults are not interchangeable. Use `--list-formats` (`-F`) directly: `--list-formats-old` is not a current yt-dlp option. If you prefer a GUI, [youtube-dl-gui](https://github.com/oleksis/youtube-dl-gui) supports downloader backends; check its current yt-dlp configuration.

Download only content you own or are authorized to save, respecting site terms and copyright. These examples do not bypass DRM or access controls. Replace `'link'` with a complete URL.

| What    | Where                              |
|---------|------------------------------------|
| Source  | <https://github.com/yt-dlp/yt-dlp> |
| Windows | `choco install yt-dlp`             |
| Linux   | `sudo apt install yt-dlp` (distribution version may lag upstream) |
| Python  | `python -m pip install -U "yt-dlp[default]"` |

Install the **ffmpeg and ffprobe executables** for merging streams, audio extraction, and subtitle conversion; the Python `ffmpeg` package is not a substitute. Current upstream Python installations require Python 3.11 or newer. Standalone release executables bundle Python.

Full YouTube support also requires `yt-dlp-ejs` and a supported JavaScript runtime: [Deno](https://github.com/yt-dlp/yt-dlp/wiki/EJS#deno) is recommended and enabled by default; Node requires `--js-runtimes node`. Official executables bundle EJS; the pip `default` extra installs it. Check the [EJS setup guide](https://github.com/yt-dlp/yt-dlp/wiki/EJS) for runtime versions and other package-manager builds.

Update using the same installation method:

- Official self-updating executable: `yt-dlp -U`. Upstream recommends nightly for regular users; `yt-dlp --update-to nightly` switches a compatible official executable.
- pip: `python -m pip install -U "yt-dlp[default]"` in the same environment.
- Chocolatey/APT: use that package manager's upgrade command, not the executable updater.

`yt-dlp --ignore-config --verbose ...` helps diagnose unexpected settings, but debug logs, cookies, and info JSON can contain sensitive URLs or account data. Do not share them unredacted.

## Download Video

Get Source formats available:

``` sh
yt-dlp --list-formats 'link'
```

Download compatible MP4 video/M4A audio and merge into MP4, or use a combined MP4 stream:

``` sh
yt-dlp -f "bv[ext=mp4]+ba[ext=m4a]/b[ext=mp4]" --merge-output-format mp4 'link'
```

This fails if no matching formats exist, rather than silently producing WebM. `--merge-output-format` selects a merge container, not transcoding; use `--recode-video mp4` only when intentional conversion is needed (it may be lossy). MP4 does not guarantee a particular video codec.

Download to a specific location in best quality:

``` sh
yt-dlp --paths 'downloads' -o '%(title)s [%(id)s].%(ext)s' 'link'
```

Without `-f`, yt-dlp selects its best available video/audio combination, using ffmpeg when merging is required. Format IDs such as `22` are site/video-specific and may not exist. `--paths` chooses the directory; `-o` is a filename template, not just a directory.

Download with details:

``` sh
yt-dlp --write-description --write-info-json --write-subs --sub-langs 'de,en' --write-thumbnail 'link'
```

`--write-annotations` is obsolete. `-f best` requests a combined stream and can be worse than the default separate-stream selection. Sidecars can contain private metadata; protect them as you would the downloaded content.

To find ordinary YouTube links in a static page, these limited patterns cover common URL forms:

- Videos: `https?://(www\.)?(youtube\.com/watch\?v=[A-Za-z0-9_-]{11}|youtu\.be/[A-Za-z0-9_-]{11})`
- Playlists: `https?://(www\.)?youtube\.com/playlist\?list=[A-Za-z0-9_-]+`

The hyphen is last in each character class; playlist IDs are not assumed to have a fixed length. This is not a general HTML parser: encoded URLs, different query ordering, embed/Shorts links, and JavaScript-generated links need other handling.

In **Bash**, fetch the page once (example: <https://cs1000.vercel.app>), retain full URLs, and deduplicate them. Use a fresh working directory for these scratch files:

``` sh
set -euo pipefail
curl --fail --show-error --location https://cs1000.vercel.app --output video-page.html
pattern='https?://(www\.)?(youtube\.com/watch\?v=[A-Za-z0-9_-]{11}|youtu\.be/[A-Za-z0-9_-]{11}|youtube\.com/playlist\?list=[A-Za-z0-9_-]+)'
if ! grep -oE "$pattern" video-page.html > candidate-links.txt; then
    printf 'No matching URLs found, or link extraction failed.\n' >&2
    exit 1
fi
sort -u candidate-links.txt > download.txt
```

To download all videos and playlists listed in `download.txt` we can now run the following command. This will also put all playlist videos in an own subfolder:

``` sh
yt-dlp --batch-file download.txt --paths downloads -o '%(playlist_title|Single videos)s/%(playlist_index|0)s - %(title)s [%(id)s].%(ext)s'
```

The batch file supplies the URLs; no undefined `${line}` argument is needed. IDs keep distinct videos with the same title from colliding. In a Windows `.bat` file, double each `%` in output templates; do not double them in interactive CMD, PowerShell, or Bash.

## Download audio only

``` sh
yt-dlp --extract-audio --audio-format mp3 --audio-quality 0 'link'
```

MP3 extraction requires ffmpeg and can transcode lossily; `--audio-quality 0` selects a high-quality encoder setting, not better-than-source audio.

This **PowerShell** helper requires already installed `yt-dlp.exe` and ffmpeg. It uses a chosen output directory, keeps titles/IDs, and does not change the working directory or rename unrelated files:

``` ps1
function ytdlpl {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Playlist,
        [string]$Destination = (Join-Path $PWD.Path 'audio')
    )

    Get-Command yt-dlp.exe -ErrorAction Stop | Out-Null
    yt-dlp.exe --windows-filenames --no-overwrites --yes-playlist --extract-audio --audio-format mp3 --audio-quality 2 --paths $Destination -o '%(playlist_title|Single videos)s/%(playlist_index|0)s - %(title)s [%(id)s].%(ext)s' -- $Playlist
    if ($LASTEXITCODE -ne 0) { throw "yt-dlp failed with exit code $LASTEXITCODE." }
}

ytdlpl -Playlist 'link' -Destination 'D:\Media\Audio'
```

## Download Playlists

Download a playlist:

``` sh
yt-dlp --yes-playlist -o '%(playlist_title)s/%(playlist_index)03d - %(title)s [%(id)s].%(ext)s' 'link'
```

Download a playlist with audio only:

``` sh
yt-dlp --yes-playlist --extract-audio --audio-format mp3 -o '%(playlist_title)s/%(playlist_index)03d - %(title)s [%(id)s].%(ext)s' 'link'
```

## Download Subtitles

Check available subs:

``` sh
yt-dlp --list-subs 'link'
```

Download auto generated subs:

``` sh
yt-dlp --sub-langs "de" --write-auto-subs --skip-download --convert-subs srt -o "youtube-text.%(ext)s" 'link'
```

Download subs in german. Change `--sub-langs "de"` for other languages:

``` sh
yt-dlp --sub-langs "de" --write-subs --skip-download --convert-subs srt -o "youtube-text.%(ext)s" 'link'
```

These commands produce `youtube-text.de.srt` for the `de` language. Auto-generated captions may be inaccurate, and a requested language may not exist; inspect `--list-subs` first.

Create a **plain-text derivative**, keeping the original SRT. The examples remove cue indices/timestamps and optional bracketed sound annotations, normalize whitespace, and deduplicate only adjacent identical text lines. Later repeated phrases and numeric caption text are preserved. This loses timing, sound cues, and some repetition information; it is not a valid subtitle file or a lossless transcript.

Linux:

```sh
awk '
BEGIN { new_cue = 1 }
{
    sub(/\r$/, "")
    if ($0 ~ /^[[:space:]]*$/) { new_cue = 1; next }
    if (new_cue && $0 ~ /^[0-9]+$/) { new_cue = 0; next }
    if ($0 ~ /^[0-9]{2}:[0-9]{2}:[0-9]{2},[0-9]{3}[[:space:]]+-->/) {
        new_cue = 0; next
    }
    new_cue = 0
    gsub(/\[[^]]*\]/, "")
    gsub(/[[:space:]]+/, " ")
    sub(/^ /, ""); sub(/ $/, "")
    if ($0 != "" && $0 != previous) {
        printf "%s%s", separator, $0
        separator = " "; previous = $0
    }
}
END { print "" }
' youtube-text.de.srt > youtube-text_clean.txt
```

Windows:

```ps1
$newCue = $true
$previous = $null
$filtered = foreach ($line in (Get-Content -LiteralPath .\youtube-text.de.srt -Encoding UTF8 -ErrorAction Stop)) {
    $text = $line.Trim()
    if (-not $text) { $newCue = $true; continue }
    if ($newCue -and $text -match '^\d+$') { $newCue = $false; continue }
    if ($text -match '^\d{2}:\d{2}:\d{2},\d{3}\s+-->') {
        $newCue = $false
        continue
    }
    $newCue = $false
    $text = ($text -replace '\[[^\]]*\]', '' -replace '\s+', ' ').Trim()
    if ($text -and $text -cne $previous) {
        $text
        $previous = $text
    }
}
($filtered -join ' ') | Set-Content -LiteralPath .\youtube-text_clean.txt -Encoding UTF8 -ErrorAction Stop
```

Do not remove every globally repeated line with `awk '!seen[$0]++'`: legitimate repeated speech would disappear. POSIX sed does not provide non-greedy `.*?`; the bounded bracket pattern above avoids that mistake. Keep captions local unless you have permission to share their contents with another service.
