---
date: 2023-12-22
modified: 2025-07-28
description: IPFS content addressing, availability and sharing encrypted files with Kubo.
tags:
- Tech
- Tools
---

# IPFS

IPFS (InterPlanetary File System) is a peer-to-peer protocol for content-addressed storage and retrieval. A content identifier (CID) identifies encoded data, rather than a particular server location; it is not necessarily the plain file's SHA-256 hash.

Content remains retrievable only while reachable providers retain its blocks. IPFS does not automatically guarantee replication or permanent storage. Pinning protects data from a node's local garbage collection, not from that node going offline; keep backups and arrange additional providers where needed.

| What          | Where                                      |
|---------------|--------------------------------------------|
| Official Page | <https://ipfs.io/>                         |
| Documentation | <https://docs.ipfs.tech/>                  |
| Source        | <https://github.com/ipfs> (projects); <https://github.com/ipfs/kubo> (CLI) |
| Download      | <https://github.com/ipfs/kubo/releases> (formerly go-ipfs) |

These examples use Kubo's `ipfs` CLI. Initialize a **new** repository once as your normal user; skip initialization for an existing repository:

``` sh
ipfs init
```

Start the daemon in another terminal and keep it running for network operations:

``` sh
ipfs daemon
```

Keep the administrative RPC API (normally port 5001) on loopback; never expose it directly to the public internet.

IPFS is not an anonymity or access-control system. Transport encryption does not encrypt stored content or hide public provider/CID metadata. Encrypt sensitive data **before** adding it, and remember that removing a local pin cannot remove other people's copies.

## Find Peers

This looks up a PeerID, not a file CID. The historical example peer may be offline; replace it with a peer you actually want to find.

``` sh
ipfs dht findpeer QmYtQ3iJi5RAQYxWJLts7xN1dRNK2n258QEXk4N1eLMZFM
```

## Share encrypted files with IPFS

The **recipient** generates a key pair and exports only the public key. Replace `YOUR_FULL_FINGERPRINT` with the complete fingerprint shown by GnuPG; see the [GPG guide](gpg.md) for key protection and verification.

``` sh
gpg --full-generate-key
gpg --list-keys --with-fingerprint
RECIPIENT_FPR="YOUR_FULL_FINGERPRINT"
gpg --output pubkey.asc --armor --export "$RECIPIENT_FPR"
```

The **sender** imports that public key and verifies its complete fingerprint over an independent trusted channel:

``` sh
gpg --import pubkey.asc
gpg --list-keys --with-fingerprint
```

Encrypt for that verified recipient, then add only the ciphertext. The original PDF remains on disk. `ipfs add` pins locally by default, but does not arrange permanent remote replicas.

``` bash
set -e
RECIPIENT_FPR="YOUR_VERIFIED_RECIPIENT_FINGERPRINT"
gpg --output 0xfab1.pdf.gpg --encrypt --recipient "$RECIPIENT_FPR" 0xfab1.pdf
CID=$(ipfs add -Q 0xfab1.pdf.gpg)
printf '%s\n' "$CID"
```

Share the exact returned CID. The **recipient**, who has the matching private key, retrieves and decrypts to a different filename:

``` bash
set -e
CID="PASTE_THE_CID_RETURNED_BY_ADD"
ipfs get "$CID" --output downloaded.pdf.gpg
gpg --output 0xfab1.decrypted.pdf --decrypt downloaded.pdf.gpg
```

CIDv0 strings such as the old `QmYqSCWuzG8cYo4MFQzqKcC14ct4ybAWyrAc9qzdJaFYTL` example are case-sensitive; changing letter case changes the identifier. Use fresh output names rather than overwriting an original PDF.

## Fleek

The setup documented here uses [Fleek](https://fleek.co/) to host [0xfab1.net on IPFS](https://ipfs.0xfab1.net). These deployment links are references, not a guarantee of current availability.

In that setup I used the Fleek address and IPFS CID, and added a CNAME for an easier hostname. A CNAME alone does not arrange IPFS persistence or configure a gateway's TLS/custom-domain support.

Here is a list of public gateways: <https://ipfs.github.io/public-gateway-checker/>
