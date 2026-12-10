---
date: 2023-12-22
modified: 2025-03-25
description: ANSI terminal art, CP437 conversion, editors, and animated examples.
tags:
- Tech
- Art
---

# ANSI

ANSI art combines text with terminal escape sequences for colors and cursor positioning. Historical PC/BBS files commonly use the CP437 character set; ANSI escape sequences themselves do not specify an encoding. Modern artwork can use Unicode instead.

The shaded portrait below uses Unicode block characters. The code block preserves its layout but does not interpret ANSI escape sequences.

``` txt
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░░▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░░░░▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓  ░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓     ░░░░▒▒▒▒▒▒▒▒▒▒▒▒░▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓      ░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒░▒▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓      ░░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓        ░░▒▒▒▒▒▒▒▒▒▒▒▒▒░▒▒▒▒▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ ░       ░░░▒▒▒▒▒▒▒▒▒▒▒▒ ░░░▒▒▒▒▒▓▒▒▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓   ░       ░░░▒▒▒▒▒▒▒▒▒▒▒     ░░░░░░░░░░░▒▒▒▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░░░░░▒░░░░▒░░▒      ░░░▒▒▒▒▒▒▒▒▒░▒ ▒▒▒▒   ░░░░░░▒▒▒▒▒▒░▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓  ░░░░░▒▒░░░ ░▒▒▒   ░░░░▒▒▒▒▒▒▒░  ░▒▒▒░░░░░▒▒  ░░░▒▒▒▒▒▒▒▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓   ░░░░░▒▒░░ ░░░░░░░▒░░▒▒▒▒▒▒░   ▒▒░░░▒▒▒░░░▒▒▒▒░░░▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓    ░░░░░░▒  ░░░░░▒▒▒░░  ░░     ▒░░░░░░▒▒▒▒░▒▒▒▒▒▒ ░░▒▒▒▒▒▒░▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓ ▒▒░   ░░░░░    ░░░░░▒▒▒▒░░░░      ░░░░░░░▒▒▒▒▒░▒▒▒▒▒▒░░░▒▒▒▒▒▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓   ░▒▒░▒▒▒▒▒    ░░░░░▒▒▒▒▒░░░     ░░░░░░▒▒▒▒▒▒▒░░▒▒▒▒▒░ ░░░░░░▓ ▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓     ░░░▒▒▒░    ░░░░░▒▒▒▒▒░░░░     ▒▒▒▒▒▒▒▒▒░░░░░▒▒▒▒▒▒      ░░▒▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓            ░░░░▒▒▒▒▒▒▒▒░░░░ ░     ░░░▒▒▒░░░░░░   ░   ░░▒▒▒▒▒▒▒▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓                      ░░░░░░░░░░░░▒▒▒▒░░░░░░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓                       ░░░░░░░░░░░░░░░░░░░░░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓                      ░░░░░░░░░░░▒░░░░░░░░░░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓                     ░░░░░░░░░░░░░░░░░░░░░░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓                    ░░░░░░░░░░░▒░░░░░░░░░░░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓                  ░░░░░░░░░░░▒▒░░░░░░░░░░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒ ▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓░               ░░░░░░░░░░░░▒░░░░░░░░░░░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓              ░░░░░░░░░░░░░░░░░░░░░░░░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ ░          ░░░░░░░░░░░░▒░░░░░░░░░░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░░░░░░░░░░░░░░░░░░░░░▒▒▒░░░░░░░░░░░▒▒▒▒▒▒▒▒▒▒▒▒▒░▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▒░░░░░░░░░░░░░░░░░▒▒▒░░░░░░░░░░░░░░░░░░▒▒▒▒ ░ ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░░░░░░░░░░░░░░░░▒▒░░░░░░░░░░░░░░░░░░░░  ▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░░░░░░░░░░░░▒▒░░░░░░░░░░░░░░░░░░░░▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ ▓░░░░░░░░░░▒▒░░░░░░░░░░░░░░░░░░ ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░░░░▒▒▓▓▒▒▒░░░▒▒░░░░░░░░░░░░░░▒▒▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ ▒▒░░░░░░░░▒▒▒▒▓▒▒▒▒▒▒▒▒▒░░▒▒▒▒▒░░░▒▒▒░▓▓▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓
```

## Viewing ANSI files

For a CP437-encoded file, convert the text to UTF-8 before displaying it in a UTF-8 terminal. These examples use `iconv` for conversion and `pv` to limit the output rate:

```sh
iconv -f CP437 -t UTF-8 ansi1.ans | pv --quiet --rate-limit 7000
printf '\033[0m'
```

For a remote file, use a direct download URL rather than the archive's HTML preview page. This example is RaD Man's *ANSi Love*:

```sh
curl --fail --location 'https://16colo.rs/pack/blocktronics_blockalypse/raw/rad-LOVE.ANS' \
  | iconv -f CP437 -t UTF-8 \
  | pv --quiet --rate-limit 7000
printf '\033[0m'
```

`pv` limits bytes per second; it does not reconstruct an animation's original frame timing. For an already UTF-8 file, omit the CP437 conversion. An 80-column terminal suits much historical PC artwork, but use the width intended by the artist.

## Textual Paint

[Textual Paint](https://github.com/1j01/textual-paint) is an MS Paint-inspired terminal editor that can open and save ANSI art as well as raster images. Its documented Python support is currently 3.10-3.12. With Python 3.12 and `pipx` installed:

```sh
pipx install --python python3.12 textual-paint
textual-paint
```

## sed Super Mario

[sed Super Mario](https://github.com/chebykinn/sedmario) is the NES Super Mario Bros level 1 written in pure sed.

![sed-mario](_sed-mario.webp)

Run the repository's `mario.sh` wrapper. Use the left/right arrows to move and the up arrow or Space to jump.

## taoup

[taoup](https://github.com/globalcitizen/taoup) provides Ruby-powered, ANSI-colored fortunes.

## Links

**Art:**

- <http://ansiart.com/>
- <http://blocktronics.org/>
- <https://www.ansilove.org/>
- <https://16colo.rs/>
- <http://www.pharcyde.org/>
- <https://www.deviantart.com/search?q=ansi%20ascii>
- <https://www.ice.org/>
- <https://defacto2.net/>
- <http://codelobe.com/>

**Tools:**

- <https://github.com/ansilove/BlockZone>
- <https://github.com/ansilove/ansilove>
- <https://github.com/bengarrett/RetroTxt>
- <https://github.com/adoxa/ansicon>
- <https://github.com/peteri/Ansi-Cat>

**Online editor:**

- <https://glyphdrawing.club/>
