---
date: 2023-12-28
modified: 2026-12-10
description: Create a single-page PDF with the borb 3.x Python API.
tags:
- Tech
- Scripting
---

# borb

[borb](https://github.com/jorisschellekens/borb) is a Python library for reading, creating and manipulating PDF files.

## Install

This example uses the **3.x API**:

``` sh
python -m pip install "borb>=3,<4"
```

## Create a PDF

``` py
from pathlib import Path
from borb.pdf import Document, Page, SingleColumnLayout, Paragraph, PDF

pdf = Document()
page = Page()
pdf.append_page(page)

layout = SingleColumnLayout(page)
layout.append_layout_element(Paragraph("Hello World!"))

PDF.write(what=pdf, where_to=Path("output.pdf"))
```

The result is a one-page `output.pdf` in the current working directory. `SingleColumnLayout` positions the paragraph on the page; `PDF.write` serializes the document. Earlier borb examples using deep `canvas.layout` imports, `layout.add` and `PDF.dumps` target an older API and should not be mixed with this one.
