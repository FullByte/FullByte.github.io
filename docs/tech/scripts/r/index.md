---
date: 2023-12-22
modified: 2026-12-10
description: Run an R console or browser-based RStudio Server in Docker.
tags:
- Tech
- Scripting
---

# R

## Docker

### R Console

Start an interactive R console in the official `r-base` image:

``` sh
docker run --rm -ti r-base
```

Exit R with `q()`. `--rm` removes the container after it stops; files created only inside it are not retained.

### RStudio Server

Run a browser-based [RStudio Server](https://rocker-project.org/images/versioned/rstudio.html) instance:

``` sh
docker run --rm -ti -e PASSWORD=yourpassword -p 8787:8787 rocker/rstudio
```

Open `http://localhost:8787/` and log in as `rstudio` with the password supplied through `PASSWORD`.

To keep project files, mount a host directory at `/home/rstudio/project`. Image tags such as `rocker/rstudio:4.5.0` select a particular R version; an untagged image uses `latest`.
