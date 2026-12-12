---
date: 2023-12-22
modified: 2023-12-22
description: Obtain qBittorrent safely and configure transfers and remote access.
tags:
- Tech
- Tools
---

# qBittorrent

| What   | Where                                |
|--------|--------------------------------------|
| Source | <https://github.com/qbittorrent/qBittorrent> |
| Official Page | <https://www.qbittorrent.org/> |
| Download | <https://www.qbittorrent.org/download> |
| Wiki | <https://github.com/qbittorrent/qBittorrent/wiki> |

qBittorrent is a BitTorrent client, not a backup tool. Use official downloads and verify the publisher's checksum/signature when available. Download/share only material you are authorized to distribute; torrents can continue uploading after the download finishes.

Choose download locations with sufficient space, set upload limits appropriately for your connection, and review seeding/ratio limits. A forced recheck verifies pieces against torrent hashes, not the publisher's identity or whether the files are safe to execute.

Keep the Web UI disabled unless needed. If enabled, use strong credentials and restrict access to a trusted local/private network; use HTTPS for remote access and retain host-header/CSRF protections. Do not assume an old default password is valid for your version.

If using a VPN, review **Advanced > Network interface** binding and test what happens when the VPN disconnects. Application binding is not a universal substitute for a correctly configured firewall/VPN kill switch.
