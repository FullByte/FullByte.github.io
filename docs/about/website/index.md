---
date: 2025-09-15
modified: 2025-09-15
description: Building and previewing this MkDocs website, with optional Docker hosting.
tags:
- Personal
---

# Build

**Quick Development Setup:**

Use a virtual environment with the project's dependencies. On Windows PowerShell:

``` powershell
git clone https://github.com/FullByte/FullByte.github.io.git
cd FullByte.github.io
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe site_manager.py serve
```

Open <http://127.0.0.1:8000>. See [Python](#python) for the equivalent POSIX setup and [Docker](#docker) for container-based development.

**Production Deployment:**

The main site is deployed to [GitHub Pages](github.md) by GitHub Actions. The optional Docker image instead builds the site and serves static files with NGINX:

``` sh
docker build -f dockerfile -t 0xfab1-site .
docker run --rm -p 127.0.0.1:8080:80 0xfab1-site
```

Run these commands from the repository root and open <http://127.0.0.1:8080>. This is an HTTP preview; publishing port 443 alone does not enable HTTPS.

## MkDocs

To honor [this post](https://rakhim.org/images/honestly-undefined/blogging.jpg) (and ensure the message remains true) I will use my own website as an example and show how I configured the static web app and make it work the way it does.

I am using [GitHub Pages](https://pages.github.com/) to host the content, [MkDocs](https://www.mkdocs.org/) to create the website from Markdown files as input and have my own [domain](https://0xfab1.net/) for a nicer URL.

[MkDocs](https://github.com/mkdocs/mkdocs/) builds a simple, static website that can be hosted separately. This website uses [Material for MkDocs](https://github.com/squidfunk/mkdocs-material), a theme for MkDocs.

To quickly create and host a static website (or rebuild this website), you have two options:

- Docker
- Python

### Modify pages

If you do not like the default design of a theme or something is missing or extra that needs to be removed it is possible to overwrite template blocks: <https://www.mkdocs.org/user-guide/customizing-your-theme/#using-the-theme-custom_dir>.

I use this method to add some files as well as overwrite a few things. It is generally more work as sometimes there are changes in MkDocs or Material that force you to update your overrides as well. To see what I added to my "overrides" folder look here: <https://github.com/FullByte/FullByte.github.io/tree/main/overrides>

### Extensions

[Material for MkDocs](https://squidfunk.github.io/mkdocs-material/) integrates with [PyMdown Extensions](https://facelessuser.github.io/pymdown-extensions/), which add tabbed code blocks, task lists, keyboard symbols and more. Only extensions listed in `mkdocs.yml` are enabled.

Plugins configured in [mkdocs.yml](https://github.com/FullByte/FullByte.github.io/blob/main/mkdocs.yml):

- **Search and tags**: Built-in search and the [tag overview](../../tags.md)
- **Social**: Social cards enabled in CI with `ENABLE_SOCIAL_CARDS=true`; disabled by default locally because they require additional system libraries
- **[mkdocs-minify-plugin](https://github.com/byrnereese/mkdocs-minify-plugin)**: Minifies HTML, CSS, and JavaScript for faster loading
- **[mkdocs-rss-plugin](https://github.com/Guts/mkdocs-rss-plugin)**: Generates feeds from frontmatter, excluding the statistics page

Dates come from `scripts/update_frontmatter.py`, not a git-revision plugin at build time. HTML proofer is not configured; `site_manager.py test` performs the repository's basic built-site checks.

Additional plugins to consider, but not currently configured:

- **[mkdocs-redirects](https://github.com/datarobot/mkdocs-redirects)**: `pip install mkdocs-redirects`
- **[mkdocs-awesome-pages-plugin](https://github.com/lukasgeiter/mkdocs-awesome-pages-plugin)**: Enhanced navigation control

### Performance Optimizations

This website includes several performance optimizations:

#### Image Optimization

- **Automated WebP conversion**: `site_manager.py build` processes JPG/JPEG/PNG files with lowercase extensions; `--no-optimize` skips this step
- **Source changes**: Successful conversions update Markdown references and delete originals. Back up or commit source images before running optimization
- **Quality**: Conversion is lossy by default, with quality 85; `optimize --lossless` requests lossless WebP
- **Smart processing**: An existing WebP file is skipped if it is newer than its source image
- **Format preservation**: GIF and SVG files are not converted by this optimizer

Savings depend on the input images and settings; see the dated [statistics snapshots](stats.md) rather than treating an old percentage as a current benchmark.

#### Build Optimizations

- **Docker multi-stage builds**: Separate the Python builder from the NGINX runtime
- **Minification**: Configured for HTML, CSS and JavaScript
- **Compression**: The optional NGINX configuration enables gzip, not Brotli
- **HTTP/2**: The opt-in NGINX HTTPS configuration requests HTTP/2; this does not imply server push
- **Progressive Web App**: The repository includes a manifest and service worker; offline coverage must be tested, not assumed for every page
- **Build caching**: Docker layers cache dependency installation, and CI caches Python dependencies and social cards

#### Security Features

These settings concern optional NGINX hosting, not GitHub Pages:

- **Security headers**: The NGINX files contain frame, content-type and referrer policies, plus HSTS in the opt-in HTTPS configuration. Location-specific header rules can change which headers reach a response
- **Content Security Policy**: No CSP is configured in the inspected NGINX files
- **SSL/TLS support**: The entrypoint has an opt-in Let's Encrypt path, but certificate issuance and renewal must be verified before production use

## Docker

For development with Linux containers, this Bash example mounts the checkout and installs the project's dependencies. The stock Material image alone does not include every plugin in `requirements.txt`.

``` sh
docker run --rm -it -p 127.0.0.1:8000:8000 \
  -v "${PWD}:/docs" -w /docs python:3.12-slim \
  sh -c "python -m pip install -r requirements.txt && python site_manager.py serve --host 0.0.0.0"
```

This disposable development container reinstalls dependencies each time. The `0.0.0.0` bind is inside the container; the published host port remains loopback-only.

Previous Dockerfile (Legacy): retained as a historical example. It does not install all dependencies required by the current configuration.

``` dockerfile
FROM python:3
RUN pip install --upgrade pip
RUN pip install mkdocs mkdocs-material mkdocs-minify-plugin
EXPOSE 8000
WORKDIR /
COPY docs ./docs
COPY overrides ./overrides
COPY mkdocs.yml .
ENTRYPOINT ["mkdocs"]
CMD ["serve", "-a", "0.0.0.0:8000"]
```

The current source is [dockerfile](https://github.com/FullByte/FullByte.github.io/blob/main/dockerfile), with [nginx.conf](https://github.com/FullByte/FullByte.github.io/blob/main/nginx.conf) and [entrypoint.sh](https://github.com/FullByte/FullByte.github.io/blob/main/entrypoint.sh). Use `-f dockerfile` explicitly because the tracked filename is lowercase.

The final image serves a built site on port 80; it is not a Python/MkDocs development image. HTTPS requires `ENABLE_SSL=true`, `DOMAIN` and an appropriate `EMAIL`, reachable ACME challenge endpoints and persistent certificate storage. The entrypoint initially creates a self-signed certificate and does not abort if Certbot fails, so a running container is not proof of valid HTTPS. Review and test issuance, renewal and the served certificate before exposing it publicly.

## Python

Install Python first; CI currently uses Python 3.12. Use the PowerShell setup above on Windows, or this POSIX setup from the repository root:

``` sh
python3 -m venv .venv
. .venv/bin/activate
python -m pip install -r requirements.txt
```

With the environment activated, preview the site from the folder containing `mkdocs.yml`:

``` sh
python site_manager.py serve
```

Or run the unified site manager:

``` sh
# Build, optimize images, refresh statistics and mirror Markdown sources
python site_manager.py build

# Skip image conversion, but still refresh statistics
python site_manager.py build --no-optimize

# Convert images, update references and delete converted originals
python site_manager.py optimize --mode all

# Test the built site separately
python site_manager.py test
python site_manager.py check
```

For a preview build without image or statistics source changes, use `python -m mkdocs build`. Neither build command automatically runs the site tests.
