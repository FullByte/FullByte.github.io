---
date: 2023-12-22
modified: 2026-12-12
description: Run trusted Python scripts with Blender from PowerShell.
tags:
- Tech
- Tools
---

# Blender

| What     | Where                                        |
|----------|----------------------------------------------|
| Download | <https://www.blender.org/download/>          |
| Docs     | <https://docs.blender.org/manual/en/latest/> |
| Windows  | `choco install blender`                      |
| Ubuntu   | `sudo apt -y install blender`                |

## Python

Run a trusted `test.py` from the current directory using Blender's bundled Python, not your system Python. Set `$blender` to your installed executable:

``` pwsh
$ErrorActionPreference = 'Stop'
$blender = 'C:\path\to\blender.exe'
$script = (Resolve-Path -LiteralPath '.\test.py' -ErrorAction Stop).Path
& $blender --background --factory-startup --disable-autoexec --python-exit-code 1 --python $script
if ($LASTEXITCODE -ne 0) {
    throw "Blender failed with exit code $LASTEXITCODE."
}
```

PowerShell paths use single backslashes; `&` invokes the executable even when its path contains spaces. Resolving the script first avoids accidentally looking for it in Blender's installation directory.

`--background` runs without the UI; omit it for interactive scripts. `--factory-startup` skips the saved startup file, while `--disable-autoexec` disables automatic Python execution from loaded files. Neither makes the explicitly supplied script safe: `--python` still executes it with your account's permissions.

Arguments are processed in order, so `--python-exit-code` must precede `--python` to report an uncaught script exception. See the [command-line reference](https://docs.blender.org/manual/en/latest/advanced/command_line/arguments.html).
