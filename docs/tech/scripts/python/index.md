---
date: 2023-12-22
modified: 2026-12-10
description: Python editors, pip commands, virtual environments, interpreter selection and requirements files.
tags:
- Tech
- Scripting
---

# Python

``` txt
               =========
            ===============
           =================
          ===  ==============
          ===================
                   ==========
   ========================== =======
 ============================ ========
============================= =========
============================ ==========
========================== ============
============ ==========================
========== ============================
========= =============================
 ======== ============================
  ======= ==========================
          ==========
          ===================
          ==============  ===
           =================
            ===============
               =========
```

![python_environment](https://imgs.xkcd.com/comics/python_environment.png)

## Editors

- [PyDev](https://www.pydev.org)
- [PyCharm](https://www.jetbrains.com/pycharm/)
- [Spyder](https://github.com/spyder-ide/spyder)

## Environments and pip

pip installs Python distribution packages. Use `python -m pip` so the command belongs to the same interpreter as `python`.

Create a project environment:

``` sh
python -m venv .venv
```

Activate it in Windows PowerShell:

``` powershell
.\.venv\Scripts\Activate.ps1
```

Or in Bash on Linux/macOS:

``` sh
source .venv/bin/activate
```

- Bootstrap a missing pip: `python -m ensurepip --upgrade`.
- Update pip: `python -m pip install --upgrade pip`.
- Show its version and interpreter path: `python -m pip --version`.

### Packages

- Install: `python -m pip install yourpackage`.
- List installed packages: `python -m pip list`.
- Uninstall one package: `python -m pip uninstall yourpackage`.
- Check dependency compatibility: `python -m pip check`.

Distribution and import names can differ: install `beautifulsoup4`, but import `bs4`.

### Remove All Packages

Export all installed packages and uninstall from that list. The same commands work in Bash, PowerShell and CMD:

``` sh
python -m pip freeze --all > installed-packages.txt
python -m pip uninstall -y -r installed-packages.txt
```

`--all` includes pip itself. Restore it afterward with `python -m ensurepip --upgrade` if needed. This operates on the selected interpreter's environment.

### Upgrade Packages

List outdated packages with `python -m pip list --outdated`. The `freeze` output format cannot be combined with `--outdated`; use JSON for automation.

This Python script upgrades outdated, non-editable packages using the interpreter running it:

``` py
import json
import subprocess
import sys

result = subprocess.run(
    [sys.executable, "-m", "pip", "list", "--outdated",
     "--exclude-editable", "--format=json"],
    check=True,
    stdout=subprocess.PIPE,
    text=True,
)
packages = [package["name"] for package in json.loads(result.stdout)]
if packages:
    subprocess.run(
        [sys.executable, "-m", "pip", "install", "--upgrade", *packages],
        check=True,
    )
else:
    print("No outdated packages found.")
```

Editable packages are excluded so local projects remain attached to their source directories. For project-specific upgrades, retain the constraints in its requirements file. [pipupgrade](https://github.com/achillesrasquinha/pipupgrade) is another package-upgrade tool.

## Use Multiple Python Versions

A project may need a different interpreter from your default. Install a version supported by that project from [python.org](https://www.python.org/downloads/).

On Windows, list installed runtimes with `py list` in the Python install manager, or `py --list` in the classic launcher. Select a particular installed runtime explicitly:

``` powershell
py -3.14 -m pip install --upgrade pip
py -3.14 -m pip install mkdocs mkdocs-material
py -3.14 -m mkdocs serve
```

Historical example with the classic launcher's Python 3.8 x64 selector:

``` powershell
py -3.8-64 -m pip install mkdocs mkdocs-material
py -3.8-64 -m mkdocs serve
```

Python 3.8 is deprecated/end-of-life; these commands are retained as an interpreter-selection reference, not a current dependency recommendation. See [Python version status](https://devguide.python.org/versions/). A virtual environment created with a chosen interpreter keeps using that interpreter.

## Requirements

Install project requirements: `python -m pip install -r requirements.txt`.

Example requirement syntax (the package versions are illustrative):

``` txt
###### Requirements without Version Specifiers ######
numpy
pynput
beautifulsoup4

###### Requirements with Version Specifiers ######
docopt == 0.6.2             # Version Matching. Must be version 0.6.2
keyring >= 4.2.1            # Minimum version 4.2.1
coverage != 3.6             # Version Exclusion. Anything except version 3.6
Mopidy-Dirble ~= 1.1        # Compatible release. Same as >= 1.1, == 1.*
```

Record the current environment with exact versions:

``` sh
python -m pip freeze > requirements.txt
```

For upgrades within the file's declared constraints, use `python -m pip install --upgrade -r requirements.txt`. Exact `==` pins stay pinned; change those pins explicitly when choosing newer versions.

To keep a separate, unpinned package-name list without overwriting the pinned requirements:

``` py
from importlib.metadata import distributions
from pathlib import Path

names = sorted({distribution.metadata["Name"] for distribution in distributions()})
Path("requirements-unpinned.txt").write_text(
    "\n".join(names) + "\n", encoding="utf-8"
)
```

Run `python -m pip install --upgrade -r requirements-unpinned.txt` to upgrade that list. Unlike `pip freeze`, it contains only package names, not versions or editable/local source references.

## Related Notes

- [Snippets](snippets.md)
- [Jupyter Notebooks](jupyter.md)
- [PDF creation with borb](borb.md)
