---
date: 2023-12-22
modified: 2023-12-22
description: Make images smaller using best-in-class codecs, right in the browser.
tags:
- Tech
- Tools
---

# Squoosh

Squoosh compresses/converts images in the browser. Image processing is local, though the web application can load network resources and collect analytics; local processing is not a promise of zero network traffic.

| What          | Where                                         |
|---------------|-----------------------------------------------|
| Official Page | <https://squoosh.app/>                        |
| Source        | <https://github.com/GoogleChromeLabs/squoosh> |
| Browser       | Use the website or its installable web app |
| Historical CLI | `@squoosh/cli` 0.7.3; no longer maintained |

The upstream project removed/deprecated **CLI and libsquoosh**, not the supported web app. The old npm CLI declares Node 12/14/16 compatibility; those runtimes are end-of-life, and the CLI should not be assumed to work on current Node releases. Do not install an obsolete Node runtime just for these examples. For maintained command-line workflows, see [ImageMagick](image-magick.md).

The examples below document the **legacy CLI**, for an existing compatible environment. They use Bash/Git Bash quoting and explicit options, not guaranteed current browser defaults. Use a fresh output directory and review results; avoid broad `./*` inputs that can include unrelated files or the output directory.

## JPEG Example

Simple example to encode a JPEG (the input may be PNG):

``` sh
squoosh-cli --mozjpeg '{"quality":50}' image.png -d output
```

Encode a JPEG with explicit historical settings:

``` sh
squoosh-cli --mozjpeg \
'{
   "quality":75,
   "baseline":false,
   "arithmetic":false,
   "progressive":true,
   "optimize_coding":true,
   "smoothing":0,
   "color_space":3,
   "quant_table":3,
   "trellis_multipass":false,
   "trellis_opt_zero":false,
   "trellis_opt_table":false,
   "trellis_loops":1,
   "auto_subsample":true,
   "chroma_subsample":2,
   "separate_chroma_quality":false,
   "chroma_quality":75
}' \
./image.jpg -d output
```

## PNG Example

Simple example to optimize a PNG:

``` sh
squoosh-cli --oxipng '{"level":2}' image.png -d output
```

## WEBP Example

Encode WebP with explicit historical settings:

``` sh
squoosh-cli --webp \
'{
    "quality": 75,
    "target_size": 0,
    "target_PSNR": 0,
    "method": 4,
    "sns_strength": 50,
    "filter_strength": 60,
    "filter_sharpness": 0,
    "filter_type": 1,
    "partitions": 0,
    "segments": 4,
    "pass": 1,
    "show_compressed": 0,
    "preprocessing": 0,
    "autofilter": 0,
    "partition_limit": 0,
    "alpha_compression": 1,
    "alpha_filtering": 1,
    "alpha_quality": 100,
    "lossless": 0,
    "exact": 0,
    "image_hint": 0,
    "emulate_jpeg_size": 0,
    "thread_level": 0,
    "low_memory": 0,
    "near_lossless": 100,
    "use_delta_palette": 0,
    "use_sharp_yuv": 0
    }' \
./image.jpg -d output
```
