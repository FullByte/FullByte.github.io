---
date: 2023-12-22
modified: 2023-12-22
description: Plan a dice mosaic, generate a preview from six dice faces and assemble it in a frame.
tags:
- Making
- Art
---

# Dice Mosaic

Creating a picture from the visible faces of ordinary six-sided dice.

## Preparation

- Choose a picture and convert it to grayscale.
- Increase local contrast if necessary.
- Crop it to the desired aspect ratio and choose the number of dice columns and rows. Fewer cells require fewer dice, but preserve less detail.

The dice count is **columns multiplied by rows**. For example, 40 columns and 30 rows require **1,200 dice**. With 10 mm dice, the face area is **400 x 300 mm**, before allowing for the frame and any gaps. Measure the actual dice before building the frame.

## Choose a tool

We need to translate the chosen picture into a dice mosaic.

**Option 1:** Using Metapixel

Prepare six separate PNG images, one for each face value from 1 to 6, and place them in a dedicated source directory. Use the same background and pip colors as the dice you will buy. The strip below illustrates the faces; it is not a six-image library by itself.

On Ubuntu, install Metapixel (from the `universe` repository) and create the library directory before preparing the images. Replace the example paths with your own:

```sh
sudo apt install metapixel
mkdir -p "library directory"
metapixel-prepare --width=15 --height=15 --recurse "dice directory" "library directory"
metapixel --library="library directory" --width=15 --height=15 --scale=1 --search=local --distance=0 --metric=wavelet --cheat=0 --out="face-map.mxt" --metapixel "input.png" "preview.png"
```

Here, `15` is the tile size in **pixels**, not the physical dice size or the dice count. For the 40 x 30 grid above, resize the input to **600 x 450 pixels** first. Metapixel rounds dimensions up to whole tiles when they are not exact multiples.

`--search=local --distance=0` allows face images to be reused, including next to each other. `--cheat=0` prevents an overlay of the original picture that real dice could not reproduce. Check any default libraries in `~/.metapixelrc` if non-dice images appear in the preview.

`--out` records tile filenames and grid positions in a Metapixel protocol file, not a ready-to-print numeric grid. Naming the source faces `1.png` through `6.png` makes their values identifiable. For a text assembly map, consider DiceMapGenerator below.

See the [Metapixel documentation](https://github.com/schani/metapixel/tree/v1.0#readme) and [Ubuntu guide](https://wiki.ubuntuusers.de/Metapixel/).

![dice faces](_dice.webp)

**Option 2:** Using a dedicated dice converter

- [DiceMapGenerator](https://github.com/DarkTussin/DiceMapGenerator) (originally linked under DarkTussin; now hosted under TyraelElDruin) outputs an image preview and a text map of dice orientations.
- [DiceConverter by almaan](https://github.com/almaan/diceconverter) generates a preview using default or custom face templates, including different orientations. Follow its repository's setup instructions.

## Creating the Image with Dice {#creating-the-image-with-dices}

Buy small, inexpensive dice of consistent size and appearance, and check the preview before buying the full quantity. Lay out the picture row by row, checking face values and orientation before framing it.

You can glue the dice in place, but correcting mistakes becomes difficult. I built my own frame and used a Plexiglas front to keep the dice in place.

![My Dice Mosaic](_dicemosaic.webp)
