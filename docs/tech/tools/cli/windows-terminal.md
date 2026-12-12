---
date: 2023-12-22
modified: 2023-12-22
description: Open Windows Terminal panes and configure a modern Oh My Posh prompt and Nerd Font.
tags:
- Tech
- Tools
---

# Windows Terminal

| What  | Where                                                                                         |
|-------|-----------------------------------------------------------------------------------------------|
| Store | <https://apps.microsoft.com/detail/9N0DX20HK701>                                               |
| Docs  | <https://learn.microsoft.com/windows/terminal/>                                               |

## Tips

Open a new window with PowerShell, Command Prompt, and WSL panes from PowerShell. Profile names must match **Settings > Profiles**; PowerShell 7 and the selected WSL distribution must already be installed. Adjust these names to your setup:

``` ps1
wt.exe -w new new-tab -p "PowerShell" `; split-pane -p "Command Prompt" `; split-pane -H wsl.exe -d Ubuntu
```

The backticks escape semicolons for PowerShell so Terminal receives the command separators. In CMD, use plain semicolons instead. `-w new` avoids depending on the configured window-reuse behavior. See the [CLI reference](https://learn.microsoft.com/windows/terminal/command-line-arguments).

## Customized command prompt

Install the current [Oh My Posh executable](https://ohmyposh.dev/docs/installation/windows), not the deprecated PowerShell module:

``` ps1
winget install --id JanDeDobbeleer.OhMyPosh --exact --source winget --interactive
```

Open a new PowerShell so its PATH includes the executable. Browse the [theme gallery](https://ohmyposh.dev/docs/themes) and export a theme, such as `paradox`, to a new local configuration (back up any existing custom theme before re-exporting). This initial export requires internet access; using a local file avoids downloading the theme at every shell start:

``` ps1
$themeDirectory = Join-Path $HOME '.config\oh-my-posh'
New-Item -ItemType Directory -Path $themeDirectory -Force | Out-Null
$theme = Join-Path $themeDirectory 'paradox.omp.json'
oh-my-posh config export --config paradox --output $theme
if ($LASTEXITCODE -ne 0) { throw 'Oh My Posh theme export failed.' }
```

If this doesn't look good install a font that works e.g. [NerdFonts](https://www.nerdfonts.com/).

Edit `$PROFILE` for the PowerShell version you actually use. Create it only if missing, preserving any existing content:

``` ps1
New-Item -ItemType Directory -Path (Split-Path -Parent $PROFILE) -Force | Out-Null
if (-not (Test-Path -LiteralPath $PROFILE)) {
    New-Item -ItemType File -Path $PROFILE | Out-Null
}
notepad $PROFILE
```

Add this initialization **once**, replacing old `Import-Module oh-my-posh` / `Set-PoshPrompt` lines:

``` ps1
$theme = Join-Path $HOME '.config\oh-my-posh\paradox.omp.json'
if (-not (Test-Path -LiteralPath $theme -PathType Leaf)) {
    throw "Oh My Posh theme not found: $theme"
}
Get-Command oh-my-posh -ErrorAction Stop | Out-Null
$promptInit = oh-my-posh init pwsh --config $theme
if ($LASTEXITCODE -ne 0) { throw 'Oh My Posh initialization failed.' }
$promptInit | Invoke-Expression
```

Open a new shell or reload with `. $PROFILE`. `posh-git` is optional, not an Oh My Posh dependency; if wanted, install it with `Install-Module posh-git -Scope CurrentUser` and add `Import-Module posh-git` to the profile. Follow your organization's script-signing/execution-policy requirements rather than bypassing them globally. WSL shells require their own Linux Oh My Posh installation and shell initialization.

## settings.json

Merge a `font` object into `profiles.defaults` in your existing settings; do not replace the whole file. For an installed font whose family name is `MesloLGM Nerd Font`, the structure is:

```json
{
  "profiles": {
    "defaults": {
      "font": {
        "face": "MesloLGM Nerd Font"
      }
    }
  }
}
```

Use the actual installed font family name. Modern Terminal uses `font.face`; `fontFace` is the older pre-1.10 setting. Per-profile settings can override these defaults.
