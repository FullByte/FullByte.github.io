---
date: 2023-12-22
modified: 2024-06-10
description: Download files and bounded website mirrors with GNU Wget, including resuming and diagnosing failures.
tags:
- Tech
- Tools
---

# Wget

| What            | Where                                |
|-----------------|--------------------------------------|
| Official Page   | <https://www.gnu.org/software/wget/> |
| Install Windows | `choco install wget`                 |

These examples use **GNU Wget**, not Wget2. In Windows PowerShell 5.1, `wget` is an alias for `Invoke-WebRequest`; use `wget.exe` to invoke the installed GNU executable. The shell examples below use Bash. See the [GNU manual](https://www.gnu.org/software/wget/manual/wget.html).

## Download a file

Download a file:

``` sh
wget https://0xfab1.net/CNAME -O CNAME
```

`-O` truncates the output file immediately; choose a new filename when preserving an existing copy matters. Download a list of complete URLs (one per line), using server timestamps where supported:

``` sh
wget --input-file=urls.txt --timestamping --directory-prefix=downloads
```

## Download a webpage

Download one page and its linked display requisites, without recursively crawling other pages:

``` sh
wget --page-requisites --convert-links --adjust-extension --no-parent --restrict-file-names=windows --directory-prefix=page "https://0xfab1.net/"
```

Wget parses HTML/CSS links but does not execute JavaScript. Assets on other hosts are not automatically fetched; add `--span-hosts --domains=example.com,cdn.example.com` only for specific hosts you are authorized to download from.

## Download all files from website

Recursion downloads **discoverable linked resources**, not every file on a server. Keep `robots.txt` handling enabled, respect permission and site terms, and bound the path, depth, and request rate. User-agent or referrer changes do not guarantee access or replace authorization.

For failures, inspect the [HTTP status code](https://en.wikipedia.org/wiki/List_of_HTTP_status_codes): authentication, required cookies, rate limits, unsupported conditional requests, and JavaScript-only content require different solutions. Retry later for rate limits rather than aggressively retrying. Use cookies only for your authorized session and protect the cookie file.

Example:

``` sh
wget --recursive --level=3 --no-parent --page-requisites --convert-links --wait=1 --random-wait --limit-rate=500k --timeout=30 --tries=3 --directory-prefix=site-copy https://example.com/dir/
```

Alternative:

``` sh
wget --mirror --level=3 --no-parent --adjust-extension --backup-converted --wait=1 --limit-rate=500k --directory-prefix=site-mirror https://example.com/dir/
```

`--mirror` enables timestamped recursion; the later `--level=3` overrides its unlimited-depth setting. `--no-parent` restricts ascent above the starting path, not total download size. `--base` is for resolving relative links in an input document, not setting the root of a remote crawl. Store mirrors separately from originals because link conversion edits downloaded HTML/CSS.

## Download specific files types

``` sh
wget -r -l 3 -np --wait=1 --limit-rate=500k -A ogg,mp3 https://example.com/dir/ # Linked audio files
wget -r -l 3 -np --wait=1 --limit-rate=500k -A png,jpeg,jpg,gif,webp https://example.com/dir/ # Linked image files
wget -r -l 3 -np -p --wait=1 --limit-rate=500k https://example.com/dir/ # Pages and display requisites
```

Suffix filters do not discover unlinked files or reliably classify extensionless URLs. `-p` means page requisites (including stylesheets), not "all pictures."

## Download features

In case you are downloading clear text files it may come in handy to preview the download:

``` sh
wget http://0xfab1.net/todo.txt --output-document - | head -n4
```

This is a preview only: `head` may close the pipe early, producing a Wget write error or a nonzero pipeline status with `pipefail`. It does not prove a complete download.

Continue a partially downloaded file where the download was interrupted with `-c` for continue:

``` sh
wget -c https://0xfab1.net/best-distro2.iso
```

Resume requires server support and assumes the local file is the beginning of the **same remote content**. If the remote file changed, concatenation can corrupt the result; restart in a fresh file and verify the publisher's checksum.

`--mirror` is equivalent to `--recursive --level=inf --timestamping --no-remove-listing`. Bound its depth and keep page requisites and link conversion when an offline copy is intended:

``` sh
wget --mirror --level=3 --no-parent --wait=1 --limit-rate=500k --page-requisites --convert-links --directory-prefix=mirror https://0xfab1.net/
```

Do not add `--no-cookies` to an authenticated workflow unless disabling cookies is intentional. Use `--debug` for detailed protocol diagnostics; logs can expose authorization headers, cookies, and sensitive URLs, so redact them before sharing.

``` sh
wget --debug https://0xfab1.net
```

If you want to deal with redirects as error set `--max-redirect 0`. This is also handy if you don't want to follow URL-shorter links:

``` sh
wget --max-redirect 0 "https://bit.ly/0xfab1"
```
