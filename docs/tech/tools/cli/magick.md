---
date: 2024-12-04
modified: 2024-12-04
description: Convert all images in a given folder from heic to jpg
tags:
- Tech
- Tools
---

# Magick

`magick` is the ImageMagick 7 CLI; see the [ImageMagick guide](image-magick.md). HEIC decoding requires an enabled HEIC/libheif codec in the build (`magick identify -list format`).

## Examples

Convert HEIC images to JPEG, preserving originals. Run each example independently in a directory containing HEIC files. A **new** `jpg` directory prevents accidental overwrites of existing JPEGs. `[0]` selects the first image rather than exporting a multi-image collection. JPEG is lossy and cannot preserve transparency; check orientation, HDR/colour and metadata after conversion.

Interactive Windows CMD uses one `%`:

``` cmd
mkdir jpg && for %i in (*.heic) do magick "%i[0]" -auto-orient "jpg\%~ni.jpg"
```

A `.bat` file uses doubled `%%` and stops on conversion errors:

``` bat
@echo off
mkdir jpg || exit /b 1
for %%i in (*.heic) do (
    magick "%%i[0]" -auto-orient "jpg\%%~ni.jpg" || exit /b 1
)
```

``` ps1
$images = @(Get-ChildItem -File -Filter "*.heic")
if ($images.Count -eq 0) {
    throw "No HEIC files found."
}
if (Test-Path -LiteralPath ".\jpg") {
    throw "Output directory already exists: jpg"
}
$destination = New-Item -ItemType Directory -Path ".\jpg" -ErrorAction Stop
$images | ForEach-Object {
    $jpg = Join-Path $destination.FullName ($_.BaseName + ".jpg")
    if (Test-Path -LiteralPath $jpg) {
        throw "Output file already exists: $jpg"
    }
    magick.exe "$($_.FullName)[0]" -auto-orient $jpg
    if ($LASTEXITCODE -ne 0) {
        throw "HEIC conversion failed: $($_.FullName)"
    }
}
```

`Copy-Item` or changing a filename extension does **not** convert HEIC data into JPEG.

Bash with ImageMagick:

``` bash
set -e
shopt -s nullglob nocaseglob
files=(*.heic)
if (( ${#files[@]} == 0 )); then
    printf 'No HEIC files found.\n' >&2
    exit 1
fi
mkdir jpg
for file in "${files[@]}"; do
    output="jpg/${file%.*}.jpg"
    if [[ -e "$output" ]]; then
        printf 'Output file already exists: %s\n' "$output" >&2
        exit 1
    fi
    magick "${file}[0]" -auto-orient "$output"
done
```

Alternatively, libheif's decoder CLI can convert files; older releases call it `heif-convert`, newer ones `heif-dec`. Check the installed tool's help and codec support rather than assuming either executable is present.
