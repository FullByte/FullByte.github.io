---
date: 2023-12-22
modified: 2023-12-22
description: Contact details through DNS TXT records, plus my published OpenPGP public key.
tags:
- Personal
---

# Contact

Query DNS for TXT records of [0xfab1.net](https://0xfab1.net) to get some contact details and currently relevant pages I add content to:

Bash (requires `curl` and `jq`):

``` bash
set -o pipefail
curl --fail --silent --show-error -H 'accept: application/dns-json' \
  'https://cloudflare-dns.com/dns-query?name=0xfab1.net&type=TXT' |
  jq -er 'if .Status != 0 then error("DNS query failed") else .Answer[] | select(.type == 16) | .data end'
```

Windows PowerShell:

``` powershell
Resolve-DnsName -Name 0xfab1.net -Type TXT -ErrorAction Stop |
    Where-Object { $_.Type -eq 'TXT' } |
    ForEach-Object { $_.Strings -join '' }
```

A TXT record can contain multiple character strings; the PowerShell example joins the parts of each record. The DNS JSON result retains the quoted presentation of TXT data. DNS may also return unrelated TXT records, so not every result is a contact link.

## Mail

Send a mail, use [PGP](https://de.wikipedia.org/wiki/Pretty_Good_Privacy).

Email address in brainfuck:

This snippet assumes 8-bit wrapping cells.

``` Brainfuck
--[----->+<]>---.++++++++++++.-.++++++.+[->+++<]>++.++.-[--->+<]>--.-[->+++++<]>+.[---->+++<]>.[-->+++++<]>.[->+++<]>--.-----.+.[-->+<]>.---.--[-->+++++<]>.---------.[--->+<]>---.
```

Download public key. The primary fingerprint of the key published below is:

``` text
3829 D7FB 818E BF5E 801B 0F05 3EDE 3E4A DD75 6300
```

Verify the full fingerprint through a separate trusted channel before using it. Finding a key on a keyserver does not authenticate its owner. These command-line examples use Bash; on Windows use `curl.exe` instead of the PowerShell `curl` alias.

The Brainfuck snippet and the key's user ID use different email aliases. If your mail client does not match them automatically, select the verified key explicitly.

- From [Keybase](https://keybase.io): ```curl --fail --show-error --location --output 0xfab1-keybase.asc https://keybase.io/0xfab1/pgp_keys.asc```
- From [keys.mailvelope.com](https://keys.mailvelope.com/): <https://keys.mailvelope.com/pks/lookup?op=get&search=ten.1bafx0%400xfab1.net>
- From [keyserver.ubuntu.com](https://keyserver.ubuntu.com): ```gpg --keyserver hkps://keyserver.ubuntu.com --search-keys '3829D7FB818EBF5E801B0F053EDE3E4ADD756300'```
- by copying below text (or [download the file](0xfab1.net.pub.gpg.asc)):

Inspect a downloaded file with `gpg --show-keys --with-fingerprint 0xfab1-keybase.asc`; import it with `gpg --import 0xfab1-keybase.asc` only after verifying its fingerprint.

``` PGP
-----BEGIN PGP PUBLIC KEY BLOCK-----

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
zQ==
=dFbQ
-----END PGP PUBLIC KEY BLOCK-----
```
