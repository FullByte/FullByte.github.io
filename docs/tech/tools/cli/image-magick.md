---
date: 2023-12-22
modified: 2023-12-22
description: 'Convert some PNGs into a PDF:'
tags:
- Tech
- Tools
---

# ImageMagick

| What          | Where                                                                              |
|---------------|------------------------------------------------------------------------------------|
| Official Page | <https://imagemagick.org>                                                          |
| Source        | <https://github.com/imagemagick/imagemagick>                                       |
| Download      | <https://imagemagick.org/script/download.php>                                      |
| Install       | `sudo apt install imagemagick` or `choco install imagemagick`                      |
| Examples      | <https://imagemagick.org/script/examples.php> or <https://imagemagick.org/script/> |

These examples use ImageMagick 7's `magick` command. ImageMagick 6 uses separate executables; on Windows, `convert.exe` is a filesystem utility, not ImageMagick. Keep originals and use distinct output paths.

## Simple Convert

Convert some PNGs into a PDF:

``` sh
magick prefix-*.png FINAL.pdf
```

Glob ordering controls page order; zero-pad numeric filenames or list inputs explicitly. PDF writing may be restricted by security policy; reading/rendering PDFs normally also needs Ghostscript. Do not disable the entire policy to bypass a format restriction.

Convert HEIC images to JPEG in a **new** output directory (Bash). The originals remain, but an existing destination JPEG could otherwise be overwritten:

``` bash
mkdir jpg && magick mogrify -path jpg -auto-orient -format jpg *.heic
```

HEIC requires codec support in your build (`magick identify -list format`). JPEG is lossy and cannot preserve transparency; check orientation and colour profiles after conversion.

## GIF

Use ImageMagick to optimize a GIF

``` sh
magick input.gif -coalesce -layers Optimize output.gif
```

For resizing an animation, insert `-resize "320x240"` after `-coalesce` and before optimization. Coalescing reconstructs full frames before processing; verify timing and playback after optimization.

## Resize

Fit an image inside a 1024 by 768 box, preserving aspect ratio (not necessarily producing exactly that size):

``` sh
magick file.jpg -auto-orient -resize "1024x768" file-resized.jpg
```

Create an exact 32 by 32 PNG thumbnail, fitting the whole image and padding transparently:

``` sh
magick file.png -auto-orient -thumbnail "32x32" -background transparent -gravity center -extent 32x32 file-32px.png
```

A square PNG is suitable as an icon image; creating an ICO favicon is a separate format conversion.

## Diff Images

Using ImageMagick with git ([Source](https://github.com/niedzielski/git-diff-img)) to see differences in images:

The following helper retains the original Unix/X11 display workflow; Windows builds may not provide `magick display`. On Windows, use `magick compare`/`magick montage` to write images and open the result in a suitable viewer instead. This compares pixels, not Git binary metadata.

Place the script below on `PATH` as `git-diff-img` and make it executable. Git discovers that name automatically. An optional **repository-local** alias can invoke the same helper without duplicating its implementation:

``` sh
git config alias.diff-img '!git-diff-img'
```

Script for `~/bin/git-diff-img`:

``` sh
#!/usr/bin/env sh
exec git difftool --no-prompt --trust-exit-code -x '
  image_diff() (
  tmpdir=$(mktemp -d) || exit 1;
  trap '"'"'rm -f -- "$tmpdir/diff.png" "$tmpdir/montage.png"; rmdir -- "$tmpdir"'"'"' 0;
  magick compare "$1" "$2" "$tmpdir/diff.png";
  status=$?;
  if [ "$status" -gt 1 ]; then
    exit "$status";
  fi;
  magick montage "$1" "$tmpdir/diff.png" "$2" -mode concatenate -tile 3x1 "$tmpdir/montage.png" || exit 1;
  magick display -title "$BASE: Local | Diff | Remote" "$tmpdir/montage.png";
  );
  image_diff
' "$@"
```

`compare` exits 1 when images differ; that is expected, whereas larger statuses are errors. `--trust-exit-code` propagates helper failures. Sequential steps avoid hiding errors in a pipeline. Semicolons preserve command boundaries when Git evaluates the command string; the subshell keeps its cleanup trap separate from Git's own cleanup.

Execute against PNG paths using a quoted Git pathspec, rather than shell expansion:

``` sh
git diff-img -- '*.png'
```
