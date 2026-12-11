---
date: 2023-12-22
modified: 2026-12-11
description: Selected RFCs and SSH specifications, with OpenSSH implementation and version notes.
tags:
- Tech
- Standards
---

# RFCs

[![XKCD 927: Standards](_standards.webp)](https://xkcd.com/927/)

RFC means **Request for Comments**. Publication as an RFC does not automatically make a document an Internet Standard: the series also includes Informational, Experimental, Best Current Practice, and Historic documents. Check each RFC's status, errata, and "Updated by" or "Obsoleted by" relationships on its RFC Editor information page.

## Interesting RFCs

- First RFC, *Host Software* (document dated 7 April 1969): <https://www.rfc-editor.org/rfc/rfc1>
- Requirement keywords "MUST"/"REQUIRED"/"SHALL", "MUST NOT"/"SHALL NOT", "SHOULD"/"RECOMMENDED", "SHOULD NOT"/"NOT RECOMMENDED", and "MAY"/"OPTIONAL": [RFC 2119](https://www.rfc-editor.org/rfc/rfc2119), clarified by [RFC 8174](https://www.rfc-editor.org/rfc/rfc8174), together BCP 14. The defined special meanings apply to uppercase usage.
- Choosing a Name for Your Computer: <https://www.rfc-editor.org/rfc/rfc1178>
- The Twelve Networking Truths <https://www.rfc-editor.org/rfc/rfc1925>
- The Hyper Text Coffee Pot Control Protocol for Tea Efflux Appliances <https://www.rfc-editor.org/rfc/rfc7168> (Updates [RFC 2324](https://www.rfc-editor.org/rfc/rfc2324))
- IP over Avian Carriers with Quality of Service <https://datatracker.ietf.org/doc/html/rfc2549>
- Special-Use Domain 'home.arpa.' <https://datatracker.ietf.org/doc/html/rfc8375>

The coffee/tea protocols and avian-carrier extension are April Fools' RFCs, not ordinary deployment recommendations. RFC 1925's networking truths are also humorous observations.

## SSH

These tables describe **SSH protocol version 2** and are adapted from [OpenSSH's specifications list](https://www.openssh.com/specs.html). The version column refers to **OpenSSH releases**, not SSH protocol versions. "Only implemented" notes are OpenSSH-specific, and implementation support does not imply that an algorithm is enabled by default or recommended.

### Core RFCs

|                 Specification                  |          Description          |
|:----------------------------------------------:|:-----------------------------:|
| [RFC4250](https://www.rfc-editor.org/rfc/rfc4250) | SSH Protocol Assigned Numbers |
| [RFC4251](https://www.rfc-editor.org/rfc/rfc4251) |   SSH Protocol Architecture   |
| [RFC4252](https://www.rfc-editor.org/rfc/rfc4252) |  SSH Authentication Protocol  |
| [RFC4253](https://www.rfc-editor.org/rfc/rfc4253) | SSH Transport Layer Protocol  |
| [RFC4254](https://www.rfc-editor.org/rfc/rfc4254) |    SSH Connection Protocol    |

### Extension RFCs

|                 Specification                  | OpenSSH versions |                                    Description                                    |
|:----------------------------------------------:|:--------:|:---------------------------------------------------------------------------------:|
| [RFC4255](https://www.rfc-editor.org/rfc/rfc4255) |          |            Using DNS to Securely Publish SSH Key Fingerprints (SSHFP)             |
| [RFC4256](https://www.rfc-editor.org/rfc/rfc4256) |          |        Generic Message Exchange Authentication (aka keyboard-interactive)         |
| [RFC4335](https://www.rfc-editor.org/rfc/rfc4335) |          |                        SSH Session Channel Break Extension                        |
| [RFC4344](https://www.rfc-editor.org/rfc/rfc4344) |          |     SSH Transport Layer Encryption Modes (aes128-ctr, aes192-ctr, aes256-ctr)     |
| [RFC4345](https://www.rfc-editor.org/rfc/rfc4345) | Added 4.1; removed 7.6 | Improved Arcfour Modes for the SSH Transport Layer Protocol (historical; not recommended) |
| [RFC4419](https://www.rfc-editor.org/rfc/rfc4419) |          |                           Diffie-Hellman Group Exchange                           |
| [RFC4462](https://www.rfc-editor.org/rfc/rfc4462) |          |     GSS-API Authentication and Key Exchange (only authentication implemented)     |
| [RFC4716](https://www.rfc-editor.org/rfc/rfc4716) |          |        SSH Public Key File Format (import and export via ssh-keygen only).        |
| [RFC5656](https://www.rfc-editor.org/rfc/rfc5656) |   5.6+   |                    Elliptic Curve Algorithm Integration in SSH                    |
| [RFC6594](https://www.rfc-editor.org/rfc/rfc6594) |   6.1-   |                          SHA-256 SSHFP Resource Records                           |
| [RFC6668](https://www.rfc-editor.org/rfc/rfc6668) |   5.9-   |          SHA-2 Data Integrity Algorithms (hmac-sha2-256, hmac-sha2-512)           |
| [RFC7479](https://www.rfc-editor.org/rfc/rfc7479) |   6.5-   |                          ED25519 SSHFP Resource Records                           |
| [RFC8160](https://www.rfc-editor.org/rfc/rfc8160) |   7.3-   |                                IUTF8 Terminal Mode                                |
| [RFC8270](https://www.rfc-editor.org/rfc/rfc8270) |   7.1-   |                       Increase Diffie-Hellman Modulus Size                        |
| [RFC8308](https://www.rfc-editor.org/rfc/rfc8308) | 7.2+ client; 9.6+ server | Extension Negotiation in the Secure Shell (SSH) Protocol (`ext-info-c`, then `ext-info-s`) |
| [RFC8332](https://www.rfc-editor.org/rfc/rfc8332) |   7.2-   |              Use of RSA Keys with SHA-2 (rsa-sha2-256, rsa-sha2-512)              |
| [RFC8709](https://www.rfc-editor.org/rfc/rfc8709) |   6.5-   |            Ed25519 and Ed448 Public Key Algorithms (ssh-ed25519 only)             |
| [RFC8731](https://www.rfc-editor.org/rfc/rfc8731) |   7.4+   | Key Exchange Method Using Curve25519 and Curve448 (`curve25519-sha256` only; earlier vendor name from 6.5) |

OpenSSH 7.6 removed Arcfour/RC4 support; the table's removal boundary is not an inclusive support range. Source: [7.6 release notes](https://www.openssh.com/txt/release-7.6). Other entries with a trailing `-` indicate support from that release onward, not a guarantee about current defaults.

### Other

|                                         Specification                                          |                                                                                                                                          Description                                                                                                                                          |
|:----------------------------------------------------------------------------------------------:|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------:|
| [RFC1928](https://www.rfc-editor.org/rfc/rfc1928) | SOCKS protocol version 5, used by `ssh` dynamic forwarding. |
| [RFC1349](https://www.rfc-editor.org/rfc/rfc1349), [RFC8325](https://www.rfc-editor.org/rfc/rfc8325) | Historical IP Type of Service (ToS) and modern Differentiated Services guidance. OpenSSH's marking behavior depends on its release and the `IPQoS` setting in `ssh_config`/`sshd_config`; versions 7.7 and earlier used the older ToS scheme. Check current defaults in the installed version's manual. |
