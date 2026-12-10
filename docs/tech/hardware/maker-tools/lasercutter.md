---
date: 2023-12-22
modified: 2024-07-12
description: Laser cutter reference settings for Epilog Zing and Trotec Speedy 360, plus local Boxes.py setup.
tags:
- Tech
- Hardware
---

# Laser cutter

My work environment:

![LaserCutter](_LaserCutter.webp)

Some example results:

![LaserCutterResults](_LaserCutterResults.webp)

## Epilog Zing (40 W)

The [Epilog Zing](https://www.epiloglaser.de/) in these notes uses a 40 W CO2 laser. The recorded 609 × 304 mm work area corresponds to the Zing 24 format; “6030” and “6040” are not the model names to use when selecting its driver or manual.

Recorded work area: 609 × 304 mm. Maximum material height is configuration-dependent; 197 mm refers to the Zing 24's maximum clearance, not the machine's external dimensions.

With the cutting table installed, my notes list approximately 130 mm usable height. Check the installed table and focus arrangement rather than assuming the full clearance is available for cutting.

The tables below preserve settings from specific jobs, not universal material presets. Material composition, focus, thickness and machine condition affect the result. Record those details with each test. Epilog's **frequency** setting belongs to vector processing; raster engraving uses a separate **DPI resolution**.

### 3mm HDF

| Variable | Engrave (Raster) | Cut (Vektor) |
|----------|------------------|--------------|
| Speed    | 58%              | 50%          |
| Power    | 50%              | 100%         |
| Resolution | 500 DPI        | —            |
| Frequency | —              | 2500 Hz      |

[Example EpilogZing Printer Settings](_epilog-zing-printer-settings.webp)

### 4mm fleece

([example cut](_fleece_example_cut.webp))

| Variable | Engrave (Raster) | Cut (Vektor) |
|----------|------------------|--------------|
| Speed    | 100%             | 100%         |
| Power    | 36%              | 62%          |
| Frequency | —              | 5000 Hz      |

Raster resolution and the fleece's fiber composition were not recorded; “fleece” alone is not a material specification.

### Paper

| Variable | Cut thin paper | Cut thick paper |
|----------|----------------|-----------------|
| Speed    | 30%            | 100%            |
| Power    | 6%             | 25%             |
| Freq     | 2500 Hz        | 2500 Hz         |

### Coated or anodized metal

This is a raster-marking example, not a recipe for cutting bare metal. A CO2 laser can mark suitable coatings or anodizing; bare-metal marking may require a compatible marking compound. The exact surface treatment used in this recorded job is not documented.

| Variable | Engrave |
|----------|---------|
| Speed    | 24%     |
| Power    | 100%    |
| Resolution | 500 DPI |

Change "Rastermuster" to "Stucki"!

[Example EpilogZing Printer Settings](_epilog-zing-printer-settings-alu-engrave.webp)

## Trotec Speedy 360

[Trotec Speedy 360](https://www.troteclaser.com)

Recorded MDF cutting jobs. Laser wattage, focus and the velocity unit were not recorded, so these settings are incomplete and cannot be transferred directly to another machine.

| Variable | Cut 4mm MDF | Cut 5mm MDF |
|----------|-------------|-------------|
| Power    | 80,00       | 100         |
| Velocity (unit not recorded) | 1 | 3 |
| PPI/Hz   | 1000        | 1000        |
| Runs     | 3           | 2           |

## Tools

### Boxes.py

[Boxes.py](https://github.com/florianfesti/boxes) offers an [online generator](https://boxes.hackerspace-bamberg.de/) and Inkscape extensions for parametrized boxes. Set the measured material thickness and calibrate the `burn` compensation with a joint test before generating the complete design.

For local use, install Python and Git first. The current project's [package metadata](https://github.com/florianfesti/boxes/blob/master/pyproject.toml) requires Python **3.11 or newer**. Install from the checkout with `pip install .`, which reads its dependencies, instead of assuming an old `requirements.txt` is present.

From the parent directory where you want to create a new `boxes` checkout, run the following in PowerShell. It uses a private virtual environment and keeps server output visible:

``` ps1
$ErrorActionPreference = "Stop"
git clone https://github.com/florianfesti/boxes.git boxes
if ($LASTEXITCODE -ne 0) { throw "Boxes.py clone failed." }
Set-Location -LiteralPath .\boxes
python -m venv .venv
if ($LASTEXITCODE -ne 0) { throw "Virtual environment creation failed." }
& .\.venv\Scripts\python.exe -m pip install .
if ($LASTEXITCODE -ne 0) { throw "Boxes.py installation failed." }
& .\.venv\Scripts\python.exe -m boxes.scripts.boxesserver --host 127.0.0.1 --port 8000
if ($LASTEXITCODE -ne 0) { throw "Boxes.py server failed." }
```

Open <http://127.0.0.1:8000> in another window after the server reports that it is serving. Stop it with Ctrl+C. The module invocation also avoids relying on the repository's `scripts/boxesserver` symbolic link, which may be checked out as a plain text file on Windows.

For an existing installation, start it from the `boxes` checkout:

Windows

``` ps1
& .\.venv\Scripts\python.exe -m boxes.scripts.boxesserver --host 127.0.0.1 --port 8000
```

Linux installation from a new checkout (Python 3.11+ and its `venv` support must be installed):

``` sh
git clone https://github.com/florianfesti/boxes.git boxes &&
cd boxes &&
python3 -m venv .venv &&
.venv/bin/python -m pip install . &&
.venv/bin/python -m boxes.scripts.boxesserver --host 127.0.0.1 --port 8000
```

SVG output does not need a format-conversion helper. Some other formats, including DXF and G-code, require `pstoedit`; consult the [installation documentation](https://florianfesti.github.io/boxes/html/install.html) for its platform-specific setup. Inkscape extensions need separate installation.

## Project Ideas

Further resources and links to templates and ideas:

Everything

- Instructables <https://www.instructables.com/>
- Make <https://make.co/>
- Pinterest <https://www.pinterest.de/>
- Hackster <https://www.hackster.io/projects?ref=topnav>

Laser cutter & CNC

- Laser Templates <https://laser-templates.com/>
- Templatemaker <https://www.templatemaker.nl>
- <https://www.dxf-downloads.de/>
- <https://dxf-downloads.com>
- <https://de.makercase.com/>
- <http://jeromeleary.com/laser/>
- maze generator <http://www.mazegenerator.net/>
- Create Puzzle <https://draradech.github.io/jigsaw/index.html>
