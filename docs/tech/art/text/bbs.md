---
date: 2023-12-22
modified: 2023-12-22
description: Bulletin board systems, BBS terminal clients, and an EMS BBS connection example.
tags:
- Tech
- Art
---

# BBS

A [bulletin board system](https://en.wikipedia.org/wiki/Bulletin_board_system) or **BBS** is a server that users connect to with a terminal program. Once logged in, users can exchange files, read news and bulletins, post messages, chat, and play "door games" launched from the BBS.

[FidoNet](https://en.wikipedia.org/wiki/FidoNet), founded in 1984, links BBS systems. Its NetMail provides person-to-person messages, while EchoMail distributes discussions between participating boards.

This technology is still alive, active and well :)

## Terminal client

[SyncTERM](https://syncterm.bbsdev.net/) supports Telnet and SSH connections, ANSI-BBS graphics, IBM PC character sets, and Commodore PETSCII emulation. Its BBS fonts and screen modes help display artwork as intended.

## Servers

[EMS BBS](https://ems-bbs.com/) advertises Telnet access on port **23** for its classic door games:

```sh
telnet ems-bbs.com 23
```

The hostname and port are separate command arguments, not `hostname:port`.
