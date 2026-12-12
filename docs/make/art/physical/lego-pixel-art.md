---
date: 2024-04-30
modified: 2024-04-30
description: Comparing Legofy previews at different brick-grid sizes for a LEGO mosaic.
tags:
- Making
- Art
---

# LEGO Pixel-Art

## Creating Pixel Art

[Legofy](https://github.com/JuanPotato/Legofy) makes images look as if they are made out of 1x1 LEGO blocks.

For this image, I preferred dithering at 128 bricks and above. That is a visual preference, not a general threshold.

These are **legacy examples**: the published Legofy 1.0.0 release uses `Image.ANTIALIAS`, which was [removed in Pillow 10](https://pillow.readthedocs.io/en/stable/deprecations.html#constants). It fails with current Pillow. A legacy reproduction setup is Python 3.11 with Pillow 9.5.0 in a separate virtual environment; do not downgrade this website's environment.

In that separate environment, install:

```sh
python -m pip install "legofy==1.0.0" "Pillow==9.5.0"
```

Provide your own source image as `0xfab1.png` (the original input is not included here). I tried the following four options:

``` sh
legofy --size 32 --no-dither --palette all 0xfab1.png 0xfab1_lego32.png
legofy --size 64 --no-dither --palette all 0xfab1.png 0xfab1_lego64.png
legofy --size 128 --dither --palette all 0xfab1.png 0xfab1_lego128.png
legofy --size 256 --dither --palette all 0xfab1.png 0xfab1_lego256.png
```

`--size` limits the number of bricks on the longest side, not the output image's pixel dimensions. It preserves the source aspect ratio and does not enlarge an already smaller input.

`--palette all` includes transparent and effects colors as well as solid colors. For a physical mosaic, consider `--palette solid` and check availability of each color in the desired part. Legofy creates an image preview, not a BrickLink shopping list or a Studio model.

This gets big and expensive quickly, so let's check when the chosen picture looks good enough. For square grids, the following sizes correspond to 1,024, 4,096, 16,384 and 65,536 one-stud pieces respectively.

32 x 32 brick grid
![0xfab1_lego](_0xfab1_lego32.webp)

64 x 64 brick grid
![0xfab1_lego](_0xfab1_lego64.webp)

128 x 128 brick grid
![0xfab1_lego](_0xfab1_lego128.webp)

256 x 256 brick grid
![0xfab1_lego](_0xfab1_lego256.webp)
