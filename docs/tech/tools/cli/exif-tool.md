---
date: 2023-12-22
modified: 2026-12-11
description: Inspect JPEG metadata, preserve orientation while removing tags, and understand backup and privacy limitations.
tags:
- Tech
- Tools
---

# EXIFtool

| What          | Where                                  |
| ------------- | -------------------------------------- |
| Official Page | <https://exiftool.org>                 |
| Source        | <https://github.com/exiftool/exiftool> |
| Download      | <https://exiftool.org/> |
| Windows       | `choco install exiftool`                 |
| Debian/Ubuntu | `sudo apt install libimage-exiftool-perl` |

## Examples

Inspect metadata first:

``` sh
exiftool -a -G1 -s "file.jpg"
```

The following examples target **JPEG copies**, not arbitrary RAW/TIFF/PDF/video files. By default, ExifTool preserves a `file.jpg_original` backup, which still contains the original metadata. Keep that backup private; do not publish it accidentally.

Remove writable metadata while copying back **EXIF orientation** from the original:

``` sh
exiftool -all:all= -tagsfromfile @ -exif:Orientation "file.jpg"
```

`@` means the file being edited is also the metadata source. This preserves the orientation tag but does not rotate image pixels. Removing an ICC profile/colour-space tags can change colour rendering; retain them deliberately when appropriate.

Remove writable metadata without preserving orientation:

``` sh
exiftool -all= "file.jpg"
```

Without orientation, some images may display rotated unless their pixels were normalised first. These commands remove more than EXIF alone (for example writable XMP/IPTC), but do **not** guarantee that every identifying detail is gone: filenames, filesystem attributes, visible content, and format-specific data may remain.

Re-run the inspection command and review the image before sharing. `-overwrite_original` disables the backup; `-overwrite_original_in_place` additionally attempts to preserve filesystem attributes and does not mean the file is edited without rewriting it. Use either only when an independent backup is available. Do not blanket-strip metadata from RAW/TIFF files needed for rendering, or treat PDF metadata deletion as secure redaction. See [ExifTool FAQ 32](https://exiftool.org/faq.html#Q32).
