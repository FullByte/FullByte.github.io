---
date: 2024-12-04
modified: 2026-12-10
description: Create NocoDB API tokens and insert records using curl, PowerShell or CMD.
tags:
- Tech
- Scripting
---

# NocoDB

## API Token and Table ID

Create a token under **Account Settings > API Tokens** (called **Tokens** in some versions), not Audit Log. See [API token management](https://nocodb.com/docs/product/account-settings/api-tokens). On deployments with scoped tokens, record creation requires record-write access to the relevant project. A token cannot grant more permissions than its creator has.

Find the table ID through the table's URL or its **Details > API Snippets** panel, depending on the NocoDB version. Use the internal ID, not the display name. Replace `yourtable`, `yourtoken`, the column names and the server URL in the examples below.

## Insert a Record with API v2

These examples retain the **v2 Data API** used by the original integration:

```text
POST /api/v2/tables/{tableId}/records
```

Record creation targets the table and requires write permission; it does not require a collaborative view. `offset`, `limit` and `where` are record-listing parameters, not part of this insert request.

### Linux with curl

```sh
curl --fail-with-body --request POST \
  --url 'https://data.0xfab1.net/api/v2/tables/yourtable/records' \
  --header 'xc-token: yourtoken' \
  --header 'Content-Type: application/json' \
  --data '{"Column1":"value1","Column2":"value2"}'
```

`--fail-with-body` (curl 7.76+) returns a nonzero exit code for HTTP errors while keeping the response body visible. For formatted JSON, pipe a successful response to `jq '.'`; check curl's exit status too when using a pipeline.

### Windows PowerShell with curl

Use `curl.exe` explicitly: Windows PowerShell 5.1's `curl` alias refers to `Invoke-WebRequest`. Send JSON through standard input to avoid native-command quote escaping differences:

```ps1
$body = @{ Column1 = 'value1'; Column2 = 'value2' } | ConvertTo-Json -Compress
$body | curl.exe --fail-with-body --request POST `
  --url 'https://data.0xfab1.net/api/v2/tables/yourtable/records' `
  --header 'xc-token: yourtoken' `
  --header 'Content-Type: application/json' `
  --data-binary '@-'
if ($LASTEXITCODE -ne 0) {
  throw "curl failed with exit code $LASTEXITCODE"
}
```

For non-ASCII field values in Windows PowerShell 5.1, set `$OutputEncoding = [System.Text.UTF8Encoding]::new()` before piping to curl, or use `Invoke-RestMethod` below.

### PowerShell with Invoke-RestMethod

```ps1
$body = @{ Column1 = 'value1'; Column2 = 'value2' } | ConvertTo-Json
Invoke-RestMethod `
  -Uri 'https://data.0xfab1.net/api/v2/tables/yourtable/records' `
  -Method POST `
  -Headers @{ 'xc-token' = 'yourtoken' } `
  -ContentType 'application/json; charset=utf-8' `
  -Body ([System.Text.Encoding]::UTF8.GetBytes($body)) `
  -ErrorAction Stop
```

`ConvertTo-Json` escapes field values; the UTF-8 byte array preserves non-ASCII text across PowerShell versions. `Invoke-RestMethod` parses JSON responses and reports unsuccessful HTTP status codes.

### CMD Calling Windows PowerShell

Constructing the JSON inside PowerShell avoids nested JSON quote escaping in CMD:

```cmd
powershell.exe -NoProfile -Command "$body = @{ Column1 = 'value1'; Column2 = 'value2' } | ConvertTo-Json; Invoke-RestMethod -Uri 'https://data.0xfab1.net/api/v2/tables/yourtable/records' -Method POST -Headers @{ 'xc-token' = 'yourtoken' } -ContentType 'application/json; charset=utf-8' -Body ([System.Text.Encoding]::UTF8.GetBytes($body)) -ErrorAction Stop"
```

## Current API Reference

The [current NocoDB API quickstart](https://nocodb.com/docs/apis) uses **v3**, with base and table IDs in the path and record values under `fields`. For example, list records with:

```sh
curl --fail-with-body \
  --header 'xc-token: yourtoken' \
  'https://data.0xfab1.net/api/v3/data/yourbase/yourtable/records'
```

V3 paths and payloads differ from v2; use the API snippets or reference matching your installed version instead of changing only the version number in a URL.
