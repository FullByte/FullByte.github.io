---
date: 2023-12-22
modified: 2023-12-22
description: XOR the original CryptoHack PNG images pixel by pixel to reveal the flag.
tags:
- Tech
- Security
---

# Lemur XOR

The [Lemur XOR](https://cryptohack.org/challenges/general/) challenge uses the same mask for two images. XORing their **decoded RGB pixel bytes** cancels that mask. XORing compressed PNG file bytes is not equivalent.

Download the original [flag PNG](https://cryptohack.org/static/challenges/flag_7ae18c704272532658c10b5faad06d74.png) and [lemur PNG](https://cryptohack.org/static/challenges/lemur_ed66878c338e662d3473f0d98eedbd0d.png), and save them beside the script using the `_`-prefixed filenames below. These originals are both 582 by 327 pixels. The WebP previews on this page are lossy and must not replace the originals for this calculation.

Install Pillow with `python -m pip install Pillow`, then save and run this script:

``` python
from pathlib import Path

from PIL import Image

directory = Path(__file__).resolve().parent
with Image.open(directory / "_flag_7ae18c704272532658c10b5faad06d74.png") as flag_image:
    flag = flag_image.convert("RGB")
with Image.open(directory / "_lemur_ed66878c338e662d3473f0d98eedbd0d.png") as lemur_image:
    lemur = lemur_image.convert("RGB")

if flag.size != lemur.size:
    raise ValueError(f"Image dimensions differ: {flag.size} != {lemur.size}")

pixels = bytes(left ^ right for left, right in zip(flag.tobytes(), lemur.tobytes()))
result = Image.frombytes("RGB", flag.size, pixels)
output = directory / "result.png"
result.save(output)
print(f"View {output} for the result.")
```

WebP previews of the inputs and result:

|Flag|Lemur|Result|
|--|--|---|
|![Flag](_flag_7ae18c704272532658c10b5faad06d74.webp)|![Lemur](_lemur_ed66878c338e662d3473f0d98eedbd0d.webp)|![result](_result.webp)|
