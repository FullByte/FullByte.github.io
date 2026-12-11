---
date: 2023-12-22
modified: 2025-10-31
description: FFmpeg is a great tool and here are some examples.
tags:
- Tech
- Tools
---

# FFmpeg

FFmpeg is a great tool and here are some examples.

Examples are independent: adapt input/output names and check codec support with `ffmpeg -encoders` and filter support with `ffmpeg -filters`. Keep originals; `-y` overwrites without prompting, whereas `-n` refuses overwrites. Bash examples using `grep` are not native PowerShell commands.

| What          | Where                                   |
|---------------|-----------------------------------------|
| Official Page | <https://ffmpeg.org/>                   |
| Source        | <https://github.com/FFmpeg/FFmpeg>      |
| Download      | <https://ffmpeg.org/download.html>      |
| Docs          | <https://ffmpeg.org/documentation.html> |
| Windows       | `choco install ffmpeg`              |
| Ubuntu         | `sudo apt -y install ffmpeg`                |

Helper:

- FFmpeg Command Generator <https://www.mrfdev.com/ffmpeg-command-generator>
- Python bindings for FFmpeg: <https://github.com/kkroening/ffmpeg-python>

Links:

- ffmpeg libav tutorial: <https://github.com/leandromoreira/ffmpeg-libav-tutorial>

## File Information

Get codec details of a given video file e.g. "video.mp4":

``` sh
ffprobe -v error -select_streams v:0 -show_entries stream=codec_name -of default=noprint_wrappers=1:nokey=1 video.mp4
```

Change the title of input.mp4 to "My Title"

``` sh
ffmpeg -i input.mp4 -map 0 -map_metadata -1 -metadata title="My Title" -c copy output.mp4
```

`-map 0` preserves all streams if the destination container supports them; otherwise select compatible streams explicitly. `-map_metadata -1` disables global metadata copying, not every stream's metadata or identifying content. Chapters, stream tags and embedded data need separate review; this is not a privacy-sanitization guarantee.

Get a list of audio/video/subtitle encoders

``` sh
ffmpeg -hide_banner -encoders
```

Get only audio encoders

``` sh
ffmpeg -hide_banner -encoders | grep "^ A"
```

Get only video encoders

``` sh
ffmpeg -hide_banner -encoders | grep "^ V"
```

Analyze video frames, timecode and metadata

``` sh
ffmpeg -i input.mp4 -vf showinfo -f null -
```

Decode the video/audio streams of all MP4 files in a folder, reporting failures (PowerShell). This is a decode check, not proof of complete content, correct subtitles or visual quality:

``` ps1
$failed = @()
Get-ChildItem -File -Filter "*.mp4" | ForEach-Object {
    Write-Host "Checking: $($_.Name)"
    ffmpeg.exe -v error -xerror -err_detect explode -i $_.FullName -map "0:v?" -map "0:a?" -f null -
    if ($LASTEXITCODE -ne 0) {
        $failed += $_.FullName
    }
}
if ($failed.Count -gt 0) {
    throw "Decode checks failed: $($failed -join ', ')"
}
```

## Download video streams

For streams you are authorized to save, locate the playlist, e.g. Chrome > F12 > Network > Filter: m3u8. Download and concatenate the fragments:

``` sh
ffmpeg -protocol_whitelist "file,http,https,tcp,tls" -i "playlist.m3u8" -c copy -bsf:a aac_adtstoasc output.mp4
```

Only process trusted playlists: the protocol whitelist permits referenced local files and network URLs, not just the initial playlist. This example does not bypass DRM or grant recording rights. `aac_adtstoasc` is relevant to AAC streams; adapt codecs/container for other media.

## Time Lapse Helper

Select one representative frame per batch of 100 input frames, scale to VGA and play the results at 25 fps. This is frame-batch sampling, not an exact interval in seconds; change the batch size or playback rate to adjust speed. Audio is omitted.

``` sh
ffmpeg -i input.mp4 -an -vf "thumbnail=100,scale=vga,setpts=N/(25*TB),fps=25" -c:v libx264 -pix_fmt yuv420p output.mp4
```

**Extract frames for timelapse**

``` sh
ffmpeg -i videoname.mp4 -vf fps=1/5 videoname%05d.jpg
```

Change the value `fps=1/5` to whatever works best (fps=1/5 = every 5 seconds one picture)

**Extract frames from a video as image file**

Extract all frames

