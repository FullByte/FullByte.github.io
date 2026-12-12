---
date: 2023-12-22
modified: 2023-12-22
description: IRC clients, Libera.Chat account and channel registration, secure WeeChat SASL, and channel modes.
tags:
- Tech
- Tools
---

# IRC

| What          | Where                                                                                                 |
| ------------- | ----------------------------------------------------------------------------------------------------- |
| Documentation | <https://ircdocs.horse/> and <https://ircv3.net/irc/>                                                 |
| Download      | [mirc](https://www.mirc.com/), [hexchat](https://hexchat.github.io/), [weechat](https://weechat.org/) |

## IRC clients

- mIRC (Windows GUI, commercial with a trial): <https://www.mirc.com/>
- WeeChat (terminal UI): `sudo apt update && sudo apt install weechat` on Debian/Ubuntu.
- HexChat is archived/unmaintained; the download link above is retained for existing installations, not as a recommendation for a new client.

Prefer TLS and keep certificate verification enabled. TLS protects the connection to the server; ordinary IRC messages are not end-to-end encrypted.

## Server/Channel

These are historical bookmarks, not a verified list of current servers/channels. Check each network's current connection instructions. Freenode changed substantially in 2021; do not assume old accounts or communities are still there or reuse old passwords.

- [freenode#crypto](ircs://irc.freenode.net:7000/#crypto)
- [darkscience-eu-2 (legacy plaintext URI)](irc://irc-eu-2.darkscience.net/#darkscience)
- [darkscience-us-east-2 (legacy plaintext URI)](irc://irc-us-east-2.darkscience.net/#darkscience)
- [freenode](ircs://chat.freenode.net:6697/#infra-talk "ircs://chat.freenode.net:6697/#infra-talk")
- [cyberia](ircs://irc.cyberia.is:6697/#cyberia "ircs://irc.cyberia.is:6697/#cyberia")
- [geekshed](ircs://eu.geekshed.net:6697)
- [dal](ircs://irc.dal.net:6697)
- [distributed](ircs://irc.distributed.net:994)
- [indymedia](ircs://irc.indymedia.org:6697)
- [link-net](ircs://irc.link-net.org:7000)
- [oftc](ircs://irc.oftc.net:6697)
- [rizon](ircs://irc.rizon.net:6697)
- [theonering](ircs://irc.theonering.net:6697)
- [efnet](ircs://ssl.efnet.org:9999)

## Register a Channel

This example uses WeeChat on **Libera.Chat**. Commands are entered in WeeChat, not a shell. WeeChat 4.0+ uses `tls`; older versions use `ssl` instead. See the [SASL guide](https://libera.chat/guides/weechat).

Configure a new connection (if it already exists, update its `addresses` and `tls` settings instead of adding it again):

``` irc
/server add libera irc.libera.chat/6697 -tls
/set irc.server.libera.nicks "fab1"
/set irc.server.libera.username "fab1"
/set irc.server.libera.realname "fab1"
/connect libera
```

Choose an available nickname and [register your account](https://libera.chat/guides/registration). Use a unique password and real email address; replace all placeholders. Open a private NickServ buffer first. **No leading spaces** before commands: some clients otherwise send them as chat messages, exposing credentials.

``` irc
/nick fab1
/query NickServ
/msg NickServ REGISTER YOUR_UNIQUE_PASSWORD you@example.com
```

Complete registration using the exact verification command in the email. Then configure SASL using WeeChat's encrypted secure store, not a plaintext `sasl_password` value. Skip changing the secure-store passphrase if already configured:

``` irc
/secure passphrase YOUR_SECURE_STORE_PASSPHRASE
/secure set libera_password YOUR_UNIQUE_PASSWORD
/set irc.server.libera.sasl_mechanism plain
/set irc.server.libera.sasl_username "fab1"
/set irc.server.libera.sasl_password "${sec.data.libera_password}"
/set irc.server.libera.autoconnect on
/save
/reconnect libera
```

Unlock the secure store when required and protect the client's history, configuration, and backups. Confirm successful SASL authentication before registering a channel.

[Choose the correct channel namespace](https://libera.chat/guides/creatingchannels): personal/unofficial channels normally use two `#` characters; official project/community channels use one. Joining an empty, unregistered channel grants temporary operator status. You cannot simply promote yourself with `/op` on someone else's channel.

``` irc
/join ##my-new-channel
/msg ChanServ REGISTER ##my-new-channel
```

Libera.Chat registration uses your identified account, **not a channel-registration password**. If you own the registered channel but lost operator status, use `/msg ChanServ OP ##my-new-channel`. Once registered, set autojoin with `/set irc.server.libera.autojoin "##my-new-channel"` and `/save`.

Channel modes below are [Libera.Chat-specific](https://libera.chat/guides/channelmodes). They control access/visibility, not confidentiality from the server, other members, logging bots, or bridges:

| Channel Command        | Description                                                                                                                                                |
| ---------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `/mode ##my-new-channel +m` | Only operators and voiced users can send messages. |
| `/mode ##my-new-channel +i` | Require an invitation or matching invite exemption. |
| `/mode ##my-new-channel +I $a:fab1` | Exempt the identified account `fab1` from invite-only restrictions; a bare nickname is not an account mask. |
| `/mode ##my-new-channel +l 10` | Limit concurrent membership to 10 users. |
| `/mode ##my-new-channel +p` | Disable KNOCK and hide the channel in WHOIS from non-members; it still appears in channel lists. |
| `/mode ##my-new-channel +s` | Hide it from channel lists and WHO/WHOIS for non-members. |
| `/mode ##my-new-channel +S` | Require TLS for new joins; existing members are not removed. |
| `/msg ChanServ SET ##my-new-channel GUARD ON` | Have ChanServ stay in the channel to help preserve modes; Libera.Chat does not provide the old example's `P` channel mode. |
| `/mode ##my-new-channel +j 3:60` | Allow 3 joins per 60 seconds, subject to invitation exemptions. |
| `/mode ##my-new-channel +k YOUR_CHANNEL_KEY` | Require this shared key on joins; it is visible to channel members and is not an account password. |

If `+k` is set, join with `/join ##my-new-channel YOUR_CHANNEL_KEY`; otherwise no key is required. Get registration details with `/msg ChanServ INFO ##my-new-channel`. Check `ChanServ HELP SET MLOCK` if modes must be restored after the channel becomes empty.

### Use matrix.org as IRC client

**Historical workflow, not current setup instructions.** The old Freenode Matrix bridge used rooms such as `#freenode_#channel:matrix.org`. Libera.Chat also no longer has an official Matrix bridge; see its [current Matrix guidance](https://libera.chat/guides/matrix). Use a bridge approved by your channel/network operators, and verify its operator and credential handling.

For reference, the former Freenode bridge's nickname workflow was:

1. Leave with your nick on IRC
2. On Matrix, open a new chat
3. Invite `@appservice-irc:matrix.org` to the new chat
4. Say `!nick <yournick>`
5. A request for new chat with `NickServ` will pop up
6. Identify in the bridge's NickServ conversation (`identify <password>`).

This formerly allowed multi-device access with Matrix history. Do not send an old IRC password to these historical bot IDs or an unverified bridge; bridges can read forwarded messages and may handle credentials.

Private chats formerly used `@freenode_<nick>:matrix.org`, only for nicknames known to that bridge. Those IDs are retained as historical references, not a guarantee of present service.
