---
date: 2023-12-22
modified: 2023-12-22
description: Pixel-art portraits embedded in QR codes using error correction
tags:
- Tech
- Art
---

# Pixel

QR codes use [Reed-Solomon error correction](https://en.wikipedia.org/wiki/Reed%E2%80%93Solomon_error_correction) to recover damaged data. This allows some data modules to be changed to make an image.

The correction levels **L, M, Q, and H** can restore approximately **7%, 15%, 25%, and 30%** of the total codewords, respectively. These percentages refer to codewords, not a percentage of pixels that can be painted over anywhere. See [DENSO WAVE's explanation](https://www.qrcode.com/en/about/error_correction.html).

Keep the three large finder patterns recognizable and retain the [four-module quiet zone](https://www.qrcode.com/en/howto/code.html). Check the finished image with a QR reader at its intended display or print size.

The following is an example with my face as pixel art embedded into a QR code for this website. (I know, could be any face, lol)

![Pixel-art portrait embedded in a QR code](_me_on-a-qrcode.webp)

The portrait code decodes to `0xfab1.net#...`, followed by a long numeric fragment. The stored text has no `https://` scheme.

Here is another QR code with the avatar I use:

![0xfab1 avatar embedded in a QR code](_0xfab1-qrcode.webp)

This one decodes to `https://0xfab1.net`.