``` sh
ffmpeg -i input.mp4 -fps_mode passthrough output%d.png
```

Extract all frames in a given timeframe e.g.: between 3 and 5 seconds as well as 55 and 60 seconds:

``` sh
ffmpeg -i input.mp4 -vf "select=between(t\,3\,5)+between(t\,55\,60)" -fps_mode passthrough output%d.png
```

Extract only one frame per second:

``` sh
ffmpeg -i input.mp4 -vf "fps=1" out%d.png
```

Extract only one frame

``` sh
ffmpeg -i input.mp4 -ss 00:00:10.000 -vframes 1 thumbnail.jpg
```

**Create Time Lapse Video using pictures**

This example will create a video based on pictures as input. In this case the files are from a GoPro so all pictures start with a "G" followed by seven digits e.g. G0011565.jpg. The starting number of the series of pictures is 11021 in my example. Change the value for "start_number", the filename prefix (in this case "G") and the length of the number (currently 7) to match your requirements.

``` sh
ffmpeg -framerate 30 -start_number 11021 -i "E:\path\G%07d.jpg" -c:v libx264 "E:\path\output.mp4"
```

**GIF video summary**

``` sh
ffmpeg -i input.mp4 -vf "thumbnail=100,scale=vga,setpts=N/(25*TB),fps=25,split[a][b];[b]palettegen[p];[a][p]paletteuse" -loop 0 output.gif
```

## Add Subtitles

Burn subtitles into the video pixels. This requires re-encoding and is different from adding a selectable subtitle stream.

Run `ffmpeg -buildconf` and `ffmpeg -filters` to check for libass support and the `ass`/`subtitles` filters. Installing libass alone does not add those filters to an FFmpeg build that lacks them.

Convert the subtitles to .ass format, then use them for a video filter:

``` sh
ffmpeg -i sub.srt sub.ass
ffmpeg -i video_nosub.mp4 -vf ass=sub.ass video_withsub.mp4
```

## Manipulate Sound {#manupulate-sound}

**Remove audio**

``` sh
ffmpeg -i input.mp4 -map 0:v -c copy output.mp4
```

**Overwrite sound with silence**

Mute the automatically selected audio stream between 30 seconds and 90 seconds. For multiple audio tracks, select and filter each required track explicitly:

``` sh
ffmpeg -i input.mp4 -vcodec copy -af "volume=enable='between(t,30,90)':volume=0" output.mp4
```

**Replace Audio with music**

``` sh
ffmpeg -stream_loop -1 -i "input_music.mp3" -i "input_video.mp4" -map 0:a:0 -map 1:v:0 -c:v copy -c:a aac -ac 2 -shortest output.mp4
```

**Add Music to loop through the whole video**

Mix an existing audio track with looping music; default mix normalization reduces clipping risk. This requires an audio track in the video. Use the replacement example above for a silent video.

``` sh
ffmpeg -i input_video.mp4 -stream_loop -1 -i input_music.mp3 -filter_complex "[0:a:0][1:a:0]amix=inputs=2:duration=longest:dropout_transition=0[a]" -map 0:v:0 -map "[a]" -c:v copy -c:a aac -shortest output.mp4
```

**Add audio file to video**

Mux video.mp4 and audio.mp4 to output.mp4. The -shortest option will cause the output duration to match the duration of the shortest input stream.

``` sh
ffmpeg -i video.mp4 -i audio.mp4 -c copy -map 0:v:0 -map 1:a:0 -shortest output.mp4
```

**Delay audio**

Shift audio timestamps by 3.14 seconds using the same input twice. With stream copy, this is a timestamp offset rather than an audio filter inserting silence:

``` sh
ffmpeg -i input.mp4 -itsoffset 3.14 -i input.mp4 -map 0:v:0 -map 1:a:0 -c copy output.mp4
```

## Stream Video

### Stream local file to RTMP

