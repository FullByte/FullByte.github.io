---
date: 2023-12-22
modified: 2023-12-22
description: Archived AWS public IP-range snapshots with their publication dates and IPv4/IPv6 entry counts.
tags:
- Tech
- Cloud
---

# AWS IP Range History

These are saved copies of AWS's [published IP-range data](https://docs.aws.amazon.com/vpc/latest/userguide/aws-ip-ranges.html), not a current inventory. The date in the filename records when the snapshot was saved; `createDate` records when AWS published its contents.

| Saved | Published (`createDate`) | IPv4 entries | IPv6 entries | Snapshot |
| --- | --- | --- | --- | --- |
| 2022-03-28 | 2022-03-25 15:13:20 UTC | 6,595 | 1,345 | [Download](public-ip/2022-03-28-aws-ip-ranges.json) |
| 2022-08-10 | 2022-08-10 07:33:07 UTC | 6,906 | 1,493 | [Download](public-ip/2022-08-10-aws-ip-ranges.json) |

Counts refer to entries, not unique networks: the same prefix can appear under multiple service labels. IPv4 entries use `ip_prefix`; IPv6 entries use `ipv6_prefix`.

For current data and region information, see [AWS](index.md#public-ips). The published region and network-border-group fields describe AWS infrastructure; they are not exact geolocation coordinates.
