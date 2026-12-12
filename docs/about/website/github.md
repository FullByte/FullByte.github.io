---
date: 2025-09-15
modified: 2025-09-15
description: GitHub Pages deployment, custom-domain setup and the website's build tools.
tags:
- Personal
---

# Github

All code is hosted on GitHub.

## Github Pages

I created a repo named `FullByte.github.io` (replace "FullByte" with your GitHub username). For this workflow, enable GitHub Pages in the repository settings using **Deploy from a branch**, select `gh-pages` and `/(root)`. The default user-site address is [FullByte.github.io](https://FullByte.github.io).

### Custom Domain

[MkDocs](https://www.mkdocs.org/) builds the static site locally into `site/` by default. `mkdocs gh-deploy` then publishes it to the `gh-pages` branch by default; building and deploying are separate operations.

I added the [custom domain](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site) `0xfab1.net` in the Pages settings. Both the repository-root `CNAME` and [docs/CNAME](https://github.com/FullByte/FullByte.github.io/blob/main/docs/CNAME) contain that domain. MkDocs copies **`docs/CNAME`** into `site/CNAME`, so deployment preserves it at the root of `gh-pages`; the repository-root file alone is not sufficient for this build.

Verify domain ownership in GitHub before configuring DNS, and enable **Enforce HTTPS** once GitHub has issued the certificate. This workflow runs in GitHub Actions but still publishes a branch; it is not the separate Pages artifact-upload deployment method.

The following DNS records document my setup, not a live lookup. Use the addresses in GitHub's current documentation when setting up another domain. The TTL shown here is example lookup output, not a recommended TTL.

IPv4 records (`dig 0xfab1.net +noall +answer -t A`):

```dns
0xfab1.net.             0       IN      A       185.199.108.153
0xfab1.net.             0       IN      A       185.199.109.153
0xfab1.net.             0       IN      A       185.199.110.153
0xfab1.net.             0       IN      A       185.199.111.153
```

IPv6 records (`dig 0xfab1.net +noall +answer -t AAAA`):

```dns
0xfab1.net.             0       IN      AAAA    2606:50c0:8000::153
0xfab1.net.             0       IN      AAAA    2606:50c0:8001::153
0xfab1.net.             0       IN      AAAA    2606:50c0:8002::153
0xfab1.net.             0       IN      AAAA    2606:50c0:8003::153
```

And a CNAME record for `www.0xfab1.net` (`dig www.0xfab1.net +noall +answer -t CNAME`):

```dns
www.0xfab1.net.         0       IN      CNAME   fullbyte.github.io.
```

### Github Actions

Every time I commit to main I want the page to re-build so that the page is up-to-date. I currently don't use branches but this could be a good method to commit changes that should not yet be published. Once ready to publish, create a pull request of your branch and merge it to main.

The source of truth is my [GitHub Actions workflow](https://github.com/FullByte/FullByte.github.io/blob/main/.github/workflows/build-0xfab1.yml), rather than a second YAML copy here. It runs on pushes and pull requests targeting `main`, published releases and manual dispatch.

It checks out full history, sets up Python 3.12, installs the project dependencies and social-card system libraries, caches dependencies/cards, refreshes frontmatter dates, and runs `optimize --mode all --quiet`. Both build paths set `ENABLE_SOCIAL_CARDS=true`.

Pull requests run `mkdocs build` without deployment. Other supported events run `mkdocs gh-deploy --no-history`, which builds and publishes to `gh-pages` without retaining that branch's deployment history. Deployment needs repository contents-write permission. The workflow does **not** currently run `site_manager.py test` or regenerate the statistics page.

There are many other nice things that could be done here. The main important part is to trigger the Markdown-to-static-site generator as a GitHub Action on new commits so that the site is automatically built whenever I commit new content.

## Build Tools

This website includes several automated build tools for enhanced development experience:

### Local Development Scripts

All automation lives in the unified CLI `site_manager.py`:

```bash
# Quick build with optimization
python site_manager.py build

# Start development server
python site_manager.py serve

# Skip image optimization (still generates statistics)
python site_manager.py build --no-optimize

# Clean build artifacts
python site_manager.py clean

# Test built site and validate media paths
python site_manager.py test
python site_manager.py check
```

`build` generates statistics and mirrors Markdown sources after the MkDocs build; it does not run tests automatically. Use `python -m mkdocs build` when you want a build without optimization or statistics source changes.

### Image Optimization Tool

`site_manager.py optimize` supports `convert`, `update`, `cleanup` and `all` modes:

```bash
# Automatic optimization as part of a full build
python site_manager.py build

# Full optimization run (as used in CI)
python site_manager.py optimize --mode all
```

Conversion defaults to lossy WebP at quality 85. The `all` mode updates Markdown references and deletes converted source images, so back up or commit originals first.

**Features:**

- Converts lowercase JPG/JPEG/PNG inputs to WebP
- Updates markdown references to use WebP
- Leaves GIF and SVG files unchanged

### Frontmatter Automation

`scripts/update_frontmatter.py` keeps page metadata in sync with git history. Every page gets `date`, `modified`, `description` and `tags` frontmatter, which powers the RSS feeds and tag overview:

```bash
# Refresh dates only (runs in CI before each deploy)
python scripts/update_frontmatter.py --dates

# Also fill in missing descriptions and tags for new pages
python scripts/update_frontmatter.py --all
```

## Current Statistics

### Performance Metrics

See [Site Statistics](stats.md) for dated content and image inventories. The figures previously listed here were historical observations, not current benchmarks: 544 WebP images, a reported 55.2% reduction (76 MB to 34 MB), a roughly 200-second full build and 8 preserved GIFs. Their measurement setup was not recorded, so they should not be used to predict another build's time or savings.

### Technology Stack

- **Static Site Generator**: MkDocs with Material theme
- **Image Optimization**: Automated WebP conversion pipeline
- **Compression**: Minified assets; gzip in optional NGINX hosting, not a configured Brotli module
- **PWA Features**: Manifest and service worker; test actual offline coverage
- **Security**: GitHub Pages manages its own HTTPS and headers; optional NGINX settings are described in the [build guide](index.md)
- **CI/CD**: GitHub Actions with automated deployment
- **Hosting**: GitHub Pages for the main deployment; other experiments are listed under [Hosts](hosts.md)

These tools automate builds and image processing; their presence alone does not establish performance, accessibility or security guarantees.
