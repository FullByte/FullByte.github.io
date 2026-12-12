---
date: 2023-12-22
modified: 2024-06-07
description: A LEGO QR code linking to 0xfab1.net, with Studio files, parts lists and sizing notes.
tags:
- Making
- Art
---

# LEGO QR-Code

I created a LEGO QR code linking to [0xfab1.net](https://0xfab1.net/ "https://0xfab1.net/") with [BrickLink Studio](https://www.bricklink.com/v3/studio/download.page "https://www.bricklink.com/v3/studio/download.page").

I used [QRious](https://github.com/neocotic/qrious "https://github.com/neocotic/qrious") by [neocotic](https://neocotic.dev/ "https://neocotic.dev/") to create the QR code.

## QR Code creation

Since a QR code is square, I need a board with the same length and width.
I checked which baseplates were available and considered combining smaller baseplates if necessary.

Here are the sizes I considered, followed by the side lengths of square layouts using multiples of each size. This is not a list of guaranteed current part availability:

``` txt
14x14 → 14,28,42,56,70
16x16 → 16,32,48,64,80
24x24 → 24,48,72
32x32 → 32,64
48x48 → 48
50x50 → 50
```

The important measurement is the number of **QR modules** (the black or white cells), not the raster image's pixel width. QR versions start at 21 x 21 modules and increase by four modules per side for each version.

The initial idea was to use `https://0xfab1.net/make/lego/qr-code`, an old URL for this page. Its larger symbol did not fit my chosen single-baseplate approach, so I didn't proceed with it.

These are my historical generator notes, not general QR sizing rules. QRious's `padding` API uses **pixels**, not a percentage or a number of modules:

``` txt
7% padding:  29x29 or *2 for double width = 58x58
15% padding: 29x29 or *2 for double width = 58x58
25% padding: 33x33 or *2 for double width = 66x66
30% padding: 37x37 or *2 for double width = 74x74
```

The next attempt was something simpler and less dependent on the page's location: <https://0xfab1.net>.

My recorded results were:

``` txt
7% padding: 25x25 or *2 for double width = 50x50
15% padding: 25x25 or *2 for double width = 50x50
25% padding: 25x25 or *2 for double width = 50x50 → chosen at the time
30% padding: 29x29 or *2 for double width = 58x58
```

The resulting symbol is 25 x 25 modules. Using one 2 x 2 tile per module gives a **50 x 50 stud symbol**, which fits the historical 50 x 50 baseplate, but leaves no quiet zone on the plate.

For a new build, include the [required four-module white margin on every side](https://www.qrcode.com/en/howto/code.html). At two studs per module, the total area is **66 x 66 studs**: `(25 + 4 + 4) * 2`. Alternatively, put the 50 x 50 symbol on a clear white backing extending at least eight studs beyond each edge. The pictured original scanned, but omitting this margin is not a reliable design rule.

Keep modules square and uniform, avoid smoothing the source image, and test the exact encoded URL before ordering. The supplied QR image encodes `https://0xfab1.net` with error correction level Q.

![QR-Code for https://0xfab1.net](_qrcode0xfab1.webp)

The supplied image has 25 x 25 modules at 20 pixels per module (500 x 500 pixels); its raster dimensions are not stud dimensions.

## Bricklink Studio

I didn't find a cool way to automatically build the QR code in BrickLink Studio, so I opened the image above and rebuilt it using different flat tiles.
I used black and white for strong contrast.

![bricklink studio](_qrcodestudiobricklink.webp)

The result is:

- this [qrcode.io](_qrcode.io "qrcode.io") Studio model file
- this [QR code.xml](_QRcode.xml "QRcode.xml") part-list file

as well as this cool video:

[![bricklink studio](_qrcode.webp)](_qrcode.mp4 "download me")

## Bricklink Order

BrickLink lets you create a Wanted List from a Studio `.io` file and search for sellers based on preferences such as currency and location. This was my initial list, using larger tiles to reduce the part count:

| BLItemNo | ElementId | LdrawId | PartName               | BLColorId | LDrawColorId | ColorName | ColorCategory | Qty | Weight per piece (g) |
|----------|-----------|---------|------------------------|-----------|--------------|-----------|---------------|-----|--------|
| 3068b    | 306826    | 3068b   | Tile 2 x 2 with Groove | 11        | 0            | Black     | Solid Colors  | 38  | 0.48   |
| 69729    |           | 69729   | Tile 2 x 6             | 11        | 0            | Black     | Solid Colors  | 76  | 1.35   |
| 87079    | 4560182   | 87079   | Tile 2 x 4             | 11        | 0            | Black     | Solid Colors  | 38  | 0.90   |
| 3068b    | 306801    | 3068b   | Tile 2 x 2 with Groove | 1         | 15           | White     | Solid Colors  | 48  | 0.48   |
| 69729    |           | 69729   | Tile 2 x 6             | 1         | 15           | White     | Solid Colors  | 49  | 1.35   |
| 4186a    |           | 4186a   | Baseplate 50 x 50      | 1         | 15           | White     | Solid Colors  | 1   | 235    |
| 87079    | 4560178   | 87079   | Tile 2 x 4             | 1         | 15           | White     | Solid Colors  | 44  | 0.90   |

The downloadable XML is this initial mixed-tile inventory, not the later all-2 x 2 order. Its tile areas total 2,500 square studs, but its color split differs from the supplied QR image; check the exact image and model before reusing the parts list. Per-piece weights are in grams, as listed in the BrickLink catalogs for [3068b](https://www.bricklink.com/v2/catalog/catalogitem.page?P=3068b), [69729](https://www.bricklink.com/v2/catalog/catalogitem.page?P=69729), [87079](https://www.bricklink.com/v2/catalog/catalogitem.page?P=87079) and [4186a](https://www.bricklink.com/v2/catalog/catalogitem.page?P=4186a).

At the time, the 50 x 50 baseplate was hard to get and the larger tiles were more expensive.
Luckily I found a place to order the baseplate anyway and changed the order to 2 x 2 tiles only, which reduced my quoted price significantly (40% cheaper).

I ordered **350 black and 350 white tiles**, or **700 total**, rather than redoing the Studio model. Covering the symbol needs `(50 * 50) / 4 = 625` tiles, leaving **75 spare tiles total**, not per color. The supplied QR image contains **346 black and 279 white modules**, so that order covers this image with four black and 71 white tiles spare. It does not include an additional tiled quiet zone.

| BLItemNo | ElementId | LdrawId | PartName               | BLColorId | LDrawColorId | ColorName | ColorCategory | Qty | Weight per piece (g) |
|----------|-----------|---------|------------------------|-----------|--------------|-----------|---------------|-----|--------|
| 3068b    | 306801    | 3068b   | Tile 2 x 2 with Groove | 1         | 15           | White     | Solid Colors  | 350 | 0.48   |
| 3068b    | 306826    | 3068b   | Tile 2 x 2 with Groove | 11        | 0            | Black     | Solid Colors  | 350 | 0.48   |

## Delivery and building lego qr-code

All pieces finally arrived and putting it all together was easier and faster than expected.
I hope I didn't mess up any module - at least scanning the LEGO works ¯\_(ツ)_/¯

This is the final result :)

![QR-Code for https://0xfab1.net](_lego-qrcode-final.webp)
