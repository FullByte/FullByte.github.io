---
date: 2023-12-22
modified: 2026-12-11
description: HTTP status codes, SMTP and SMB references, and RFC 3161 timestamp requests and verification.
tags:
- Tech
- Standards
---

# Protocols

## HTTP

### Return Codes

HTTP status codes, checked against the [IANA registry](https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml) on December 11, 2026. RFC 9110 supersedes the older HTTP semantics references used here. The number determines the status; descriptive phrases are not a reliable parsing interface and are not transmitted as reason phrases in HTTP/2 or HTTP/3.

The classes are informational (1xx), success (2xx), redirection (3xx), client error (4xx), and server error (5xx). A `202 Accepted` response does not mean processing has completed.

| Code | Message | Reference |
| ---- | ------- | --------- |
| 100 | Continue | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 101 | Switching Protocols | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 102 | Processing | [RFC 2518](https://www.rfc-editor.org/rfc/rfc2518) |
| 103 | Early Hints | [RFC 8297](https://www.rfc-editor.org/rfc/rfc8297) |
| 104 | Upload Resumption Supported (temporary) | [Resumable uploads draft](https://datatracker.ietf.org/doc/html/draft-ietf-httpbis-resumable-upload-05) |
| 200 | OK | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 201 | Created | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 202 | Accepted | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 203 | Non-Authoritative Information | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 204 | No Content | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 205 | Reset Content | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 206 | Partial Content | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 207 | Multi-Status | [RFC 4918](https://www.rfc-editor.org/rfc/rfc4918) |
| 208 | Already Reported | [RFC 5842](https://www.rfc-editor.org/rfc/rfc5842) |
| 226 | IM Used | [RFC 3229](https://www.rfc-editor.org/rfc/rfc3229) |
| 300 | Multiple Choices | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 301 | Moved Permanently | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 302 | Found | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 303 | See Other | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 304 | Not Modified | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 305 | Use Proxy | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 306 | (Unused) | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 307 | Temporary Redirect | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 308 | Permanent Redirect | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 400 | Bad Request | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 401 | Unauthorized | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 402 | Payment Required | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 403 | Forbidden | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 404 | Not Found | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 405 | Method Not Allowed | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 406 | Not Acceptable | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 407 | Proxy Authentication Required | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 408 | Request Timeout | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 409 | Conflict | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 410 | Gone | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 411 | Length Required | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 412 | Precondition Failed | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 413 | Content Too Large | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 414 | URI Too Long | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 415 | Unsupported Media Type | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 416 | Range Not Satisfiable | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 417 | Expectation Failed | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 418 | (Unused) | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 421 | Misdirected Request | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 422 | Unprocessable Content | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 423 | Locked | [RFC 4918](https://www.rfc-editor.org/rfc/rfc4918) |
| 424 | Failed Dependency | [RFC 4918](https://www.rfc-editor.org/rfc/rfc4918) |
| 425 | Too Early | [RFC 8470](https://www.rfc-editor.org/rfc/rfc8470) |
| 426 | Upgrade Required | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 428 | Precondition Required | [RFC 6585](https://www.rfc-editor.org/rfc/rfc6585) |
| 429 | Too Many Requests | [RFC 6585](https://www.rfc-editor.org/rfc/rfc6585) |
| 431 | Request Header Fields Too Large | [RFC 6585](https://www.rfc-editor.org/rfc/rfc6585) |
| 451 | Unavailable For Legal Reasons | [RFC 7725](https://www.rfc-editor.org/rfc/rfc7725) |
| 500 | Internal Server Error | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 501 | Not Implemented | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 502 | Bad Gateway | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 503 | Service Unavailable | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 504 | Gateway Timeout | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 505 | HTTP Version Not Supported | [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) |
| 506 | Variant Also Negotiates | [RFC 2295](https://www.rfc-editor.org/rfc/rfc2295) |
| 507 | Insufficient Storage | [RFC 4918](https://www.rfc-editor.org/rfc/rfc4918) |
| 508 | Loop Detected | [RFC 5842](https://www.rfc-editor.org/rfc/rfc5842) |
| 510 | Not Extended (OBSOLETED) | [RFC 2774](https://www.rfc-editor.org/rfc/rfc2774) |
| 511 | Network Authentication Required | [RFC 6585](https://www.rfc-editor.org/rfc/rfc6585) |

`104` is a temporary registration, currently expiring on **November 13, 2027**, not a finalized HTTP standard. `305` is deprecated, `306` is unused, and `402` remains reserved for future use. `418` is reserved as unused by HTTP semantics; the historical **"I'm a teapot"** joke comes from [RFC 2324](https://www.rfc-editor.org/rfc/rfc2324).

Despite its label, `401` means the request lacks valid authentication credentials and requires a `WWW-Authenticate` challenge. `403` means the server understood the request but refuses it; it is not simply a synonym for an expired login. `307` and `308` preserve the request method when redirecting.

Animal friendly status code responses:

- <https://httpstatusdogs.com/>
- <https://http.cat/>

## SMTP

SMTP replies use three-digit codes, such as `250` or `550`. Enhanced status codes such as `5.1.1` are a separate, more detailed classification; do not interpret them as HTTP statuses.

<https://www.iana.org/assignments/smtp-enhanced-status-codes/smtp-enhanced-status-codes.xhtml>

<https://en.wikipedia.org/wiki/List_of_SMTP_server_return_codes>

## SMB

The following reference describes legacy CIFS/SMB1, not modern SMB2/SMB3:

<https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-cifs/8f11e0f3-d545-46cc-97e6-f00569e3e1bc>

For SMB2/SMB3, see the [MS-SMB2 specification](https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-smb2/).

## Timestamp

[RFC 3161](https://www.rfc-editor.org/rfc/rfc3161) defines a Time-Stamp Protocol (TSP) in which a Time Stamping Authority (TSA) signs a message imprint (a hash) and a time. A verified token can support evidence that the corresponding data existed no later than that time; it does not by itself prove who created the data or its exact creation time.

TCP port **318** is registered for `pkix-timestamp`. Many providers instead transport RFC 3161 requests over HTTP or HTTPS, commonly on ports 80 or 443. Use the provider's documented endpoint, authentication method, policy, and trust certificates rather than assuming port 318 is open.

## Test Timestamp server

A connection test only checks reachability, not whether a valid timestamp can be issued. Replace the reserved example hostname with your provider's hostname and use its documented port.

- Windows PowerShell: `Test-NetConnection -ComputerName tsa.example.com -Port 318`
- Linux: `nc -zv tsa.example.com 318`

### No Auth

Use this **PowerShell** example only with a provider that permits unauthenticated requests. Replace the reserved example URL with the actual TSA endpoint. OpenSSL and `curl.exe` must be installed; `curl.exe` avoids the `curl` alias in Windows PowerShell. The request sends a hash, not the document itself.

``` powershell
$ErrorActionPreference = 'Stop'
$tsaUrl = 'https://tsa.example.com/'
Set-Content -Path sample.txt -Value 'Test data for timestamping' -Encoding ascii
openssl ts -query -data sample.txt -sha256 -cert -out request.tsq
if ($LASTEXITCODE -ne 0) { throw 'Timestamp request generation failed' }
curl.exe --fail-with-body --silent --show-error --header "Content-Type: application/timestamp-query" --header "Accept: application/timestamp-reply" --data-binary "@request.tsq" "$tsaUrl" --output response.tsr
if ($LASTEXITCODE -ne 0) { throw 'Timestamp HTTP request failed' }
openssl ts -reply -in response.tsr -text
if ($LASTEXITCODE -ne 0) { throw 'Timestamp response decoding failed' }
```

OpenSSL includes a nonce by default; retaining it allows verification that the response corresponds to this request. A decoded `granted` or `grantedWithMods` status indicates a token was issued, but **decoding is not signature verification**. Inspect any granted-with-modifications policy changes.

Successful responses contain a timestamp, serial number, and message imprint. These values are server-specific, not fixed sample output.

If authentication is required, the HTTP response might instead contain an error page such as this historical D-Trust response:

``` html
<HTML><BODY>
Missing basic authentication in the received HTTP POST with Content-Type application/timestamp-query.
</BODY></HTML>
```

Trying to decode an HTML error page as a DER timestamp response can produce ASN.1 `wrong tag` errors. Check the HTTP status and response content type before treating such an error as a corrupt timestamp.

### With Auth

Authentication is provider-specific. If your provider uses HTTP Basic authentication, supply the username without embedding the password in the command; curl prompts for it. Use HTTPS and the endpoint supplied with your account.

``` powershell
curl.exe --fail-with-body --silent --show-error --header "Content-Type: application/timestamp-query" --header "Accept: application/timestamp-reply" --user "my_id" --data-binary "@request.tsq" "$tsaUrl" --output response.tsr
if ($LASTEXITCODE -ne 0) { throw 'Authenticated timestamp HTTP request failed' }
```

Some services, including D-Trust offerings, may use client-certificate authentication rather than this example. Follow the [provider's product documentation](https://www.d-trust.net/files/dokumente/pdf/product_sheet_qualified_time_stamps.pdf); do not assume its service is anonymous or always uses Basic authentication.

### Verify the response

Obtain the trusted TSA root certificates and intermediate certificates through the provider's documented trust process. The filenames below are placeholders for those PEM bundles.

``` powershell
openssl ts -verify -queryfile request.tsq -in response.tsr -CAfile tsa-roots.pem -untrusted tsa-intermediates.pem
if ($LASTEXITCODE -ne 0) { throw 'Timestamp verification failed' }
```

Expect `Verification: OK`. Verification checks the response against the request, including its message imprint and nonce, and validates the signature and certificate chain. Applicable trust policy, revocation checks, and long-term archival validation still need to be handled for the intended use.

Reference: [OpenSSL `ts` command](https://docs.openssl.org/3.6/man1/openssl-ts/).
