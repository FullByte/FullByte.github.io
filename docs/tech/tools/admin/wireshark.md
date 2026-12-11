---
date: 2023-12-28
modified: 2026-12-11
description: Wireshark installation, protocol dissectors, capture versus display filters, and safe handling of packet captures.
tags:
- Tech
- Tools
---

# Wireshark

| What          | Where                        |
|---------------|------------------------------|
| Official Site | <https://www.wireshark.org/> |
| Download | <https://www.wireshark.org/download.html> |
| User guide | <https://www.wireshark.org/docs/wsug_html_chunked/> |
| Ubuntu        | `sudo apt install wireshark` |

On Windows, **Npcap** is needed for normal live packet capture, but not for opening saved captures. On Ubuntu, use the package's non-root capture configuration (`dumpcap`/the `wireshark` group) where appropriate, and log in again after group changes. Do not run the entire Wireshark GUI as root.

Capture only traffic you are authorised to inspect. Packet captures can contain credentials, personal data, and application content; protect them and limit retention.

## Dissectors {#disectors}

Wireshark dissectors interpret protocol-specific packet structures and present their fields in a readable form. A dissector might decode headers, payload fields, trailers, or reassembled messages, depending on the protocol; not every protocol has a header/payload/footer layout. Dissectors for successive layers, such as Ethernet, IP, TCP, and HTTP, work together to explain the captured bytes.

Source: <https://wiki.wireshark.org/Lua/Dissectors>

Dissection does not automatically decrypt TLS or SSH payloads. TLS analysis needs suitable session secrets and supported configuration; an encrypted packet's visible metadata is not the same as its application plaintext.

## Capture and Display Filters

The two filter languages are different:

| Use | Example | Effect |
|-----|---------|--------|
| Capture filter (libpcap syntax) | `host 192.0.2.10 and tcp port 443` | Limits what is captured; excluded packets are not available later. |
| Display filter (Wireshark syntax) | `ip.addr == 192.0.2.10 && tcp.port == 443` | Limits the view of an existing capture; hidden packets remain in the file. |

References: [capture filters](https://www.wireshark.org/docs/wsug_html_chunked/ChCapCaptureFilterSection.html), [display filters](https://www.wireshark.org/docs/wsug_html_chunked/ChWorkBuildDisplayFilterSection.html).
