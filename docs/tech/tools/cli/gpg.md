---
date: 2023-12-22
modified: 2023-12-22
description: Symmetric encryption, OpenPGP keys and signatures with GnuPG.
tags:
- Tech
- Tools
---

# GPG

| What          | Where |
|---------------|-------|
| Official Page | <https://gnupg.org/> |
| Source        | <https://gnupg.org/download/> (source archives) |
| Download      | <https://gnupg.org/download/>; Windows: <https://gpg4win.org/> |
| Install       | Debian/Ubuntu: `sudo apt install gnupg` |
| Documentation | <https://gnupg.org/documentation/manuals/gnupg/> |

## Using a symmetric cipher (AES 256) {#using-a-symmetric-cypher-aes-256}

Encrypt with a long, strong passphrase entered through GnuPG's prompt. Do not put real passphrases in command-line arguments or shell history. Encryption leaves the original plaintext file in place.

``` sh
gpg --symmetric --cipher-algo AES256 --output test.txt.gpg test.txt
```

Decrypt to a different file so the original is not overwritten:

``` sh
gpg --output test.decrypted.txt --decrypt test.txt.gpg
```

GnuPG may cache the symmetric passphrase; use `--no-symkey-cache` if you need to disable that cache.

## Email setup

Generate your own key, choosing an appropriate expiry and protecting the private key and revocation certificate. Email clients also need OpenPGP support/configuration.

``` sh
gpg --full-generate-key
```

List keys, then replace `YOUR_FULL_FINGERPRINT` with the complete fingerprint of the intended key. Short key IDs and email matches are not sufficient identity checks. Normally only the **public** key is needed for sharing or email setup.

``` sh
gpg --list-keys --with-fingerprint
KEY_FPR="YOUR_FULL_FINGERPRINT"
gpg --output mygpgkey_pub.asc --armor --export "$KEY_FPR"
```

Alternatively output the public key to the console: `gpg --armor --export "$KEY_FPR"`.

Copy and import the public key on another machine, checking the SSH host key before transfer:

``` sh
scp mygpgkey_pub.asc user@remotehost:~/
```

``` sh
gpg --import ~/mygpgkey_pub.asc
gpg --list-keys --with-fingerprint
```

Export the private key **only for an intentional backup or migration to a trusted machine**, not to give someone your email key. Protect the export with filesystem permissions (on Unix, use `umask 077` before exporting; on Windows, restrict the file ACL), even if the key already has a passphrase:

``` sh
gpg --output mygpgkey_sec.asc --armor --export-secret-keys "$KEY_FPR"
scp mygpgkey_sec.asc user@remotehost:~/
```

On that trusted destination:

``` sh
gpg --import ~/mygpgkey_sec.asc
gpg --list-secret-keys --with-fingerprint
rm -- ~/mygpgkey_sec.asc
```

Also remove unneeded export copies from the source after verifying the migration. Ordinary deletion is not guaranteed secure erasure, and does not remove copies from backups. Importing a key does not itself establish that a correspondent owns it.

## Key Server

Public Key Server Services

- <https://keys.mailvelope.com/>
- <https://keyserver.ubuntu.com>
- <http://pgp.mit.edu/> (historical HTTP service, not recommended for new setups)
- <https://keys.openpgp.org/>

Publishing a public key can disclose names and email addresses; keyservers may replicate data and may not support complete removal. Never upload a private key. `keys.openpgp.org` requires email verification to publish email identities; server policies differ.

``` sh
gpg --keyserver hkps://keyserver.ubuntu.com --send-keys "$KEY_FPR"
```

Search entry on Key Server

``` sh
gpg --keyserver hkps://keyserver.ubuntu.com --search-keys 'email@example.com'
```

Alternatively use the web interface, e.g. `https://keys.mailvelope.com/pks/lookup?op=get&search=email@example.com`. Verify the complete fingerprint over an independent trusted channel before trusting a result; HTTPS secures transport, not the claimed identity.

## Verify a signature

After obtaining and independently verifying the signer's public key:

``` sh
gpg --verify document.sig document.txt
```

A good signature proves integrity relative to that key, not that the contents are safe or true. For automation, check the exit status and verified signer rather than grepping a human-readable message.

## Empty file and no PW

`--store` creates an OpenPGP literal-data message. It is **not encryption or a signature**: armor is just a text representation and provides no confidentiality or authenticity. An empty file needs no passphrase because no encryption is being performed.

``` bash
(set -C; : > empty.txt) || exit 1
gpg --store --armor --output empty.txt.asc empty.txt
```

The first command refuses to overwrite an existing file; `touch` alone would not empty an existing file. This creates `empty.txt.asc`. A historical example of an armored message looked like this; bytes vary with the filename, timestamp and settings:

```sh
-----BEGIN PGP MESSAGE-----

owE7zZfEUZJaXKJXUlGSItEdCwA=
=LlM4
-----END PGP MESSAGE-----
```

Unpacking the stored message works too :)

```sh
gpg --output empty.restored.txt --decrypt empty.txt.asc
```

... and `empty.restored.txt` is empty again. This does not demonstrate passwordless encryption :)