The command below serves a file over [RTMP](https://ffmpeg.org/ffmpeg-all.html#rtmp) to a single incoming client. This is not a multi-client streaming server. Loopback binding limits access to this machine; do not expose it publicly without a properly secured server. Stream copy requires video/audio codecs supported by FLV/RTMP (commonly H.264/AAC).

``` sh
# RTMP server
ffmpeg -re -i input.mp4 -listen 1 -c copy -f flv rtmp://127.0.0.1/live

# RTMP client
ffplay rtmp://127.0.0.1/live
```

## Manipulate Video

### Optimize under water videos

Underwater videos usually suffer from color loss, decreased contrast, and color shifts due to water absorption and scattering.

Using color correction and other enhancements with ffmpeg can significantly improve visual quality:

These are starting points, not calibrated corrections. They cannot recover colours or detail that the camera did not capture; adjust carefully to avoid clipping and unnatural colour.

| **Problem**                   | **Solution**                      | **ffmpeg Command**                                                                                                                                             |
| ----------------------------- | --------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Blue/Green Tint               | Boost Red Channel (Color Balance) | `ffmpeg -i input.mp4 -vf "colorbalance=rs=0.4:rm=0.4:rh=0.3" -c:a copy output.mp4`                                                                             |
| Lack of Contrast and Vibrancy | Increase Contrast & Saturation    | `ffmpeg -i input.mp4 -vf "eq=contrast=1.3:saturation=1.2" -c:a copy output.mp4`                                                                                |
| Video is Dark or Dull         | Brighten and Gamma Correction     | `ffmpeg -i input.mp4 -vf "eq=brightness=0.05:gamma=1.2" -c:a copy output.mp4`                                                                                  |
| Incorrect White Balance       | Adjust Color Channels             | `ffmpeg -i input.mp4 -vf "colorchannelmixer=rr=1.5:gg=1.0:bb=0.8" -c:a copy output.mp4`                                                                        |
| Blurred or Low Detail         | Sharpening                        | `ffmpeg -i input.mp4 -vf "unsharp=5:5:1.0:5:5:0.0" -c:a copy output.mp4`                                                                                       |
| Noise or Grain                | Noise Reduction                   | `ffmpeg -i input.mp4 -vf "hqdn3d=1.5:1.5:6:6" -c:a copy output.mp4`                                                                                            |
| Multiple Issues               | Combined Filters                  | `ffmpeg -i input.mp4 -vf "colorbalance=rs=0.4:rm=0.4:rh=0.3,eq=contrast=1.2:gamma=1.2:saturation=1.3,unsharp=5:5:0.8,hqdn3d=1.5:1.5:4:4" -c:a copy output.mp4` |

All commands in a one-liner:

``` sh
ffmpeg -i input.mp4 -vf "colorbalance=rs=0.3:rm=0.3:rh=0.2,eq=contrast=1.2:saturation=1.05:brightness=0.05:gamma=1.1,colorchannelmixer=rr=1.3:gg=1.0:bb=0.9,unsharp=5:5:0.8,hqdn3d=1.2:1.2:5:5" -c:a copy balanced_output.mp4
```

If the result is no good, try adjusting

- colorbalance e.g. range from (0.4, 0.4, 0.3) to (0.2, 0.2, 0.1)
- colorchannelmixer red channel range from rr=1.6 to rr=1.1
- contrast and gamma to maintain naturalness

### Stack Videos in a Grid

Normalize dimensions, frame rates and pixel formats as needed. Horizontal stacks need matching heights; vertical stacks need matching widths. These examples stack video, not mix all input audio tracks.

- 2 Videos Horizontally: ```ffmpeg -i input0.mp4 -i input1.mp4 -filter_complex hstack=inputs=2 horizontal-stacked-output.mp4```
- 2 Videos Vertically: ```ffmpeg -i input0.mp4 -i input1.mp4 -filter_complex vstack=inputs=2 vertical-stack-output.mp4```
- Videos of Different Lengths: ```ffmpeg -i input0.mp4 -i input1.mp4 -filter_complex hstack=inputs=2:shortest=1 shortest-output.mp4```
- 2×2 Grid of Videos:

``` sh
ffmpeg -i input0.mp4 -i input1.mp4 -i input2.mp4 -i input3.mp4 -filter_complex "[0:v][1:v]hstack=inputs=2[top]; [2:v][3:v]hstack=inputs=2[bottom]; [top][bottom]vstack=inputs=2[v]" -map "[v]" output.mp4

ffmpeg -i input0.mp4 -i input1.mp4 -i input2.mp4 -i input3.mp4 -i input4.mp4 -i input5.mp4 -filter_complex "[0:v][1:v][2:v]hstack=inputs=3[top]; [3:v][4:v][5:v]hstack=inputs=3[bottom]; [top][bottom]vstack=inputs=2[v]" -map "[v]" output.mp4
```

### Trim video

- Without re-encoding (keyframe-limited, not guaranteed frame-accurate): ```ffmpeg -ss 00:00:10 -i input.mp4 -t 5 -c copy output.mp4```
- With re-encoding (5 seconds starting at 10 seconds): ```ffmpeg -ss 00:00:10 -i input.mp4 -t 5 -c:v libx264 -c:a aac -b:a 128k output.mp4```
- GIF from a special section (change "-ss 5.0 -t 3.2"): ```ffmpeg -ss 5.0 -t 3.2 -i input.mp4 -vf "fps=12,scale=480:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" -loop 0 output.gif```

### Delay audio/video

To fix audio/video sync you can delay either video or audio.

- Delay video timestamps by 3.14 seconds: ```ffmpeg -i input.mp4 -itsoffset 3.14 -i input.mp4 -map 1:v:0 -map 0:a:0 -c copy output.mp4```

### Rotate a video

For a 90 degrees rotation use one of the following options:

- 0 = 90 degrees counterclockwise and vertical flip
- 1 = 90 degrees clockwise
- 2 = 90 degrees counterclockwise
- 3 = 90 degrees clockwise and vertical flip

- Example: ```ffmpeg -i input.mp4 -vf "transpose=1" output.mp4```
- 180 degrees: ```ffmpeg -i input.mp4 -vf "transpose=2,transpose=2" output.mp4```

## Draw with FFMPEG

### Generate test video color pattern

``` sh
ffmpeg -f lavfi -i testsrc=duration=10:size=1280x720:rate=30 testsrc.mpg
```

### Generate Game of life

Simple version:

```sh
ffmpeg -f lavfi -i life=size=640x480:rate=30 -frames:v 300 _ffmpeg_game_of_life1.mp4
```

Using colors:

```sh
ffmpeg -f lavfi -i "life=s=960x540:mold=10:r=60:ratio=0.1:death_color=#C83232:life_color=#00ff00,scale=960:540:flags=16" -c:v libx264 -crf 41 -frames:v 1800 -r 60 -t 30 _ffmpeg_game_of_life2.mp4
```

## Video Stabilization

Requires `libvidstab` additionally to ffmpeg

- Generate stabilization data `transforms.trf`: ```ffmpeg -i input.mkv -vf vidstabdetect -f null -```
- Use `transforms.trf` and create a new stabilized video: ```ffmpeg -i input.mkv -vf vidstabtransform input-stabilized.mkv```
- Compare old and new video side by side: ```ffmpeg -i input.mkv -i input-stabilized.mkv  -filter_complex hstack input-compared.mkv```

## Slideshow

Create a file e.g. `input.txt` with the following content:

``` txt
file '/path/to/pics/pic1.png'
duration 5
file '/path/to/pics/pic2.png'
duration 4
file '/path/to/pics/pic3.png'
duration 3
file '/path/to/pics/pic4.png'
duration 2
file '/path/to/pics/pic4.png'
```

Repeat the last image without a duration so its preceding duration is honored. The extra final frame can extend the encoded duration slightly. All images should have compatible dimensions.

Then use [ffmpeg](https://trac.ffmpeg.org/wiki/Slideshow) [concat](https://ffmpeg.org/ffmpeg-formats.html#concat) and reference your `input.txt`:

``` sh
ffmpeg -f concat -safe 0 -i input.txt -fps_mode vfr -pix_fmt yuv420p output.mp4
```

`-safe 0` permits the absolute paths above: use it only with a trusted list you created. Relative paths in a concat list resolve relative to that list, not necessarily your shell's directory.

Alternatively create an animated WebP with numbered PNGs:

``` sh
ffmpeg -framerate 1 -i "%d.png" -c:v libwebp_anim -pix_fmt yuv420p -loop 0 output.webp
```

Or create a looping WebP animation with numbered PNGs:

``` sh
ffmpeg -framerate 1 -i "%d.png" -vf "scale=720:720:force_original_aspect_ratio=decrease,pad=720:720:(ow-iw)/2:(oh-ih)/2" -c:v libwebp_anim -pix_fmt yuv420p -loop 0 -quality 50 output.webp
```

Numbered inputs are consecutive files such as `1.png`, `2.png`, ... in the current directory. `-framerate 1` gives one second per image; the second example fits and pads to 720 by 720 without stretching. The build needs the `libwebp_anim` encoder.

## Resize Video

- Smaller MP4 (with sound) e.g. for Messenger: ```ffmpeg -i input.mp4 -vf "scale=-2:480" -c:v libx264 -preset slow -crf 21 -profile:v baseline -pix_fmt yuv420p -r 25 -g 50 -c:a aac -b:a 160k -ar 44100 -f mp4 output.mp4```
- Smaller MP4 (no sound) e.g. for Messenger: ```ffmpeg -i input.mp4 -an -vf "scale=vga" messenger.mp4```
- Video scaling for upload limitations (approximately half-size, rounded to even dimensions): ```ffmpeg -i input.mp4 -vf "scale=trunc(iw/4)*2:trunc(ih/4)*2" output.mp4```

## Convert Video

- AVI to MKV ([H.264](https://trac.ffmpeg.org/wiki/Encode/H.264)): ```ffmpeg -i input.avi -c:v libx264 -preset slow -crf 15 output.mkv```
- GIF to MP4: ```ffmpeg -i input.gif -vf "fps=15,scale=trunc(iw/2)*2:trunc(ih/2)*2" -c:v libx264 -pix_fmt yuv420p output.mp4```
- GIF to MP4 alt: ```ffmpeg -i input.gif -movflags faststart -pix_fmt yuv420p -vf "scale=trunc(iw/2)*2:trunc(ih/2)*2" output.mp4```
- MP4 to GIF: ```ffmpeg -i input.mp4 -vf "fps=12,scale=480:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" -loop 0 output.gif```
- VOB to MKV: ```ffmpeg -analyzeduration 100M -probesize 100M -i input.vob -map 0:v:0 -map 0:a:0 -codec:v libx264 -crf 21 -codec:a libmp3lame -qscale:a 2 -threads 10 output.mkv```
- MP4 to WebP: ```ffmpeg -i input.mp4 -vf "fps=30,scale=720:-2:flags=lanczos" -c:v libwebp_anim -lossless 0 -compression_level 6 -q:v 50 -loop 0 -preset picture -an output.webp```
- MOV to MP4: ```ffmpeg -i input.mov -c:v libx264 -pix_fmt yuv420p -c:a aac -movflags +faststart output.mp4```
- MKV to MP4 (requires MP4-compatible video): ```ffmpeg -i input.mkv -c copy -c:a aac output.mp4```

Two-pass AV1 example (Bash). Keep video settings identical between passes; `200k` is only an illustrative bitrate. `-f null -` discards pass-one output on both Unix and Windows, without mixing CMD's `^` with Bash. Pass logs use the `av1-pass` prefix; use distinct prefixes for concurrent jobs.

``` bash
# Pass 1
ffmpeg -i input.mp4 -map 0:v:0 -an -c:v libaom-av1 -pix_fmt yuv420p -b:v 200k -vf "scale=720:-2" -cpu-used 1 -tile-columns 2 -row-mt 1 -threads 8 -passlogfile av1-pass -pass 1 -f null - &&
# Pass 2
ffmpeg -i input.mp4 -map 0:v:0 -map "0:a:0?" -c:v libaom-av1 -pix_fmt yuv420p -b:v 200k -vf "scale=720:-2" -cpu-used 1 -tile-columns 2 -row-mt 1 -threads 8 -passlogfile av1-pass -pass 2 -c:a aac -movflags +faststart output.mp4
```

Script to convert a video into gif

``` bash
function video_to_gif {
  if (( $# < 2 || $# > 5 )); then
    printf 'Usage: video_to_gif INPUT OUTPUT [FPS [WIDTH [LOOP]]]\n' >&2
    return 1
  fi
  local input="$1"
  local output="$2"
  local fps="${3:-10}"
  local scale="${4:-1080}"
  local loop="${5:-0}"

  if [[ ! "$fps" =~ ^[1-9][0-9]*$ || ! "$scale" =~ ^[1-9][0-9]*$ || ! "$loop" =~ ^(-1|0|[1-9][0-9]{0,4})$ ]] ||
     (( loop > 65535 )); then
    printf 'FPS and width must be positive integers; loop must be -1 through 65535.\n' >&2
    return 1
  fi
  ffmpeg -i "$input" -vf "fps=${fps},scale=${scale}:-2:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" -loop "$loop" "$output"
}
```

Export all video frames as images (create `frames` first). In a CMD batch file, double `%` in the image pattern; `%1` is a CMD argument placeholder, not a Bash input filename.

``` sh
ffmpeg -i input.mp4 -fps_mode passthrough frames/out-%03d.jpg
```

Remove GoPro TimeCode from MP4

Select only video/audio to omit a GoPro's separate data/timecode stream, and disable creation of an MP4 timecode track. This does not remove timecode burned into pixels or every metadata tag:

``` sh
ffmpeg -i input.mp4 -map "0:v?" -map "0:a?" -c copy -write_tmcd 0 output.mp4
```

### VOB preparation

To byte-join consecutive segments of the **same unencrypted DVD title**, list them in order and exclude menu files such as `VTS_01_0.VOB`. This is not a general way to merge unrelated videos or bypass copy protection:

- Windows CMD: ```copy /b VTS_01_1.VOB+VTS_01_2.VOB+VTS_01_3.VOB+VTS_01_4.VOB fullvideo.vob```
- Bash: ```cat VTS_01_1.VOB VTS_01_2.VOB VTS_01_3.VOB VTS_01_4.VOB > fullvideo.vob```

It is also possible to use ffmpeg :)

``` sh
ffmpeg -i "concat:VTS_01_1.VOB|VTS_01_2.VOB|VTS_01_3.VOB|VTS_01_4.VOB" -f mpeg -c copy output.mpeg
```

Get information about the VOB file in order to get the right audio and video streams:

``` sh
ffprobe fullvideo.vob
```

Then map the right video and audio streams and create an MKV file e.g.:

``` sh
ffmpeg -analyzeduration 100M -probesize 100M -i fullvideo.vob -map 0:v:0 -map 0:a:0 -codec:v libx264 -crf 21 -codec:a libmp3lame -qscale:a 2 -threads 10 output.mkv
```

These mappings select the first video and audio streams regardless of their absolute indices. Inspect `ffprobe` output and select another audio track explicitly if needed.

### Convert many GIF in one folder

Existing outputs are checked explicitly: some FFmpeg builds return zero even when `-n` refuses an overwrite.

``` ps1
$failed = @()
Get-ChildItem -File -Filter "*.gif" | ForEach-Object {
    $output = Join-Path $_.DirectoryName ($_.BaseName + ".mp4")
    if (Test-Path -LiteralPath $output) {
        Write-Warning "Refusing to overwrite: $output"
        $failed += $_.FullName
        return
    }
    ffmpeg.exe -n -i $_.FullName -movflags +faststart -pix_fmt yuv420p -vf "scale=trunc(iw/2)*2:trunc(ih/2)*2" $output
    if ($LASTEXITCODE -ne 0) {
        $failed += $_.FullName
    }
}
if ($failed.Count -gt 0) {
    throw "GIF conversion failed: $($failed -join ', ')"
}
```

## Convert to Audio

- WAV to M4A (audio-only MP4): ```ffmpeg -i audio.wav -vn -c:a aac -b:a 192k audio.m4a```
- MP4 to WAV: ```ffmpeg -i input.mp4 -vn -acodec pcm_s16le -ar 44100 -ac 2 output.wav```
- MP4 to FLAC (16-bit): ```ffmpeg -i input.mp4 -vn -c:a flac -sample_fmt s16 -ar 44100 output.flac```
- MP4 to MP3: ```ffmpeg -i input.mp4 -vn -c:a libmp3lame -b:a 320k -ar 44100 -ac 2 output.mp3```
- MP3 to OGA: ```ffmpeg -i input.mp3 -c:a libvorbis output.oga```
- JPG to MP4: ```ffmpeg -loop 1 -i img.jpg -c:v libx264 -t 30 -pix_fmt yuv420p output.mp4```

### Convert all files in the current path to mp3

This attempts to extract the first audio stream of each non-MP3 file using `libmp3lame` defaults. It continues after unsupported files or collisions, then reports failures. `-n` prevents overwriting existing MP3s (including collisions from inputs with the same basename).

``` ps1
$failed = @()
Get-ChildItem -File | Where-Object { $_.Extension -ne ".mp3" } | ForEach-Object {
    $output = Join-Path $_.DirectoryName ($_.BaseName + ".mp3")
    if (Test-Path -LiteralPath $output) {
        Write-Warning "Refusing to overwrite: $output"
        $failed += $_.FullName
        return
    }
    ffmpeg.exe -n -i $_.FullName -map 0:a:0 -vn -map_metadata -1 -c:a libmp3lame $output
    if ($LASTEXITCODE -ne 0) {
        $failed += $_.FullName
    }
}
if ($failed.Count -gt 0) {
    throw "Audio extraction failed: $($failed -join ', ')"
}
```
