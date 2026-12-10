---
date: 2023-12-22
modified: 2023-12-22
description: QR-aware Stable Diffusion experiments that blend a QR pattern into an image
tags:
- Tech
- Art
---

# Stable Diffusion

QR-aware Stable Diffusion workflows use a QR code as a conditioning image and a text prompt to guide the artwork. A specialized ControlNet model helps preserve the QR structure while blending it into the picture.

## Workflow

1. Generate a QR code for the intended URL.
2. Use it as the conditioning image for a compatible QR-aware ControlNet model.
3. Generate the artwork, then scan the result and check the decoded URL.
4. Adjust the conditioning strength and regenerate as needed. Stronger QR guidance generally favors readability; weaker guidance allows more visual freedom.

[QR Code Monster](https://huggingface.co/monster-labs/control_v1p_sd15_qrcode_monster) is an example built for **Stable Diffusion 1.5**. Its model card describes the conditioning image and guidance settings; use a matching base model rather than assuming compatibility with other Stable Diffusion architectures.

## Examples

Here are some examples :)

A local jsQR check did not decode either example; I have kept the images as visual experiments.

![Stable Diffusion 0xfab1.net example](_sd-0xfab1.net-example1.webp)

![Stable Diffusion 0xfab1.net example](_sd-0xfab1.net-example2.webp)
