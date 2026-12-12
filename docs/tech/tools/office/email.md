---
date: 2023-12-22
modified: 2026-12-12
description: Services I use and like are listed here.
tags:
- Tech
- Tools
---

# Email

## Services

Services I use and like are listed here.

### Fastmail

[Fastmail](https://www.fastmail.com/) is a great email service.

Links to relevant Fastmail help pages:

- [Custom Domains with Fastmail](https://www.fastmail.help/hc/en-us/articles/360058753394)
- [General DNS information](https://www.fastmail.help/hc/en-us/articles/360060591113)
- [Setting up your domain: NS/MX](https://www.fastmail.help/hc/en-us/articles/1500000278002-Setting-up-your-domain-NS-MX)
- [Domain set up: MX only](https://www.fastmail.help/hc/en-us/articles/1500000280261-Domain-set-up-MX-only)
- [Manual DNS configuration](https://www.fastmail.help/hc/en-us/articles/360060591153)

### SendGrid

[SendGrid](https://sendgrid.com/) is an email API service.

Use a SendGrid API key with **Mail Send** permission, supplied through `SENDGRID_API_KEY` by your secret-management workflow. Do not put a real key in this page, source control or shell history. Replace the example addresses with a verified sender and an intended recipient before sending.

PowerShell 5.1/7 example using the [Mail Send API](https://www.twilio.com/docs/sendgrid/api-reference/mail-send/mail-send):

```ps1
if ([string]::IsNullOrWhiteSpace($env:SENDGRID_API_KEY)) {
    throw "Set SENDGRID_API_KEY before sending."
}
$From = "verified-sender@example.com"
$To = "recipient@example.com"
$Subject = "TEST"
$Body = "Hello from SendGrid."
$headers = @{ Authorization = "Bearer $env:SENDGRID_API_KEY" }

$jsonRequest = [ordered]@{
    personalizations = @(@{ to = @(@{ email = $To }) })
    from = @{ email = $From }
    subject = $Subject
    content = @(@{ type = "text/plain"; value = $Body })
} | ConvertTo-Json -Depth 10

$response = Invoke-WebRequest -UseBasicParsing -Uri "https://api.sendgrid.com/v3/mail/send" -Method Post -Headers $headers -ContentType "application/json; charset=utf-8" -Body ([System.Text.Encoding]::UTF8.GetBytes($jsonRequest)) -ErrorAction Stop
if ($response.StatusCode -ne 202) {
    throw "Unexpected SendGrid response: HTTP $($response.StatusCode)."
}
"Accepted by SendGrid (HTTP 202); delivery is not confirmed."
```

Bash/curl example (requires curl 7.76+ for `--fail-with-body`):

``` sh
: "${SENDGRID_API_KEY:?Set SENDGRID_API_KEY before sending}"

curl --fail-with-body --show-error --request POST \
  --url https://api.sendgrid.com/v3/mail/send \
  --header "Authorization: Bearer $SENDGRID_API_KEY" \
  --header 'Content-Type: application/json' \
  --write-out '\nHTTP %{http_code}\n' \
  --data '{"personalizations":[{"to":[{"email":"recipient@example.com"}]}],"from":{"email":"verified-sender@example.com"},"subject":"Hello world","content":[{"type":"text/plain","value":"Hello from curl."}]}'
```

HTTP **202** means accepted for processing, not delivered. Use SendGrid's activity/events to check delivery; do not blindly retry after an uncertain response, since a previously accepted request can create duplicate mail. Optional `cc`/`bcc` recipients belong in the relevant `personalizations` entry.

## DNS

Further helpful tools to check DNS settings

- [mxtoolbox](https://mxtoolbox.com)
- [straight2spam](https://straight2spam.xyz/)
- [mailhardener](https://www.mailhardener.com)
- [mail-tester](https://www.mail-tester.com)

### Mail

Correct DNS and authentication reduce spoofing and delivery problems, but do not guarantee inbox placement. The `0xfab1.net` records below are illustrative: use your provider's current instructions and actual sending/receiving domains, and create any report mailboxes before publishing records.

#### Basic Settings

These SRV records allow compatible clients to discover Fastmail settings; they do not route incoming mail or authenticate senders. Incoming delivery uses the domain's MX records. A target of `.` with port 0 announces that the indicated service is unavailable.

``` txt
SRV _submission._tcp.0xfab1.net 0 0 0 .
SRV _submissions._tcp.0xfab1.net 0 1 465 smtp.fastmail.com
SRV _imap._tcp.0xfab1.net 0 0 0 .
SRV _imaps._tcp.0xfab1.net 0 1 993 imap.fastmail.com
SRV _pop3._tcp.0xfab1.net 0 0 0 .
SRV _pop3s._tcp.0xfab1.net 10 1 995 pop.fastmail.com
SRV _jmap._tcp.0xfab1.net 0 1 443 api.fastmail.com
```

CardDAV auto-discovery: Allows CardDAV clients to automatically find the correct settings for your account.

``` txt
SRV _carddav._tcp.0xfab1.net 0 0 0 .
SRV _carddavs._tcp.0xfab1.net 0 1 443 carddav.fastmail.com
```

CalDAV auto-discovery: Allows CalDAV clients to automatically find the correct settings for your account.

``` txt
SRV _caldav._tcp.0xfab1.net 0 0 0 .
SRV _caldavs._tcp.0xfab1.net 0 1 443 caldav.fastmail.com
```

#### Authentic sender

##### BIMI (logo)

BIMI (Brand Indicators for Message Identification) can display a domain's logo in supporting mail clients. It requires aligned DMARC authentication with an enforcing `quarantine` or `reject` policy, a compliant SVG Tiny PS logo served over HTTPS, and any receiver-specific certification requirements. Gmail, for example, requires a [Verified Mark Certificate or Common Mark Certificate](https://support.google.com/a/answer/10911320). A TXT record alone does not guarantee a logo or inbox delivery.

Some receiver checklists still reference the legacy `pct=100` requirement; `pct` is historical in the current DMARC specification below. Check the target receiver's interoperability requirements.

DNS Settings:

``` txt
Record Type: TXT
Host : default._bimi
Value: v=BIMI1;l=https://0xfab1.net/logo.svg;
```

##### DMARC (validate email)

Domain-based Message Authentication, Reporting and Conformance ([DMARC, RFC 9989](https://datatracker.ietf.org/doc/html/rfc9989), which obsoletes RFC 7489) ties SPF/DKIM authentication to the visible `From` domain through alignment. DMARC passes when **at least one** authenticated SPF or DKIM identifier aligns; both do not have to pass. It also allows domain owners to request aggregate (`rua`) and message-specific failure (`ruf`) reports.

DNS Settings:

``` txt
Record Type: TXT
Host : _dmarc 
Value: v=DMARC1; p=none; rua=mailto:aggregate@0xfab1.net;
```

**Version** (v tag):

- `v=DMARC1` identifies a DMARC record and must be the first tag.

**Email information** (rua/ruf tag):

- `rua` requests aggregate reports; reporting is not guaranteed.
- Optional `ruf=mailto:forensic@0xfab1.net` requests detailed failure reports, which many receivers do not send. These can expose message data; assess privacy and retention before enabling them.

Report addresses outside the policy domain can require authorization records at the receiving report domain. Publishing an address alone does not set up a report collector.

**DMARC policy** (p tag):

- Monitor (`p=none`): requests no DMARC-specific handling preference. Use reports to inventory legitimate senders; receivers can still reject or classify mail as spam under their own rules.
- Quarantine (`p=quarantine`): expresses that failing mail is suspicious, commonly resulting in spam-folder placement.
- Reject (`p=reject`): expresses that failing mail is unauthorized, commonly resulting in SMTP rejection. Audit legitimate services and forwarding before enforcing it.

Receivers apply their own handling policies; none of these settings guarantees a particular delivery result.

**Historical percentage / current test mode**:

RFC 7489 allowed `pct=0` through `pct=100` (default 100), but operational behavior was inconsistent. RFC 9989 removes `pct` and introduces `t` (default `n`). Under the new specification, `t=y` requests a one-level reduction in handling: quarantine becomes none, and reject becomes quarantine. Older receivers may ignore `t`; it is not a portable percentage-based rollout. Start with `p=none` when you need broadly compatible monitoring.

**Alignment mode** (adkim/aspf tag):

`adkim` and `aspf` independently select relaxed (`r`, the default) or strict (`s`) alignment. Relaxed alignment compares organizational domains determined during DMARC policy discovery; strict alignment requires an exact domain match.

- DKIM: compares the authenticated signature's `d=` domain with the visible `From` domain, not entire email addresses.
- SPF: compares the authenticated SMTP envelope-sender (`MAIL FROM`) domain with the visible `From` domain; for an empty envelope sender, SPF uses the HELO identity. `Return-Path` often reflects the envelope sender but is not the identity to trust as an arbitrary supplied header.

**Forensic options** (fo tag)

Requests conditions for failure reports when `ruf` is present; receivers may decline to send them:

- `fo=0` (default): all underlying mechanisms fail to produce an aligned pass.
- `fo=1`: any underlying mechanism fails to produce an aligned pass.
- `fo=d`: a DKIM signature fails verification, regardless of alignment.
- `fo=s`: SPF fails authentication, regardless of alignment.

##### MTA-STS (mitigates MitM Attacks)

[MTA-STS](https://datatracker.ietf.org/doc/html/rfc8461) lets supporting senders require authenticated TLS and approved MX hosts for delivery to your domain. It reduces SMTP downgrade and man-in-the-middle risks after successful policy discovery/caching; it is not end-to-end message encryption.

DNS entry at `_mta-sts.0xfab1.net`, not `_dmarc`:

``` txt
Record Type: TXT
Host : _mta-sts
Value: v=STSv1; id=20220202T000000;
```

Serve the policy at the exact path <https://mta-sts.0xfab1.net/.well-known/mta-sts.txt> with a valid publicly trusted HTTPS certificate:

``` txt
version: STSv1
mode: testing
mx: in1-smtp.messagingengine.com
mx: in2-smtp.messagingengine.com
max_age: 604800
```

Use MX names matching your actual published records, including any provider-specific regional configuration. Start with `testing`, inspect reports, and change to `enforce` only after verifying delivery and certificates. Change the DNS `id` whenever the policy changes. Policies can remain cached for `max_age`, so plan rollback before enforcement.

##### TLS-RPT (secure email delivery)

[SMTP TLS Reporting](https://datatracker.ietf.org/doc/html/rfc8460) (sometimes abbreviated as TLS-RPT) is a reporting standard for secure email delivery. SMTP TLS reporting is especially valuable in combination with MTA-STS, as enforced mode in MTA-STS will result in undeliverable email if there is a problem with TLS.

TLS-RPT requests reports from supporting senders; it does not enforce TLS by itself. Configure a working report mailbox or collector:

``` txt
Record Type: TXT
Host : _smtp._tls
Value: v=TLSRPTv1; rua=mailto:tlsrpt@0xfab1.net;
```

##### SPF (prevent spoofing)

SPF authorizes sending IP addresses for the SMTP envelope-sender domain (or HELO for an empty envelope sender), not directly the visible `From` address. Example for a domain sending exclusively through Fastmail:

``` txt
Record Type : TXT
Host : @
Value: v=spf1 include:spf.messagingengine.com -all
```

Publish only one SPF TXT record at each name. Add all legitimate sending services before using `-all`; Fastmail's general documentation uses `?all` (neutral) instead. Avoid unnecessary `a`/`mx` authorizations and stay within SPF's ten DNS-querying mechanism/modifier limit. If you also use SendGrid, configure its generated domain-authentication records rather than assuming Fastmail's include authorizes it.

##### DKIM (validate email)

[DKIM](https://datatracker.ietf.org/doc/html/rfc6376) ([DomainKeys Identified Mail](https://dkim.org/)) authenticates a signing domain and checks the integrity of selected headers and the signed body content. It does not prove the identity of the human sender or guarantee that a message is trustworthy.

DKIM is set with a private/public key pairing.

- Your provider signs outgoing mail with a private key.
- The `DKIM-Signature` supplies a signing domain (`d=`) and selector (`s=`).
- Receivers retrieve the public key from `selector._domainkey.domain` and cryptographically verify the signature and body hash. A provider may use a CNAME to its managed TXT key record.

For Fastmail, use the three provider-prescribed `fm1`, `fm2` and `fm3` selector CNAMEs from its domain setup page; do not copy another domain's key or invent a single fixed selector.
