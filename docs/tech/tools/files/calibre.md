---
date: 2023-12-22
modified: 2023-12-22
description: Manage an ebook library with calibre and choose a content server for browser access.
tags:
- Tech
- Tools
---

# Calibre

| What          | Where                                   |
|---------------|-----------------------------------------|
| Official Page | <https://calibre-ebook.com/> |
| Download      | <https://calibre-ebook.com/download>    |
| Source        | <https://github.com/kovidgoyal/calibre> |
| Windows       | `choco install calibre`                 |
| Ubuntu         | `sudo apt install calibre` |
| Manual         | <https://manual.calibre-ebook.com/> |

## Tools

- calibre includes its own [Content server](https://manual.calibre-ebook.com/server.html): use **Connect/share > Start Content server**, then open `http://127.0.0.1:8080` on the same computer. The port can be changed in preferences.
- [Calibre-Web](https://github.com/janeczku/calibre-web) is a separate project providing a web interface to an existing calibre library; it is not the built-in server.

Back up the **entire library**, including `metadata.db` and book directories. Do not edit the database manually or let multiple uncoordinated applications modify it. For remote access, enable authentication and use HTTPS or a trusted private network; do not expose an unauthenticated library publicly. Ubuntu's packaged version can lag upstream.
