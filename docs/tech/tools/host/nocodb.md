---
date: 2023-12-22
modified: 2025-09-05
description: Version-specific SQL Server TLS connection notes and shell-correct NocoDB v2 record creation.
tags:
- Tech
- Tools
---

# NocoDB

The following screenshots describe a **historical NocoDB SQL Server connector/UI**. Check your release's supported external databases first: [current data-source documentation](https://nocodb.com/docs/product/integrations/data-sources/connect-to-data-source) describes PostgreSQL/MySQL, so do not assume this MSSQL workflow exists in every version.

For a version supporting Azure SQL/SQL Server, fill out the connection details and configure the driver's encryption option as a JSON **boolean**:

```json
{"encrypt": true}
```

Put it in the options location required by that connector/version; this is an option fragment, not a complete connection object.

![NocoDB](_nocodb1.webp)

In the old "Edit connection JSON" UI, change `"encrypt": "true"` to `"encrypt": true` if the UI serialized it as a string. Do **not** remove quotes from other string fields or assume every current release has this bug.

![NocoDB](_nocodb2.webp)

Encryption alone does not guarantee a successful connection. Verify the server name, certificate trust, firewall/network access, credentials and database permissions; do not bypass certificate verification as a general fix.

## API

Create a token under **Account Settings > API Tokens**, not Audit Log; menu placement varies by version. See [token guidance](https://nocodb.com/docs/product/account-settings/api-tokens), choose the narrowest available permissions, and store it securely. Fine-grained scoping/expiration availability depends on the edition.

The following examples target the **v2 data API** (`xc-token` header), not newer API versions automatically. Use your table's API snippets/reference to obtain the actual table ID and field names. Creating records requires write permissions, not a blanket requirement for a collaborative view. `offset`, `limit`, `where` and `viewId` are unnecessary for these POST examples.

Set `NOCODB_TOKEN` securely in the calling environment. Replace `domain.tld` and `mytableid` with your own server/table; never put a real token in a committed example.

LINUX with curl (Bash; curl 7.76+):

```sh
curl --fail-with-body --request POST \
  --url 'https://domain.tld/api/v2/tables/mytableid/records' \
  --header "xc-token: ${NOCODB_TOKEN:?Set NOCODB_TOKEN securely}" \
  --header 'Content-Type: application/json' \
  --data '{"Title":"TitleValue","GamePage":"InputValue"}'
```

For the Windows file-based examples, create `payload.json` in your workspace and save it as UTF-8:

```json
{"Title":"TitleValue","GamePage":"InputValue"}
```

WINDOWS with curl.exe in **CMD**:

```cmd
curl.exe --fail-with-body --request POST --url "https://domain.tld/api/v2/tables/mytableid/records" --header "xc-token: %NOCODB_TOKEN%" --header "Content-Type: application/json" --data-binary "@payload.json"
```

The same file avoids native-command JSON quoting differences in **PowerShell**:

```ps1
curl.exe --fail-with-body --request POST --url 'https://domain.tld/api/v2/tables/mytableid/records' --header "xc-token: $env:NOCODB_TOKEN" --header 'Content-Type: application/json' --data-binary '@payload.json'
```

WINDOWS with PowerShell using Invoke-RestMethod

```ps1
if (-not $env:NOCODB_TOKEN) { throw 'Set NOCODB_TOKEN securely first.' }
$payload = @{ Title = 'TitleValue'; GamePage = 'InputValue' } | ConvertTo-Json
Invoke-RestMethod -Uri 'https://domain.tld/api/v2/tables/mytableid/records' -Method POST -Headers @{ 'xc-token' = $env:NOCODB_TOKEN } -ContentType 'application/json; charset=utf-8' -Body $payload -ErrorAction Stop
```

WINDOWS with CMD triggering PowerShell

```cmd
powershell.exe -NoProfile -Command "Invoke-RestMethod -Uri 'https://domain.tld/api/v2/tables/mytableid/records' -Method POST -Headers @{ 'xc-token' = $env:NOCODB_TOKEN } -ContentType 'application/json; charset=utf-8' -InFile 'payload.json' -ErrorAction Stop"
```

Inspect the response/error; do not blindly retry POST after a timeout because the first request may already have created the record. These examples are alternatives, not commands to run successively on the same data.
