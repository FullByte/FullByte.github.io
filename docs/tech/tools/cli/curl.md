---
date: 2023-12-22
modified: 2026-12-11
description: curl examples for checked downloads, authentication, SMTP, WebDAV, JSON requests, headers, and timing.
tags:
- Tech
- Tools
---

# curl

| What          | Where                                                                |
|---------------|----------------------------------------------------------------------|
| Official Page | <https://curl.se/>                                                   |
| Source        | <https://github.com/curl/curl>                                       |
| Download      | <https://github.com/curl/curl/releases>                              |
| Docker        | <https://hub.docker.com/r/curlimages/curl>                           |
| Docs          | <https://everything.curl.dev> or <https://curl.se/docs/manpage.html> |
| Book          | <https://curl.se/docs/>                                              |
| Windows       | `scoop install curl`                                                 |
| Ubuntu        | `sudo apt -y install curl`                                           |

Unless labelled otherwise, multiline examples use **Bash/POSIX shell syntax**, not PowerShell/CMD. On Windows, use `curl.exe` to select the native client explicitly and adapt shell quoting/continuations as needed.

curl normally treats HTTP 4xx/5xx responses as completed transfers. Use `--fail` (or `--fail-with-body`, curl 7.76+) and `--show-error` when failures must be visible. Set suitable connection/overall timeouts for automation. Keep certificate verification enabled; `-k`/`--insecure` is not a normal fix for TLS errors.

## Downloading Files

Simple download

```sh
curl --fail --show-error -O https://example.com/file.zip
```

Download with output filename

```sh
curl --fail --show-error -o myfile.zip https://example.com/file.zip
```

Use -L to follow redirects:

```sh
curl --fail --show-error -L --proto '=https' --proto-redir '=https' https://example.com
```

`-O` uses the filename from the URL; `-o` selects a local name. Downloads can overwrite existing files, and interrupted transfers may leave partial output. Use fresh destinations and verify expected checksums/signatures; a successful HTTP download does not validate the file. The redirect options above disallow a downgrade to HTTP.

## Authentication

Use HTTPS for Basic authentication and let curl prompt for the password rather than placing it in shell history/process arguments:

``` sh
curl --fail --show-error --user username https://staging.example.com/
```

## Send Mail

