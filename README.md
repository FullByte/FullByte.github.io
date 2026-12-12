# 0xfab1.net

[![Header](header.svg)](https://0xfab1.net)

Personal website built with MkDocs Material. Contributions are welcome!

## Quick Start

**Preview a built site with Docker** (from the cloned repository root):

```bash
docker build -f dockerfile -t 0xfab1-site .
docker run --rm -p 127.0.0.1:8080:80 0xfab1-site
```

Open <http://127.0.0.1:8080>. This image serves static files with NGINX, not the MkDocs development server.

**Local development on Windows PowerShell:**

```powershell
git clone https://github.com/FullByte/FullByte.github.io.git
cd FullByte.github.io
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe site_manager.py serve
```

Open <http://127.0.0.1:8000>. On Linux/macOS, create the environment with `python3 -m venv .venv`, activate with `. .venv/bin/activate`, install with `python -m pip install -r requirements.txt`, then run `python site_manager.py serve`.

## Site Manager

The `site_manager.py` script provides unified site management:

```bash
# Build with image optimization, statistics and Markdown-source mirroring
python site_manager.py build

# Start development server
python site_manager.py serve

# Optimize JPG/JPEG/PNG; update references and delete converted originals
python site_manager.py optimize

# Generate statistics and a timestamped JSON export
python site_manager.py stats

# Test built site for issues
python site_manager.py test

# Check media file paths
python site_manager.py check

# Clean build artifacts
python site_manager.py clean
```

Builds do not run tests automatically. `build --no-optimize` skips image conversion but still updates statistics; `python -m mkdocs build` builds without either source-changing step. Back up or commit original images before optimization; the default conversion is lossy WebP at quality 85, and GIF/SVG files are left unchanged.

## Frontmatter & RSS

Every page carries YAML frontmatter (`date`, `modified`, `description`, `tags`) that powers the RSS feeds (`/feed_rss_created.xml`, `/feed_rss_updated.xml`) and the [tag overview](https://0xfab1.net/tags.html). Keep it in sync with:

```bash
# Refresh dates from git history (runs automatically in CI)
python scripts/update_frontmatter.py --dates

# Also fill in missing descriptions/tags for new pages
python scripts/update_frontmatter.py --all
```

## Docker

The tracked file is named [`dockerfile`](dockerfile), so specify it explicitly for case-sensitive platforms:

```bash
docker build -f dockerfile -t 0xfab1-site .
docker run --rm -p 127.0.0.1:8080:80 0xfab1-site
```

The final image serves HTTP on port 80. HTTPS is an opt-in entrypoint path using `ENABLE_SSL`, `DOMAIN`, `EMAIL` and Let's Encrypt storage under `/etc/letsencrypt`; merely mapping port 443 or mounting `/etc/nginx/ssl` does not enable it. Certificate issuance failures can leave a self-signed certificate in use. See the [build guide](https://0xfab1.net/about/website/index.html#docker) before public deployment.

## Contributing

1. Fork this repository
2. Make your changes
3. Build with `python site_manager.py build --no-optimize`, then run `python site_manager.py test` and `python site_manager.py check`
4. Submit a pull request following [CONTRIBUTING.md](CONTRIBUTING.md)

## Contact

- ![Mastodon](https://img.shields.io/mastodon/follow/109640942794566265?domain=https%3A%2F%2Fsocial.lol&style=social)
- [![Twitter](https://img.shields.io/badge/twitter-%40zerogdoubled-%231da1f2)](https://twitter.com/zerogdoubled)

![qrcode](0xfab1-qrcode.png)
