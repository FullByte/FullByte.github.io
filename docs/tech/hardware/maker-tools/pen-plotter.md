---
date: 2025-05-19
modified: 2025-05-19
description: Preparing vector drawings for a pen plotter, including scale, path order and pen-up movements.
tags:
- Tech
- Hardware
---

# Pen Plotter

A pen plotter draws paths by moving a pen across a surface and lifting it between strokes. Unlike a printer, it follows vector geometry rather than filling a grid of pixels.

## Preparing a drawing

Use vector paths, for example SVG, rather than expecting a bitmap image to become pen strokes automatically. Convert text to paths if the plotter software cannot reproduce the font. Filled shapes need an explicit strategy such as outlines or hatching; a fill color alone does not define those strokes.

Set the physical page size and units before export. Remove duplicate paths and inspect the path order to reduce retracing and unnecessary pen-up travel.

## First plot

Secure the paper and establish the origin using the plotter's own setup procedure. Check the drawing bounds, then test a small shape to confirm scale, orientation, pen contact and pen lift before plotting the complete drawing.

The controller determines the supported file format and pen-lift commands. SVG, HPGL and G-code are not interchangeable, and there is no universal pen-up/pen-down G-code. No model-specific configuration is recorded here yet.
