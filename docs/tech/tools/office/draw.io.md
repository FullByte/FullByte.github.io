---
date: 2023-12-22
modified: 2026-12-12
description: Create editable diagrams in draw.io and Visual Studio Code.
tags:
- Tech
- Tools
---

# Draw.io

| What     | Where                                       |
|----------|---------------------------------------------|
| Source   | <https://github.com/jgraph/drawio>          |
| Download | <https://github.com/jgraph/drawio-desktop/releases> |
| Online   | <https://app.diagrams.net/>                 |
| Windows  | `choco install drawio`                        |

## Create and edit SVG in vscode

Create and edit diagrams in Visual Studio Code using the Draw.io Integration extension:

1. [Install](vscode:extension/hediet.vscode-drawio) the [Draw.io Integration](https://marketplace.visualstudio.com/items?itemName=hediet.vscode-drawio) for [Visual Studio Code](https://code.visualstudio.com/) by [Henning Dieterichs](https://marketplace.visualstudio.com/publishers/hediet)
2. Create a new file called `whatever.drawio.svg`.
3. Open the file in VS Code and edit it with the draw.io editor.
4. Link the SVG file to e.g. a markdown or web document

Example file showing the process:

![vscode_drawio](_example.drawio.svg)

`.drawio.svg` embeds editable diagram data alongside the rendered SVG. Keep that data: SVG optimizers can strip it. The extension also supports `.drawio`, `.dio` and `.drawio.png`; prefer `.drawio` XML when readable Git diffs matter. It uses a bundled offline editor by default.

## Create a mockup

Draw.io enables quick and easy mockup creation for simple GUI interfaces.
The possibilities are limited, but it is an excellent first-draft method to figure out what you need.

Add the mockup shapes:

- Open Shapes
- click on "More Shapes"
- Navigate to Software → Mockups
- Add Mockups

Create your first page. Use that design as a template for further pages.
Create a link to other pages for specific buttons.

Export as HTML to demonstrate the mockup. HTML exports can depend on viewer scripts, fonts or external images; test without a network connection before describing an export as fully offline.

## Drawio in VScode

Install the VS Code extension with its extension ID, not a Chocolatey package:

``` ps1
code --install-extension hediet.vscode-drawio
```

If `code` is not on your PATH, use the Extensions view and search for **Draw.io Integration** by Henning Dieterichs.

## Docker

The [upstream container](https://github.com/jgraph/docker-drawio) is described as an evaluation/test image. For a local test, publish only to loopback:

``` ps1
docker run --rm --name drawio -p 127.0.0.1:8080:8080 jgraph/drawio
```

Open <http://localhost:8080/?offline=1>. The `offline=1` option disables cloud-storage integrations; it is not a guarantee that every external resource is available offline. Diagrams are not automatically saved on the container server.

The image's HTTPS connector uses **8443**, not 443. For a local self-signed HTTPS test:

``` ps1
docker run --rm --name drawio -e LETS_ENCRYPT_ENABLED=false -e PUBLIC_DNS=localhost -p 127.0.0.1:8443:8443 jgraph/drawio
```

Open <https://localhost:8443/?offline=1>. The generated certificate is not publicly trusted; this is not a production TLS setup.

For a public deployment, use a maintained TLS reverse proxy with your own domain, access controls and persistent certificate storage. `LETS_ENCRYPT_ENABLED` and `PUBLIC_DNS` contain ordinary underscores, not `\_`. Merely setting them does not establish DNS, expose the certificate challenge or provide reliable renewal.

Historical Azure Container Instances demo, updated for the container's HTTP port. This creates a billable, **public HTTP** endpoint without an authentication layer; use it only for a temporary evaluation, not private diagrams. The resource group must already exist and the DNS label must be available:

``` ps1
az container create --resource-group rg-drawio --name drawio --image jgraph/drawio --os-type Linux --restart-policy OnFailure --location westeurope --cpu 1 --memory 1.5 --ports 8080 --ip-address Public --dns-name-label drawio-demo
```

Use the returned FQDN with port `8080` and `?offline=1`; the service is not listening on public port 80. Running `certbot` on your workstation does not configure a certificate inside this Azure container. Use a separate, supported HTTPS architecture for production and delete the demo container group when finished.
