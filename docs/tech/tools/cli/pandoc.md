---
date: 2023-12-22
modified: 2023-12-22
description: Pandoc batch conversions, slideshows and DOCX-to-EPUB/Markdown workflows.
tags:
- Tech
- Tools
---

# Pandoc

| What          | Where                 |
|---------------|-----------------------|
| Official Page | <https://pandoc.org/> |
| Source        | <https://github.com/jgm/pandoc> |
| Download      | <https://pandoc.org/installing.html> |
| Documentation | <https://pandoc.org/MANUAL.html> |

Additional tools:

- [MiKTeX](https://miktex.org/) or [TeX Live](https://www.tug.org/texlive/) for PDF conversion via LaTeX. Pandoc does not bundle a PDF engine; other engines are available with `--pdf-engine`.

Conversion preserves document structure where possible, not exact Word formatting. Check the output, embedded media and links.

## Markdown

Save this as a Windows **`.bat` file** and pass quoted Markdown filenames as arguments, e.g. `convert.bat "first document.md" "second.md"`. It writes both format-grouped and document-grouped copies under a **new** `output` directory, refusing existing output directories or duplicate document basenames.

``` bat
@echo off
setlocal DisableDelayedExpansion
if "%~1"=="" (
    echo Usage: convert.bat "document.md" ["another.md"] 1>&2
    exit /b 1
)
set "formats=docx html rst odt rtf epub pdf"
mkdir output || exit /b 1
for %%F in (%*) do (
    mkdir "output\%%~nF" || exit /b 1
    for %%E in (%formats%) do (
        if not exist "output\_%%E" mkdir "output\_%%E"
        pandoc --standalone --embed-resources --resource-path="%%~dpF;." "%%~fF" -o "output\_%%E\%%~nF.%%E" || exit /b 1
        copy /b "output\_%%E\%%~nF.%%E" "output\%%~nF\%%~nF.%%E" >nul || exit /b 1
    )
    if not exist "output\_md" mkdir "output\_md"
    copy /b "%%~fF" "output\_md\" >nul || exit /b 1
    copy /b "%%~fF" "output\%%~nF\" >nul || exit /b 1
)
```

The default list includes PDF, so install/configure a PDF engine first or remove `pdf` from `formats`. A failed conversion stops the batch; successful earlier files remain. `%%F` is batch syntax, not the `%F` syntax for an interactive CMD loop.

HTML resources are embedded; DOCX/EPUB also package their media. Source Markdown and formats such as RST still need referenced assets alongside them. Process trusted inputs: embedding resources can fetch referenced remote URLs.

### Slideshow

Slideshow using reveal.js:

``` sh
pandoc -s -t revealjs slides.md -o slides.html
```

Slideshow using Slidy:

``` sh
pandoc -s -t slidy slides.md -o slides.html
```

Slide boundaries depend on headings (or `--slide-level`) and horizontal rules. These HTML files reference slideshow JavaScript/CSS; provide those resources locally for offline use or use the generated CDN links. They are not automatically self-contained.

## Docx

You can export a source such as Google Docs as a **DOCX** file.

For an EPUB, convert directly. EPUB is a ZIP-based **book format** with a package manifest, navigation and XHTML/media; it is not simply an interchangeable static website:

``` bash
set -e
FILE="title.docx"
pandoc -s "$FILE" -t epub3 --split-level=2 -o all.epub
mkdir epub-unpacked
python -m zipfile -e all.epub epub-unpacked
```

`--split-level` is the current name; `--epub-chapter-level` is an older alias in some versions. Keep `all.epub` and open it with an EPUB reader. For inspecting the extracted content, locate its actual navigation/package files; layout and filenames can vary.

For MkDocs, convert DOCX **directly to Markdown** instead of copying XHTML chapters into `docs`. In an activated Python environment with MkDocs installed, run from the directory containing `title.docx`:

``` bash
set -e
SOURCE_DOCX="$(pwd)/title.docx"
python -m mkdocs new my-project
cd my-project/docs
pandoc "$SOURCE_DOCX" -t gfm --wrap=none --extract-media=. -o index.md
cd ..
python -m mkdocs build
```

Running Pandoc **inside `docs`** keeps extracted `./media/...` references relative to the generated Markdown page. Review headings, tables, media paths and other links; add a theme/navigation to `mkdocs.yml` as desired.

If an existing conversion contains unwanted Pandoc attributes/div markers, review before removing them: IDs may be link targets and divs may carry meaning. These optional GNU/BSD sed examples create distinct backups:

- Remove trailing ID attributes: `sed -i.ids.bak -E 's/[[:space:]]*\{#[^}]+\}[[:space:]]*$//' docs/*.md`
- Remove fenced-div delimiter lines: `sed -i.divs.bak '/^[[:space:]]*:::/d' docs/*.md`
