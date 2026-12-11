---
date: 2023-12-22
modified: 2023-12-22
tags:
- Tech
- Tools
---

# gallery-dl

`gallery-dl` downloads image galleries and collections from supported sites. Active development has moved to Codeberg; the original GitHub repository remains a reference.

| What   | Where                                |
|--------|--------------------------------------|
| Source | <https://github.com/mikf/gallery-dl> |
| Current source | <https://codeberg.org/mikf/gallery-dl> |
| Documentation | <https://gdl-org.github.io/docs/> |

## Install and inspect

Install into a dedicated Python environment, or use an upstream standalone executable:

``` sh
python -m pip install --upgrade gallery-dl
gallery-dl --version
gallery-dl --help
gallery-dl --list-extractors
```

On Windows, `py` can replace `python`. Site support changes over time, so consult the current extractor list rather than assuming any gallery URL works.

## Download

Replace `GALLERY_URL` with a supported URL you are authorized to download:

``` sh
gallery-dl --simulate "GALLERY_URL"
gallery-dl --destination downloads --download-archive archive.sqlite3 "GALLERY_URL"
```

`--simulate` still contacts the site but does not download media. Reuse the archive file on later runs to skip successfully recorded items; it is not a backup of the downloaded files.

## Configuration and authentication

Use an explicit configuration file and disable default configuration lookup to avoid mixing platform-specific defaults:

``` json
{
  "extractor": {
    "base-directory": "./downloads"
  }
}
```

Save this as `gallery-dl.conf`, then use `gallery-dl --config-ignore --config gallery-dl.conf "GALLERY_URL"`. Without `--config-ignore`, explicit files are added to the automatically loaded configuration.

Authentication is extractor-specific. Cookie exports, browser-cookie access and configuration credentials can expose account sessions: use only your own authorized account, protect those files and never commit them. Respect copyright, site terms, access controls and rate limits; a supported extractor does not grant permission to redistribute content.
