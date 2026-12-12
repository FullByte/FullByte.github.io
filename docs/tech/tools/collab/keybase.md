---
date: 2023-12-22
modified: 2023-12-22
description: Import a PGP key into Keybase locally and understand the risks of optional encrypted private-key upload.
tags:
- Tech
- Tools
---

# Keybase

| What          | Where |
|---------------|-------|
| Official Page | <https://keybase.io/> |
| Source        | <https://github.com/keybase/client> |
| Download      | <https://keybase.io/download> |
| Install       | Follow the platform instructions on the download page. |

## Push your secret key

`keybase pgp import` requires a **secret/private PGP key**, uses it to sign the public key into your Keybase identity, and imports it into the local Keybase keyring. It is not merely a public-key upload command.

By default, the private key stays local. Prefer this unless you deliberately need server-side encrypted backup/synchronization:

``` sh
keybase pgp import -i ./privkey.asc
```

Use an existing protected export file, not a key copied into a shared directory or source repository. These examples use Bash paths; in PowerShell, use `.\privkey.asc`. Inspect the intended full fingerprint with GPG before selecting a key.

**Optional upload:** `--push-secret` sends a copy encrypted with your Keybase passphrase to Keybase's servers. The client explicitly warns that cracking that passphrase could recover the private key. A strong unique passphrase and independent offline backup remain important; this expands the key's exposure and is not required to link ordinary Keybase devices.

``` sh
keybase pgp import -i ./privkey.asc --push-secret
```

Or, in Bash, export only the chosen key directly from GPG without creating another export file. `pipefail` ensures an export failure is not hidden by the importer:

``` sh
set -o pipefail
gpg --armor --export-secret-keys YOUR_FULL_FINGERPRINT | keybase pgp import --push-secret
```

Do not use `--export-secret-keys` without a key selector, publish the output, or assume upload installs the key into GPG on every linked device. Keybase's keyring and the system GPG keyring are separate. See the current [command's documented behavior](https://github.com/keybase/client/blob/master/go/client/cmd_pgp_import.go) before choosing upload.
