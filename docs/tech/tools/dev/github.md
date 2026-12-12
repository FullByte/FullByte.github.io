---
date: 2023-12-22
modified: 2023-12-22
description: GitHub commit feeds, web editors, public SSH keys, network metadata, and reviewed script downloads.
tags:
- Tech
- Tools
---

# GitHub

| What           | Where                           |
|----------------|---------------------------------|
| Official Page  | <https://github.com>            |
| Service Status | <https://www.githubstatus.com/> |
| Docs           | <https://docs.github.com>       |
| Download       | <https://desktop.github.com/>   |
| Windows        | `choco install github-desktop`  |

## RSS Feed for Commits

Use the **branch commit-history URL**, not an individual commit's `/commit/SHA` URL, and append `.atom` to receive an Atom feed compatible with many RSS readers.

For example:

- Link: <https://github.com/FullByte/FullByte.github.io/commits/main>
- RSS Feed: <https://github.com/FullByte/FullByte.github.io/commits/main.atom>

Add the Atom URL to your feed reader. This tracks commits on `main`, not releases, issues, or all repository activity. File/directory history needs a corresponding path filter; do not assume appending `.atom` to any GitHub URL creates a feed. Keep authenticated/private feed URLs out of public documents.

## All starred projects

To get all starred projects of a user go to: ```https://github.com/stars/<user>```

e.g. my starred projects are here: <https://github.com/stars/FullByte>

## VS Code online

Press `.` while browsing a repository or pull request, or replace `github.com` with `github.dev`, to open GitHub's **official** browser editor. You must sign in to edit/commit. It has no compute runtime or integrated terminal; use Codespaces or a local checkout to run code.

Adding `1s` to `github` opens **GitHub1s**, an independent third-party VS Code-like viewer, not GitHub's official editor. Prefer the official editor for authenticated work and do not give third-party viewers access to private code or tokens without reviewing their trust model.

Example:

- Standard: <https://github.com/FullByte/FullByte.github.io/>
- Official editor: <https://github.dev/FullByte/FullByte.github.io/>
- Third-party viewer: <https://github1s.com/FullByte/FullByte.github.io/>

See [VS Code for the Web from GitHub](https://docs.github.com/en/codespaces/the-githubdev-web-based-editor). Uncommitted edits are held in browser storage; do not treat them as a durable backup.

## SSH Keys

Get a user's published **public SSH keys**, not their private keys:

<https://github.com/fullbyte.keys>

Verify fingerprints/identity through a trusted channel before authorizing a key. Publishing a key on an account is not sufficient proof that it should have access to your servers.

## Firewall

GitHub publishes service-specific CIDR ranges through its Meta API:

<https://api.github.com/meta>

This is **not an exhaustive list** (for example, some Packages/LFS addresses are omitted). Select ranges relevant to the service and monitor updates; do not allow every published range indiscriminately. Standard hosted Actions runners use large, changing shared ranges, so they are not a good narrow inbound allowlist for your services. Consider runners with controlled egress/static addressing instead.

See [GitHub IP guidance](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/about-githubs-ip-addresses) and the [hosted runner reference](https://docs.github.com/en/actions/reference/runners/github-hosted-runners).

## Helper

- [Smee](https://smee.io/) receives payloads then sends them to your locally running application
- [Probot](https://probot.github.io/) automates and improves your GitHub workflows with pre-built apps
- [gowalker](https://gowalker.org/) is a historical Go API-documentation/search bookmark, not a general code search engine. Its current page also contains unrelated promotional content; prefer [pkg.go.dev](https://pkg.go.dev/) for Go package documentation.
- Look for popular projects by [number of stars](https://app.tooljet.io/applications/github-star-ranking)
- Use [githistory.xyz](https://githistory.xyz/) for a third-party history view: replace the `github.com` hostname with `github.githistory.xyz`, for example [this file's history](https://github.githistory.xyz/FullByte/FullByte.github.io/blob/main/mkdocs.yml).

These helper bookmarks are third-party services and may change or stop working. Use only public, nonsensitive payloads with a public Smee relay, and do not send private repositories or credentials to external viewers.

## Execute Gist/GitHub Script

Do **not** pipe a download directly into `iex`/`bash` or bypass execution policy just to run it. Download to a new file, inspect the complete script and any further downloads, and verify a publisher-provided signature/checksum when available. A hash you compute yourself is only a fingerprint, not proof of trust.

The URLs below are **placeholders**: replace the owner, repository/gist, reviewed immutable commit/revision, and filename. Pinning a revision prevents branch changes from silently changing the download; it does not make the code trustworthy. Run only after a successful download/review and use ordinary privileges unless a reviewed operation specifically requires elevation.

### Windows

``` ps1
& {
    $ErrorActionPreference = 'Stop'
    if (Test-Path -LiteralPath .\downloaded-script.ps1) {
        throw 'Choose a new download path; do not overwrite an existing script.'
    }
    Invoke-WebRequest -UseBasicParsing -Uri 'https://raw.githubusercontent.com/OWNER/REPO/REVIEWED_COMMIT_SHA/path/script.ps1' -OutFile .\downloaded-script.ps1 -ErrorAction Stop
    (Get-FileHash -LiteralPath .\downloaded-script.ps1 -Algorithm SHA256).Hash
}
```

Open the downloaded file in an editor. Only after review:

```ps1
& .\downloaded-script.ps1
```

### From cmd with gist link

```cmd
PowerShell -NoProfile -Command "$ErrorActionPreference='Stop'; if (Test-Path -LiteralPath .\downloaded-gist.ps1) { throw 'Choose a new download path.' }; Invoke-WebRequest -UseBasicParsing -Uri 'https://gist.githubusercontent.com/OWNER/GIST_ID/raw/REVIEWED_REVISION/script.ps1' -OutFile .\downloaded-gist.ps1 -ErrorAction Stop; (Get-FileHash -LiteralPath .\downloaded-gist.ps1 -Algorithm SHA256).Hash"
```

Inspect it in an editor, then run it without overriding policy:

```cmd
PowerShell -NoProfile -File .\downloaded-gist.ps1
```

### Linux

From Bash:

``` sh
(
  set -eu
  if [ -e downloaded-script.sh ]; then
    printf '%s\n' 'Choose a new download path; the file already exists.' >&2
    exit 1
  fi
  curl --fail --show-error --location 'https://raw.githubusercontent.com/OWNER/REPO/REVIEWED_COMMIT_SHA/path/script.sh' --output downloaded-script.sh
  sha256sum downloaded-script.sh
)
```

Inspect it in an editor and verify any trusted checksum/signature. Only after review:

```sh
bash ./downloaded-script.sh
```

On macOS, use `shasum -a 256` if `sha256sum` is unavailable. Never run a leftover/partial file after a failed download.
