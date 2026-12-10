---
date: 2023-12-22
modified: 2026-12-10
description: Build static galleries and MkDocs sites, with current and historical hosting examples.
tags:
- Tech
- Scripting
---

# Static Websites

## Generators

### Sigal (Image Gallery)

[Sigal](https://sigal.readthedocs.io/en/latest/) is a simple static gallery generator.

Install it:

``` sh
python -m pip install sigal
```

Create the config file:

``` sh
sigal init
```

Edit `sigal.conf.py` to set the source and destination directories.

Alternatively, pass the directories to the build command:

``` sh
sigal build ./source ./gallery
```

The default destination is `_build/` when no destination is configured or supplied. `sigal serve` previews the generated gallery.

### thumbsup (Video and Image Gallery)

[thumbsup](https://github.com/thumbsup/thumbsup) generates photo and video galleries. I prefer Sigal for images; thumbsup works well with videos. Read the [documentation](https://thumbsup.github.io/docs/) for details.

**Requirements**

Option 1: Install on the host. In addition to Node.js/npm, thumbsup needs GraphicsMagick and ExifTool. FFmpeg is needed for video processing; other formats may need additional tools.

``` sh
npm install -g thumbsup
```

Option 2: Use the Docker image, which includes the media tools. This example is for Bash on Linux/macOS and assumes `source` and `gallery` are existing directories:

``` sh
docker run --rm -t \
  -v "$(pwd)/source:/input:ro" \
  -v "$(pwd)/gallery:/output" \
  -u "$(id -u):$(id -g)" \
  ghcr.io/thumbsup/thumbsup \
  thumbsup --input /input --output /output
```

**New Gallery**

Create a gallery in `gallery` from the media in `source`:

``` sh
thumbsup --input ./source --output ./gallery
```

### MkDocs

[MkDocs](https://www.mkdocs.org/) builds static HTML from Markdown. This website uses the [Material for MkDocs](https://squidfunk.github.io/mkdocs-material/) theme.

Use Docker or Python for a local preview. Building the static files and deploying them are separate steps.

#### Preview MkDocs with Docker

From a project directory containing `mkdocs.yml`, run the official Material image:

``` sh
docker run --rm -it -p 8000:8000 \
  -v "$(pwd):/docs" squidfunk/mkdocs-material
```

Open `http://localhost:8000/`. The image contains selected plugins, not every project's dependencies. For this repository's complete plugin set, use the requirements-based Python setup below.

#### Preview This Repository with Python

With Python installed, clone the repository and install its dependencies:

``` sh
git clone https://github.com/FullByte/FullByte.github.io.git
cd FullByte.github.io
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

From the directory containing `mkdocs.yml`:

``` sh
python -m mkdocs serve
```

For this repository, `python site_manager.py serve` also runs the site's development setup.

#### Customize Templates

Overriding template blocks: <https://www.mkdocs.org/user-guide/customizing-your-theme/#using-the-theme-custom_dir>

#### Extensions

Further plugins:

- [mkdocs-minify-plugin](https://github.com/byrnereese/mkdocs-minify-plugin): `python -m pip install mkdocs-minify-plugin`
- [mkdocs-redirects](https://github.com/mkdocs/mkdocs-redirects): `python -m pip install mkdocs-redirects`

Installing a plugin makes it available; enable it separately under `plugins` in `mkdocs.yml`.

#### Examples

Checkable list. Configure `pymdownx.tasklist` once, with both options:

``` yaml
markdown_extensions:
  - pymdownx.tasklist:
      custom_checkbox: true
      clickable_checkbox: true
```

=== "List"

    * [x] Lorem ipsum dolor sit amet, consectetur adipiscing elit
    * [ ] Vestibulum convallis sit amet nisi a tincidunt
        * [x] In hac habitasse platea dictumst
        * [x] In scelerisque nibh non dolor mollis congue sed et metus
        * [ ] Praesent sed risus massa
    * [ ] Aenean pretium efficitur erat, donec pharetra, ligula non scelerisque

=== "Markdown"

    ```md
    * [x] Lorem ipsum dolor sit amet, consectetur adipiscing elit
    * [ ] Vestibulum convallis sit amet nisi a tincidunt
        * [x] In hac habitasse platea dictumst
        * [x] In scelerisque nibh non dolor mollis congue sed et metus
        * [ ] Praesent sed risus massa
    * [ ] Aenean pretium efficitur erat, donec pharetra, ligula non scelerisque
    ```

Interactive checkbox changes are browser state; they do not update the source Markdown file.

Lazy load a picture:

![Placeholder](https://dummyimage.com/600x400/eee/aaa){ loading=lazy }

### Portable PHP

Use PHP to generate a static HTML website with [portable-php](https://github.com/cadars/portable-php/).

Clone the repository, add content to `content/`, then run `php portable.php > index.html`. PHP runs during generation; the generated HTML can be served without PHP.

## Deployment

For MkDocs, build the static output with `python -m mkdocs build`. The generated files are placed in `site/` by default; `mkdocs serve` previews content but does not publish it.

### GitHub Pages

This repository currently deploys to GitHub Pages through GitHub Actions. The manual MkDocs command is `python -m mkdocs gh-deploy`, which builds and publishes to the `gh-pages` branch by default.

### Surge

[Surge.sh](https://surge.sh/) is a simple, single-command web publishing service to publish HTML, CSS, and JS for free, without leaving the command line.

These are the steps I used for a MkDocs site on Surge. Build first, then upload the output directory (PowerShell example):

``` powershell
python -m mkdocs build
npm install --global surge
surge .\site surge.0xfab1.net
```

### Heroku (Historical PHP Hosting Recipe)

[Heroku](https://heroku.com) runs applications rather than providing a dedicated static-site service. This historical recipe serves MkDocs output through its PHP buildpack.

The former `free` dyno plan was [removed in November 2022](https://devcenter.heroku.com/changelog-items/2502). The configuration below uses `basic` instead.

Build the site, then create the PHP deployment files inside the output directory. Keep them out of the source root, where they can affect buildpack detection for other hosts:

``` sh
python -m mkdocs build
cd site
echo '{}' > composer.json
echo '{ "formation": { "web": { "size": "basic" } } }' > app.json
echo '<?php include_once("index.html"); ?>' > index.php
echo 'web: vendor/bin/heroku-php-apache2' > Procfile
```

`mkdocs gh-deploy -b heroku` rebuilds the output and would remove files added after a build. To prepare the separate `heroku` branch, publish the completed directory with `ghp-import` (installed with MkDocs). This example deploys GitHub Pages and prepares that branch:

``` yaml
name: Publish GitHub Pages and Prepare Heroku

on:
  push:
    branches: [main]
  workflow_dispatch:

permissions:
  contents: write

jobs:
  build:
    name: Build and Deploy Website
    runs-on: ubuntu-latest
    steps:
      - name: Checkout main
        uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: '3.12'

      - name: Install mkdocs dependencies
        run: |
          python -m pip install -r requirements.txt

      - name: Deploy Github Pages
        run: |
          python -m mkdocs gh-deploy

      - name: Prepare Heroku output branch
        run: |
          python -m mkdocs build
          echo '{}' > site/composer.json
          echo '{ "formation": { "web": { "size": "basic" } } }' > site/app.json
          echo '<?php include_once("index.html"); ?>' > site/index.php
          echo 'web: vendor/bin/heroku-php-apache2' > site/Procfile
          python -m ghp_import -n -p -f -b heroku site
```

Connect the Heroku application to the `heroku` branch to deploy the prepared output. Publishing the branch itself does not deploy to Heroku.

### Layer0 / Edgio (Retired, Historical Reference)

Layer0 was later renamed Edgio. The Edgio platform was scheduled to [shut down in January 2025](https://learn.microsoft.com/en-us/azure/frontdoor/migrate-cdn-to-front-door); this recipe is retained as a historical SDK 4.x reference, not a current hosting option.

The original integration placed `package.json` and `routes.js` in the main MkDocs directory:

``` json title="package.json"
{
  "name": "mkdocs",
  "version": "1.0.0",
  "scripts": {
    "build": "python3 -m mkdocs build",
    "server": "python3 -m mkdocs serve",
    "layer0:dev": "layer0 dev",
    "postinstall": "pip3 install mkdocs mkdocs-material mkdocs-minify-plugin mkdocs-rss-plugin mkdocs-video",
    "layer0:build": "npm run build && layer0 build",
    "layer0:deploy": "npm run build && layer0 deploy"
  },
  "dependencies": {},
  "devDependencies": {
    "@layer0/cli": "^4.8.5",
    "@layer0/core": "^4.8.5",
    "@layer0/devtools": "^4.8.5",
    "@layer0/prefetch": "^4.8.5"
  }
}
```

``` js title="routes.js"
import { Router } from '@layer0/core'

const ONE_MINUTE = 60

const router = new Router()

router.match('/:path*', ({ serveStatic, cache }) => {
  cache({
    browser: false,
    edge: {
      maxAgeSeconds: ONE_MINUTE,
    },
  })
  serveStatic('site/:path*')
})

export default router
```

The short edge-cache lifetime lets changed HTML become visible after an update; a ten-year cache on every path would keep old content.

Historical initialization using Node.js 14 (now end-of-life) and the matching CLI version:

``` sh
nvm use 14
npx @layer0/cli@4.8.5 init --name layer0.0xfab1.net --environment production --origin layer0.0xfab1.net --deploy
```

Historical update command:

``` sh
nvm use 14
npm run build
npx @layer0/cli@4.8.5 deploy --site=layer0.0xfab1.net --environment=production
```

### Azure Static Web Apps

Build MkDocs on the GitHub Actions runner, then upload the prebuilt `site/` directory with `Azure/static-web-apps-deploy@v1`. Set `skip_app_build: true` so the action does not try to build it again. See [build configuration](https://learn.microsoft.com/en-us/azure/static-web-apps/build-configuration).

Create the repository secret `AZURE_STATIC_WEB_APPS_API_TOKEN` from the app's deployment token. The example deploys pushes, manual runs and same-repository pull requests; fork pull requests do not receive that secret.

``` yaml
name: Build and Deploy Website

on:
  push:
    branches: [main]
  pull_request:
    types: [opened, synchronize, reopened, closed]
    branches: [main]
  workflow_dispatch:

permissions:
  contents: read
  pull-requests: write

jobs:
  build:
    if: >-
      github.event_name == 'push' ||
      github.event_name == 'workflow_dispatch' ||
      (github.event_name == 'pull_request' &&
       github.event.action != 'closed' &&
       github.event.pull_request.head.repo.full_name == github.repository)
    name: Build and Deploy Website
    runs-on: ubuntu-latest
    steps:
      - name: Checkout main
        uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: '3.12'

      - name: Install mkdocs dependencies
        run: |
          python -m pip install -r requirements.txt

      - name: Build 0xfab1.net for Azure
        run: python -m mkdocs build

      - name: Deploy to Azure
        id: builddeploy
        uses: Azure/static-web-apps-deploy@v1
        with:
          azure_static_web_apps_api_token: ${{ secrets.AZURE_STATIC_WEB_APPS_API_TOKEN }}
          repo_token: ${{ secrets.GITHUB_TOKEN }} 
          action: "upload"
          app_location: "site/"
          api_location: ""
          output_location: ""
          skip_app_build: true

  close_pull_request_job:
    if: >-
      github.event_name == 'pull_request' &&
      github.event.action == 'closed' &&
      github.event.pull_request.head.repo.full_name == github.repository
    runs-on: ubuntu-latest
    name: Close Pull Request Job
    steps:
      - name: Close Pull Request
        id: closepullrequest
        uses: Azure/static-web-apps-deploy@v1
        with:
          azure_static_web_apps_api_token: ${{ secrets.AZURE_STATIC_WEB_APPS_API_TOKEN }}
          action: "close"
```

The `closed` event runs the cleanup job for the pull request's preview environment; the upload job is skipped. None of these examples replace this repository's current GitHub Pages workflow.