Gmail no longer supports its old "less secure apps" setting. Prefer OAuth-capable applications; for this SMTP example, use an [App Password](https://support.google.com/accounts/answer/185833) **if your account permits one**. It requires 2-Step Verification and may be unavailable under organisation/security policies. Enter it at curl's password prompt, not in the command:

``` sh
curl --ssl-reqd --crlf --url 'smtps://smtp.gmail.com:465' \
--user 'username@gmail.com' \
--mail-from 'username@gmail.com' \
--mail-rcpt 'john@example.com' \
--upload-file mail.txt
```

mail.txt file contents:

``` txt
From: "User Name" <username@gmail.com>
To: "John Smith" <john@example.com>
Subject: This is a test

Hi John,
I’m sending this mail with curl thru my gmail account.
Bye!
```

For unattended HTTP requests, [--netrc-file](https://everything.curl.dev/usingcurl/netrc) avoids credentials in command arguments, but stores them **as plaintext in a file**. Restrict access (`chmod 600 ~/.netrc` on Unix; appropriate file ACLs on Windows), keep it out of Git, and do not enable verbose/trace logging with secrets.

Example:

``` sh
curl --fail --show-error --netrc-file "$HOME/.netrc" https://staging.example.com/
```

``` txt
machine staging.example.com
login username
password REPLACE_WITH_YOUR_SECRET
```

## WebDAV

Create directories on WebDAV:

``` sh
curl --fail --show-error -X MKCOL 'https://dav.example.com/uploads/nested_folder1' --user username
```

The parent collection must already exist unless the server supports a separate recursive operation. A collection name is not a local filesystem path.

Upload a file via WebDAV:

``` sh
curl --fail --show-error -T file.txt 'https://dav.example.com/uploads/file.txt' --user username
```

Upload files recursively (**Bash, Python 3, and `find` required**; remote directories must already exist). Review the folder first: `find` includes hidden files and does not honour `.gitignore`. Keep credentials/secrets outside the upload tree. Configure the WebDAV host's credentials in the protected `.netrc` file first. Encode relative paths so spaces, `#`, `?`, and non-ASCII filenames do not change the URL:

``` bash
set -o pipefail
cd local_folder_to_upload || exit 1
base_url='https://dav.example.com/uploads'
find . -type f -print0 |
while IFS= read -r -d '' file; do
  remote_path=$(python3 -c 'import sys; from urllib.parse import quote; print(quote(sys.argv[1], safe="/"))' "${file#./}") || exit 1
  curl --fail --show-error --netrc-file "$HOME/.netrc" \
    --upload-file "$file" "$base_url/$remote_path" || exit 1
done
```

## Random Examples

### Check network range

Example to query AbuseIPDB's **check-block** endpoint for reports on a `/24` range in the last 3 days. `203.0.113.0/24` is a documentation-only range; replace it with the actual network you intend to query. Set `ABUSEIPDB_KEY` from your secret store first. API access/rate limits depend on your plan.

``` sh
: "${ABUSEIPDB_KEY:?Set ABUSEIPDB_KEY first}"
set -o pipefail
DAYS=3
curl --fail --silent --show-error -G "https://api.abuseipdb.com/api/v2/check-block" \
  --data-urlencode "network=203.0.113.0/24" \
  -d "maxAgeInDays=$DAYS" \
  -H "Key: ${ABUSEIPDB_KEY}" \
  -H "Accept: application/json" \
  | jq -e '.data.reportedAddress'
```

`pipefail` keeps a failed curl request from being hidden by the pipeline's last command. Reported addresses are reputation data, not a definitive verdict on a host. See the [API documentation](https://docs.abuseipdb.com/#check-block-endpoint).

If you don't have jq installed:

- Ubuntu: `sudo apt install jq`
- Windows: `scoop install jq`

### Inspect headers

`-I` sends a **HEAD request**, not a GET with its body hidden. Servers may handle HEAD differently or reject it:

``` sh
curl --fail --show-error -I http://localhost:3000/posts
```

or a verbose setting:

``` sh
curl --fail --show-error -v http://localhost:3000/posts
```

`-v` is diagnostic output, not a headers-only request; it can reveal sensitive headers. To inspect headers from an actual GET, use `curl --fail --show-error --dump-header - --output /dev/null http://localhost:3000/posts` (use `NUL` instead of `/dev/null` in native Windows commands).

### Request JSON

Query a website e.g. request a JSON response from cloudflare-dns.com on TXT records of the domain 0xfab1.net

``` sh
curl --fail --silent --show-error -H 'accept: application/dns-json' 'https://cloudflare-dns.com/dns-query?name=0xfab1.net&type=TXT'
```

The `Accept` header requests a representation; it does not force an arbitrary server to return JSON. Check the HTTP status, content type, and response body.

### Send JSON

This command sends a POST request with JSON data.

``` sh
curl --fail --show-error https://api.example.com/posts \
-H 'Content-Type: application/json' \
-d '{"title":"Hello","body":"Curl"}'
```

`-d` already selects POST. Use `--data-binary @payload.json` when a JSON file's contents must be sent without `-d`'s file-input newline handling. Supported curl versions also offer `--json` to set JSON headers automatically.

### Timing

This command measures the performance of a request.

It shows:

- DNS lookup time (time_namelookup)
- Time from start until the TCP connection completes (time_connect, including earlier lookup time)
- Total request duration (time_total)

The response body is ignored (-o /dev/null).

``` sh
curl --fail --show-error -w "@-" -o /dev/null -s "https://example.com" <<'EOF'
time_namelookup: %{time_namelookup}\n
time_connect: %{time_connect}\n
time_total: %{time_total}\n
EOF
```

These values are cumulative milestones, not independent phases. For an HTTPS request, `%{time_appconnect}` gives the TLS-completion milestone; subtract earlier milestones to estimate phase durations. Redirects, reuse, and proxies affect interpretation.

### Using a proxy

Route the request through a proxy server (`http://proxyserver:port`).
This is useful for approved debugging or accessing networks through a configured proxy. A proxy can see connection metadata and any unencrypted HTTP traffic; it is not automatically an anonymity service.

``` sh
curl --fail --show-error -x http://proxy.example.com:8080 https://example.com
```

### More

- [Use curl with ssl](https://curl.se/docs/sslcerts.html)

## Is cURL in PowerShell an alias or the real deal?

On Windows, running `curl` in PowerShell might not always do what you expect. That’s because older versions of PowerShell define `curl` as an alias for `Invoke-WebRequest`, while modern Windows also ships with the real cURL executable. To avoid confusion, here’s a simple PowerShell snippet to check exactly what `curl` points to in your session:

```ps1
$curlCmd = Get-Command curl -ErrorAction SilentlyContinue

if ($null -eq $curlCmd) {
    Write-Output "'curl' is not available in your PATH."
}
elseif ($curlCmd.CommandType -eq 'Alias') {
    Write-Output "'curl' is a PowerShell alias for '$($curlCmd.Definition)'."
}
elseif ($curlCmd.CommandType -eq 'Application') {
    Write-Output "'curl' is the real executable located at: $($curlCmd.Source)"
}
else {
    Write-Output "Unexpected command type: $($curlCmd.CommandType)"
}
```

Prefer calling `curl.exe` directly; there is no need to alter your shell aliases:

```ps1
curl.exe --version
```

If you deliberately want to remove an existing alias for the current session, first confirm that it exists. This can affect scripts expecting `Invoke-WebRequest`:

``` ps1
if (Test-Path Alias:curl) {
    Remove-Item Alias:curl
}
```
