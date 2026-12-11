---
date: 2023-12-22
modified: 2026-12-11
description: DNS and NTP service references, subnet calculations, special-purpose addresses, and cautious network fingerprinting.
tags:
- Tech
- Standards
---

# Network

## Services

### DNS

Rule 53: If you can think of it, someone's done it in the DNS

![google_announcement](_google_announcement.webp)

#### Public DNS

A selected catalog, reviewed on December 11, 2026. **DoH** needs the complete HTTPS endpoint; **DoT** normally uses TCP port 853 and a TLS hostname, not an HTTPS URL. IP-only configuration does not automatically enable encryption. A **—** means no current endpoint was verified, not necessarily that the provider lacks the feature.

Rows marked historical or unverified retain earlier references, **not configuration recommendations**. Choose a consistent filtering policy; combining filtered and unfiltered resolvers can produce inconsistent results. Encrypted DNS protects the client-to-resolver connection, not all subsequent traffic or every DNS lookup beyond the resolver.

| Provider                                                                     | IPv4                              | IPv6                                                    | DNS over HTTPS & TLS                                                                                       |
|------------------------------------------------------------------------------|-----------------------------------|---------------------------------------------------------|------------------------------------------------------------------------------------------------------------|
| [AliDNS](https://alidns.com/) | 223.5.5.5 / 223.6.6.6 | 2400:3200::1 / 2400:3200:baba::1 | [DoH](https://dns.alidns.com/dns-query); DoT: `dns.alidns.com` |
| [Alternate DNS](https://alternate-dns.com/setup.html) | 44.222.89.164 / 76.223.122.150 | — | — |
| [Cisco OpenDNS FamilyShield](https://www.cisco.com/c/en/us/support/docs/security/umbrella/225803-understand-opendns-familyshield.html) | 208.67.222.123 / 208.67.220.123 | — (FamilyShield policy not verified over IPv6) | Historical DoH endpoint: `https://doh.familyshield.opendns.com/dns-query`; current policy/access unverified |
| [Cisco OpenDNS Standard](https://www.opendns.com/setupguide/) | 208.67.222.222 / 208.67.220.220 | 2620:119:35::35 / 2620:119:53::53 | Historical DoH endpoint: `https://doh.opendns.com/dns-query`; current encrypted-service access unverified |
| [CleanBrowsing Adult](https://cleanbrowsing.org/filters/) | 185.228.168.10 / 185.228.169.11 | 2a0d:2a00:1::1 / 2a0d:2a00:2::1 | [DoH](https://doh.cleanbrowsing.org/doh/adult-filter/); DoT: `adult-filter-dns.cleanbrowsing.org` |
| [CleanBrowsing Family](https://cleanbrowsing.org/filters/) | 185.228.168.168 / 185.228.169.168 | 2a0d:2a00:1:: / 2a0d:2a00:2:: | [DoH](https://doh.cleanbrowsing.org/doh/family-filter/); DoT: `family-filter-dns.cleanbrowsing.org` |
| [CleanBrowsing Security](https://cleanbrowsing.org/filters/) | 185.228.168.9 / 185.228.169.9 | 2a0d:2a00:1::2 / 2a0d:2a00:2::2 | [DoH](https://doh.cleanbrowsing.org/doh/security-filter/); DoT: `security-filter-dns.cleanbrowsing.org` |
| [Cloudflare](https://developers.cloudflare.com/1.1.1.1/) | 1.1.1.1 / 1.0.0.1 | 2606:4700:4700::1111 / 2606:4700:4700::1001 | [DoH](https://cloudflare-dns.com/dns-query); DoT: `one.one.one.one` |
| [Comodo DNS (historical addresses)](https://www.comodo.com/secure-dns/) | 8.26.56.26 / 8.20.247.20 (current availability unverified) | — | — |
| [Comodo Secure Internet Gateway (historical addresses)](https://www.comodo.com/secure-dns/) | 8.26.56.10 / 8.20.247.10 (current availability unverified) | — | — |
| [ControlD Uncensored](https://docs.controld.com/docs/free-dns) | 76.76.2.5 / 76.76.10.5 | 2606:1a40::5 / 2606:1a40:1::5 | [DoH](https://freedns.controld.com/uncensored); DoT: `uncensored.freedns.controld.com` |
| [ControlD Family Filter](https://docs.controld.com/docs/free-dns) | 76.76.2.4 / 76.76.10.4 | 2606:1a40::4 / 2606:1a40:1::4 | [DoH](https://freedns.controld.com/family); DoT: `family.freedns.controld.com` |
| [Digitalcourage (Digital Courage; DoT only)](https://digitalcourage.de/support/zensurfreier-dns-server) | 5.9.164.112 | 2a01:4f8:251:554::2 | DoT: `dns3.digitalcourage.de`; no DoH or unencrypted port-53 service |
| [dns.watch](https://dns.watch/) | 84.200.69.80 / 84.200.70.40 | 2001:1608:10:25::1c04:b12f / 2001:1608:10:25::9249:d69b | — |
| [Dyn DNS (2014 Internet Guide documentation)](https://help.dyn.com/internet-guide-setup/) | 216.146.35.35 / 216.146.36.36 (current availability unverified) | — | — |
| FreeDNS (`freedns.zone`; historical/unverified) | 172.104.237.57 / 37.235.1.177 (historical) | — | — |
| [Google](https://developers.google.com/speed/public-dns/docs/using) | 8.8.8.8 / 8.8.4.4 | 2001:4860:4860::8888 / 2001:4860:4860::8844 | [DoH](https://dns.google/dns-query); DoT: `dns.google` |
| [Hurricane Electric public recursor](https://forums.he.net/index.php?topic=3996.0) | 74.82.42.42 | 2001:470:20::2 | DoT: `ordns.he.net`; DoH also supported (consult client/provider documentation) |
| [OpenNIC](https://servers.opennic.org/) | Select from the current server directory, not a fixed global pair | Select from the current server directory | Per-server settings and policies |
| [Quad9 (recommended malware-blocking policy)](https://www.quad9.net/service/service-addresses-and-features/) | 9.9.9.9 / 149.112.112.112 | 2620:fe::fe / 2620:fe::9 | [DoH](https://dns.quad9.net/dns-query); DoT: `dns.quad9.net` |
| [UncensoredDNS](https://blog.uncensoreddns.org/dns-servers/) | 91.239.100.100 / 89.233.43.71 | 2001:67c:28a4:: / 2a01:3a0:53:53:: | [DoH anycast](https://anycast.uncensoreddns.org/dns-query), [DoH unicast](https://unicast.uncensoreddns.org/dns-query); DoT: corresponding hostname |
| [Yandex.DNS Standard](https://dns.yandex.com/) | 77.88.8.8 / 77.88.8.1 | 2a02:6b8::feed:0ff / 2a02:6b8:0:1::feed:0ff | DoT: `common.dot.dns.yandex.net`; DoH supported (see provider configuration) |
| [Yandex.DNS Safe](https://dns.yandex.com/) | 77.88.8.88 / 77.88.8.2 | 2a02:6b8::feed:bad / 2a02:6b8:0:1::feed:bad | DoT: `safe.dot.dns.yandex.net`; DoH supported (see provider configuration) |
| [Yandex.DNS Family](https://dns.yandex.com/) | 77.88.8.7 / 77.88.8.3 | 2a02:6b8::feed:a11 / 2a02:6b8:0:1::feed:a11 | DoT: `family.dot.dns.yandex.net`; DoH supported (see provider configuration) |
| [DNS4EU Unfiltered](https://www.joindns4.eu/for-public) | 86.54.11.100 / 86.54.11.200 | 2a13:1001::86:54:11:100 / 2a13:1001::86:54:11:200 | [DoH](https://unfiltered.joindns4.eu/dns-query); DoT: `unfiltered.joindns4.eu` |
| [DNS4EU Malware](https://www.joindns4.eu/for-public) | 86.54.11.1 / 86.54.11.201 | 2a13:1001::86:54:11:1 / 2a13:1001::86:54:11:201 | [DoH](https://protective.joindns4.eu/dns-query); DoT: `protective.joindns4.eu` |
| [DNS4EU Malware+Ad](https://www.joindns4.eu/for-public) | 86.54.11.13 / 86.54.11.213 | 2a13:1001::86:54:11:13 / 2a13:1001::86:54:11:213 | [DoH](https://noads.joindns4.eu/dns-query); DoT: `noads.joindns4.eu` |
| [DNS4EU Malware+Family](https://www.joindns4.eu/for-public) | 86.54.11.12 / 86.54.11.212 | 2a13:1001::86:54:11:12 / 2a13:1001::86:54:11:212 | [DoH](https://child.joindns4.eu/dns-query); DoT: `child.joindns4.eu` |
| [DNS4EU Malware+Ad+Family](https://www.joindns4.eu/for-public) | 86.54.11.11 / 86.54.11.211 | 2a13:1001::86:54:11:11 / 2a13:1001::86:54:11:211 | [DoH](https://child-noads.joindns4.eu/dns-query); DoT: `child-noads.joindns4.eu` |

Quad9's `dns11` endpoints select the ECS-enabled policy and do not correspond to the default `9.9.9.9` pair above. DNS4EU's "unfiltered" mode still applies court-ordered domain blocks. Check each provider's policy rather than treating the label as a guarantee.

#### DDNS service

- [DuckDNS](https://www.duckdns.org/)

[Cloudflare Tunnel](https://www.cloudflare.com/products/tunnel/) is a related but different tool: it connects a service to Cloudflare through an outbound tunnel, rather than updating a DNS record to a changing public IP address. It is not a DDNS provider.

#### DNS root zones

The [DNS root name servers](https://www.iana.org/domains/root/servers) serve the single DNS root zone. There are 13 named authorities, not just 13 physical machines; many instances use anycast. These are authoritative servers, not replacements for a public recursive resolver.

| Hostname           | IPv4           | IPv6                | Operator                                                         |
|--------------------|----------------|---------------------|------------------------------------------------------------------|
| a.root-servers.net | 198.41.0.4     | 2001:503:ba3e::2:30 | Verisign Inc.                                                    |
| b.root-servers.net | 170.247.170.2  | 2801:1b8:10::b     | University of Southern California Information Sciences Institute |
| c.root-servers.net | 192.33.4.12    | 2001:500:2::c       | Cogent Communications                                            |
| d.root-servers.net | 199.7.91.13    | 2001:500:2d::d      | University of Maryland                                           |
| e.root-servers.net | 192.203.230.10 | 2001:500:a8::e      | NASA (Ames Research Center)                                      |
| f.root-servers.net | 192.5.5.241    | 2001:500:2f::f      | Internet Systems Consortium Inc.                                 |
| g.root-servers.net | 192.112.36.4   | 2001:500:12::d0d    | US Department of Defense (NIC)                                   |
| h.root-servers.net | 198.97.190.53  | 2001:500:1::53      | US Army (Research Lab)                                           |
| i.root-servers.net | 192.36.148.17  | 2001:7fe::53        | Netnod                                                           |
| j.root-servers.net | 192.58.128.30  | 2001:503:c27::2:30  | Verisign Inc.                                                    |
| k.root-servers.net | 193.0.14.129   | 2001:7fd::1         | RIPE NCC                                                         |
| l.root-servers.net | 199.7.83.42    | 2001:500:9f::42     | ICANN                                                            |
| m.root-servers.net | 202.12.27.33   | 2001:dc3::35        | WIDE Project                                                     |

#### More Services

DNS Services

- <https://www.rethinkdns.com/>
- [DNS toys](https://www.dns.toys) offers some handy utilities (time, conversions, weather)
- [NextDNS API](https://nextdns.github.io/api/)

DNS Provider

- <https://www.publicdns.xyz/>
- <https://public-dns.info/>
- <https://dns.google/>

Other Lists

- ISPs per country <https://www.nirsoft.net/countryip/>
- Root zones: <https://www.internic.net/domain/root.zone>
- Root Servers: <https://root-servers.org/>
- <https://www.numprotocol.com/>
- Rule 53: <https://github.com/pgl/rule53>

### NTP

```txt
.'`~~~~~~~~~~~`'.
(  .'11 12 1'.  )
|  :10 \|   2:  |
|  :9   @   3:  |
|  :8       4;  |
'. '..7 6 5..' .'
 ~-------------~ 
```

NTP normally uses **UDP port 123**. NTS adds authenticated time synchronization; its key-establishment service normally uses **TCP port 4460**, not HTTPS on port 443.

For new configurations, consult the [NTP Pool](https://www.pool.ntp.org/en/use.html), [NIST](https://tf.nist.gov/tf-cgi/servers.cgi), [PTB](https://time.ptb.de/), [Cloudflare](https://developers.cloudflare.com/time-services/ntp/), [Google](https://developers.google.com/time/), or [Amazon Time Sync](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/set-time.html) documentation. Do not mix leap-smearing providers such as Google/Amazon with non-smearing sources in one client configuration. NTP distributes time; the local time-zone setting determines its display.

The following is a **historical NTP hostname catalog**, not a tested list of currently public services. A blank Notes cell means current availability and public-access policy were not verified. Institutional servers may require permission. Prefer documented service aliases, do not hard-code resolved pool IP addresses, and respect polling limits. Vendor-specific `*.pool.ntp.org` zones are for their respective projects, not a general-purpose fallback.

| Service                     | Hostname                       | Notes |
|-----------------------------|--------------------------------|-----|
| apple                       | time.apple.com                 |     |
| apple                       | time.euro.apple.com            |     |
| apple                       | time1.apple.com                |     |
| apple                       | time2.apple.com                |     |
| apple                       | time3.apple.com                |     |
| apple                       | time4.apple.com                |     |
| apple                       | time5.apple.com                |     |
| apple                       | time6.apple.com                |     |
| apple                       | time7.apple.com                |     |
| AWS                         | time.aws.com                   | Public service; leap-smearing |
| berkeley                    | ntp1.net.berkeley.edu          |     |
| berkeley                    | ntp2.net.berkeley.edu          |     |
| cenam                       | cronos.cenam.mx                |     |
| Chinese Academy of Sciences | ntp.ntsc.ac.cn                 |     |
| cloudflare                  | time.cloudflare.com            | Public service; no leap smearing |
| colby                       | ntp.colby.edu                  |     |
| colorado                    | utcnist2.colorado.edu          |     |
| columbia                    | gnomon.cc.columbia.edu         |     |
| dianacht                    | ntp.dianacht.de                |     |
| edu.cn                      | ntp.neu.edu.cn                 |     |
| ehu                         | ntp.i2t.ehu.eus                |     |
| esa                         | time.esa.int                   |     |
| esa                         | time1.esa.int                  |     |
| EWETel                      | ntp0.ewetel.de                 |     |
| EWETel                      | ntp1.ewetel.de                 |     |
| facebook                    | time.facebook.com              |     |
| facebook                    | time1.facebook.com             |     |
| facebook                    | time2.facebook.com             |     |
| facebook                    | time3.facebook.com             |     |
| facebook                    | time4.facebook.com             |     |
| facebook                    | time5.facebook.com             |     |
| fau                         | ntp1.fau.de                    |     |
| fau                         | ntp2.fau.de                    |     |
| Freenet                     | ntp0.freenet.de                |     |
| Freenet                     | ntp1.freenet.de                |     |
| fu-berlin                   | time.fu-berlin.de              |     |
| fu-berlin                   | zeit.fu-berlin.de              |     |
| gatech                      | navobs1.gatech.edu             |     |
| Georgia State University    | ntp.gsu.edu                    |     |
| google                      | time.google.com                | Public service; leap-smearing |
| google                      | time1.google.com               | Public service; leap-smearing |
| google                      | time2.google.com               | Public service; leap-smearing |
| google                      | time3.google.com               | Public service; leap-smearing |
| google                      | time4.google.com               | Public service; leap-smearing |
| gum                         | tempus1.gum.gov.pl             |     |
| gum                         | tempus2.gum.gov.pl             |     |
| he                          | clock.nyc.he.net               |     |
| he                          | clock.sjc.he.net               |     |
| hea                         | ntp-galway.hea.net             |     |
| Hetzner                     | ntp1.hetzner.de                |     |
| Hetzner                     | ntp2.hetzner.de                |     |
| Hetzner                     | ntp3.hetzner.de                |     |
| iiss                        | asynchronos.iiss.at            |     |
| in.ua                       | ntp.time.in.ua                 |     |
| in.ua                       | ntp2.time.in.ua                |     |
| in.ua                       | ntp3.time.in.ua                |     |
| inrim                       | ntp1.inrim.it                  |     |
| inrim                       | ntp2.inrim.it                  |     |
| INTERNET MULTIFEED CO.      | ntp1.jst.mfeed.ad.jp           |     |
| INTERNET MULTIFEED CO.      | ntp2.jst.mfeed.ad.jp           |     |
| INTERNET MULTIFEED CO.      | ntp3.jst.mfeed.ad.jp           |     |
| isc                         | clock.isc.org                 | Formerly ntp.isc.org; historical/unverified |
| isi                         | timekeeper.isi.edu             |     |
| Kantonsschule Zug           | ntp0.as34288.net               |     |
| Kantonsschule Zug           | ntp1.as34288.net               |     |
| layer42                     | gps.layer42.net                |     |
| lcf                         | ntp.lcf.mx                     |     |
| liu                         | timehost.lysator.liu.se        |     |
| microsoft                   | time.windows.com               |     |
| mobatime                    | ntp.mobatime.ru                |     |
| MSK-IX                      | ntp.ix.ru                      |     |
| mta                         | ntp.atomki.mta.hu              |     |
| Nat Morris                  | ntp.nat.ms                     |     |
| neel                        | ntp.neel.ch                    |     |
| netbone-digital             | ntpstm.netbone-digital.com     |     |
| Netnod                      | ntp.se                         |     |
| Netnod Göteborg             | gbg1.ntp.se                    |     |
| Netnod Göteborg             | gbg2.ntp.se                    |     |
| Netnod Malmö                | mmo1.ntp.se                    |     |
| Netnod Malmö                | mmo2.ntp.se                    |     |
| nic                         | ntp.nic.cz                     |     |
| nict                        | ntp.nict.jp                    |     |
| nist                        | time-a-b.nist.gov              |     |
| nist                        | time-a-g.nist.gov              |     |
| nist                        | time-a-wwv.nist.gov            |     |
| nist                        | time-b-b.nist.gov              |     |
| nist                        | time-b-g.nist.gov              |     |
| nist                        | time-b-wwv.nist.gov            |     |
| nist                        | time-c-b.nist.gov              |     |
| nist                        | time-c-g.nist.gov              |     |
| nist                        | time-c-wwv.nist.gov            |     |
| nist                        | time-d-b.nist.gov              |     |
| nist                        | time-d-g.nist.gov              |     |
| nist                        | time-d-wwv.nist.gov            |     |
| nist                        | time.nist.gov                  | Recommended NIST service alias |
| nist                        | utcnist.colorado.edu           |     |
| nist                        | utcnist2.colorado.edu          |     |
| nrc                         | time.nrc.ca                    |     |
| NSU                         | ntp.nsu.ru                     |     |
| NTP Pool                    | 0.amazon.pool.ntp.org          |     |
| NTP Pool                    | 0.android.pool.ntp.org         |     |
| NTP Pool                    | 0.arch.pool.ntp.org            |     |
| NTP Pool                    | 0.asia.pool.ntp.org            |     |
| NTP Pool                    | 0.askozia.pool.ntp.org         |     |
| NTP Pool                    | 0.centos.pool.ntp.org          |     |
| NTP Pool                    | 0.debian.pool.ntp.org          |     |
| NTP Pool                    | 0.dragonfly.pool.ntp.org       |     |
| NTP Pool                    | 0.europe.pool.ntp.org          |     |
| NTP Pool                    | 0.fedora.pool.ntp.org          |     |
| NTP Pool                    | 0.freebsd.pool.ntp.org         |     |
| NTP Pool                    | 0.gentoo.pool.ntp.org          |     |
| NTP Pool                    | 0.netbsd.pool.ntp.org          |     |
| NTP Pool                    | 0.openbsd.pool.ntp.org         |     |
| NTP Pool                    | 0.opensuse.pool.ntp.org        |     |
| NTP Pool                    | 0.opnsense.pool.ntp.org        |     |
| NTP Pool                    | 0.pfsense.pool.ntp.org         |     |
| NTP Pool                    | 0.pool.ntp.org                 |     |
| NTP Pool                    | 0.ru.pool.ntp.org              |     |
| NTP Pool                    | 0.smartos.pool.ntp.org         |     |
| NTP Pool                    | 1.amazon.pool.ntp.org          |     |
| NTP Pool                    | 1.android.pool.ntp.org         |     |
| NTP Pool                    | 1.arch.pool.ntp.org            |     |
| NTP Pool                    | 1.asia.pool.ntp.org            |     |
| NTP Pool                    | 1.askozia.pool.ntp.org         |     |
| NTP Pool                    | 1.centos.pool.ntp.org          |     |
| NTP Pool                    | 1.debian.pool.ntp.org          |     |
| NTP Pool                    | 1.dragonfly.pool.ntp.org       |     |
| NTP Pool                    | 1.europe.pool.ntp.org          |     |
| NTP Pool                    | 1.fedora.pool.ntp.org          |     |
| NTP Pool                    | 1.freebsd.pool.ntp.org         |     |
| NTP Pool                    | 1.gentoo.pool.ntp.org          |     |
| NTP Pool                    | 1.netbsd.pool.ntp.org          |     |
| NTP Pool                    | 1.openbsd.pool.ntp.org         |     |
| NTP Pool                    | 1.opensuse.pool.ntp.org        |     |
| NTP Pool                    | 1.opnsense.pool.ntp.org        |     |
| NTP Pool                    | 1.pfsense.pool.ntp.org         |     |
| NTP Pool                    | 1.pool.ntp.org                 |     |
| NTP Pool                    | 1.ru.pool.ntp.org              |     |
| NTP Pool                    | 1.smartos.pool.ntp.org         |     |
| NTP Pool                    | 2.amazon.pool.ntp.org          |     |
| NTP Pool                    | 2.android.pool.ntp.org         |     |
| NTP Pool                    | 2.arch.pool.ntp.org            |     |
| NTP Pool                    | 2.asia.pool.ntp.org            |     |
| NTP Pool                    | 2.askozia.pool.ntp.org         |     |
| NTP Pool                    | 2.centos.pool.ntp.org          |     |
| NTP Pool                    | 2.debian.pool.ntp.org          |     |
| NTP Pool                    | 2.dragonfly.pool.ntp.org       |     |
| NTP Pool                    | 2.europe.pool.ntp.org          |     |
| NTP Pool                    | 2.fedora.pool.ntp.org          |     |
| NTP Pool                    | 2.freebsd.pool.ntp.org         |     |
| NTP Pool                    | 2.gentoo.pool.ntp.org          |     |
| NTP Pool                    | 2.netbsd.pool.ntp.org          |     |
| NTP Pool                    | 2.openbsd.pool.ntp.org         |     |
| NTP Pool                    | 2.opensuse.pool.ntp.org        |     |
| NTP Pool                    | 2.opnsense.pool.ntp.org        |     |
| NTP Pool                    | 2.pfsense.pool.ntp.org         |     |
| NTP Pool                    | 2.pool.ntp.org                 |     |
| NTP Pool                    | 2.ru.pool.ntp.org              |     |
| NTP Pool                    | 2.smartos.pool.ntp.org         |     |
| NTP Pool                    | 3.amazon.pool.ntp.org          |     |
| NTP Pool                    | 3.android.pool.ntp.org         |     |
| NTP Pool                    | 3.arch.pool.ntp.org            |     |
| NTP Pool                    | 3.asia.pool.ntp.org            |     |
| NTP Pool                    | 3.askozia.pool.ntp.org         |     |
| NTP Pool                    | 3.centos.pool.ntp.org          |     |
| NTP Pool                    | 3.debian.pool.ntp.org          |     |
| NTP Pool                    | 3.dragonfly.pool.ntp.org       |     |
| NTP Pool                    | 3.europe.pool.ntp.org          |     |
| NTP Pool                    | 3.fedora.pool.ntp.org          |     |
| NTP Pool                    | 3.freebsd.pool.ntp.org         |     |
| NTP Pool                    | 3.gentoo.pool.ntp.org          |     |
| NTP Pool                    | 3.netbsd.pool.ntp.org          |     |
| NTP Pool                    | 3.openbsd.pool.ntp.org         |     |
| NTP Pool                    | 3.opensuse.pool.ntp.org        |     |
| NTP Pool                    | 3.opnsense.pool.ntp.org        |     |
| NTP Pool                    | 3.pfsense.pool.ntp.org         |     |
| NTP Pool                    | 3.pool.ntp.org                 |     |
| NTP Pool                    | 3.ru.pool.ntp.org              |     |
| NTP Pool                    | 3.smartos.pool.ntp.org         |     |
| NTP Pool                    | asia.pool.ntp.org              |     |
| NTP Pool                    | europe.pool.ntp.org            |     |
| NTP Pool                    | pool.ntp.org                   |     |
| NTP Pool                    | ru.pool.ntp.org                |     |
| NTT                         | x.ns.gin.ntt.net               |     |
| NTT                         | y.ns.gin.ntt.net               |     |
| oar                         | navobs1.oar.net                |     |
| okstate                     | now.okstate.edu                |     |
| oma                         | ntp1.oma.be                    |     |
| oma                         | ntp2.oma.be                    |     |
| ona                         | ntp1.ona.org                   |     |
| planeacion                  | sesku.planeacion.net           |     |
| psu                         | otc1.psu.edu                   |     |
| ptb                         | ptbtime1.ptb.de                | Public NTP/NTS service |
| ptb                         | ptbtime2.ptb.de                | Historical hostname; check current PTB list |
| ptb                         | ptbtime3.ptb.de                | Public NTP/NTS service |
| QiX NTP                     | ntp.qix.ca                     |     |
| QiX NTP                     | ntp1.qix.ca                    |     |
| QiX NTP                     | ntp2.qix.ca                    |     |
| RIPE                        | ntp.ripe.net                   |     |
| roa                         | hora.roa.es                    |     |
| roa                         | minuto.roa.es                  |     |
| RSU                         | ntp.rsu.edu.ru                 |     |
| shoa                        | ntp.shoa.cl                    |     |
| Stockholm                   | sth1.ntp.se                    |     |
| Stockholm                   | sth2.ntp.se                    |     |
| stratum                     | ntp1.stratum1.ru               |     |
| stratum                     | ntp2.stratum1.ru               |     |
| stratum                     | ntp2.stratum2.ru               |     |
| stratum                     | ntp3.stratum1.ru               |     |
| stratum                     | ntp3.stratum2.ru               |     |
| stratum                     | ntp4.stratum1.ru               |     |
| stratum                     | ntp4.stratum2.ru               |     |
| stratum                     | ntp5.stratum1.ru               |     |
| stratum                     | ntp5.stratum2.ru               |     |
| stupi                       | time1.stupi.se                 |     |
| stygium                     | ntp-ca.stygium.net             |     |
| Sundsvall                   | svl1.ntp.se                    |     |
| Sundsvall                   | svl2.ntp.se                    |     |
| surfnet                     | chime1.surfnet.nl              |     |
| symmetricom                 | nist1.symmetricom.com          |     |
| T-Online                    | ntp1.t-online.de               |     |
| timegps                     | t2.timegps.net                 |     |
| TimeNL/SIDN Labs            | ntp.time.nl                   | Historical alternative: ntp1.time.nl; current access unverified |
| Trabia                      | time-a.as43289.net             |     |
| Trabia                      | time-b.as43289.net             |     |
| Trabia                      | time-c.as43289.net             |     |
| TRC Fiord                   | ntp.fiord.ru                   |     |
| tu-berlin                   | ntps1-0.cs.tu-berlin.de        |     |
| tu-berlin                   | ntps1-1.cs.tu-berlin.de        |     |
| udel                        | mizbeaver.udel.edu             |     |
| udel                        | rackety.udel.edu               |     |
| ufe                         | time.ufe.cz                    |     |
| ufl                         | ntp-s1.cise.ufl.edu            |     |
| ufrj                        | ntps1.pads.ufrj.br             |     |
| umk                         | ntp.fizyka.umk.pl              |     |
| uni-erlangen                | ntps1-0.uni-erlangen.de        |     |
| uni-erlangen                | ntps1-1.uni-erlangen.de        |     |
| uni-stuttgart               | rustime01.rus.uni-stuttgart.de |     |
| uni-stuttgart               | rustime02.rus.uni-stuttgart.de |     |
| University of Saskatchewan  | tick.usask.ca                  |     |
| University of Saskatchewan  | tock.usask.ca                  |     |
| uregina                     | clock.uregina.ca               |     |
| US Navy                     | ntp2.usno.navy.mil             |     |
| US Navy                     | tick.usno.navy.mil             |     |
| US Navy                     | tock.usno.navy.mil             |     |
| usv                         | ntp1.usv.ro                    |     |
| usv                         | ntp3.usv.ro                    |     |
| uu                          | ntp0.nl.uu.net                 |     |
| uu                          | ntp1.nl.uu.net                 |     |
| Versatel                    | ntp1.versatel.net              |     |
| Versatel                    | ntp2.versatel.net              |     |
| Versatel                    | time.versatel.de               |     |
| VNIIFTRI                    | ntp1.niiftri.irkutsk.ru        |     |
| VNIIFTRI                    | ntp1.vniiftri.ru               |     |
| VNIIFTRI                    | ntp2.niiftri.irkutsk.ru        |     |
| VNIIFTRI                    | ntp2.vniiftri.ru               |     |
| VNIIFTRI                    | ntp21.vniiftri.ru              |     |
| VNIIFTRI                    | ntp3.vniiftri.ru               |     |
| VNIIFTRI                    | ntp4.vniiftri.ru               |     |
| VNIIFTRI                    | vniiftri.khv.ru                |     |
| VNIIFTRI                    | vniiftri2.khv.ru               |     |
| vsl                         | ntp.vsl.nl                     |     |
| Web.de                      | ntp.web.de                     |     |
| wustl                       | navobs1.wustl.edu              |     |
| YYCIX                       | ntp.yycix.ca                   |     |

## Ports

<http://www.iana.org/assignments/service-names-port-numbers/service-names-port-numbers.xhtml>
<https://en.wikipedia.org/wiki/List_of_TCP_and_UDP_port_numbers>

## Subnet

### IPv4

The address count is `2^(32 - prefix length)`, including any network and broadcast addresses. It is **not** the usable-host count: conventional subnets generally reserve two addresses, but `/31` point-to-point links use both addresses ([RFC 3021](https://www.rfc-editor.org/rfc/rfc3021)) and `/32` denotes a single address. The wildcard is the bitwise inverse of the subnet mask.

| CIDR | Subnet          | Addresses  | Wildcard      |
|------|-----------------|------------|---------------|
| /32  | 255.255.255.255 | 1          | 0.0.0.0       |
| /31  | 255.255.255.254 | 2          | 0.0.0.1       |
| /30  | 255.255.255.252 | 4          | 0.0.0.3       |
| /29  | 255.255.255.248 | 8          | 0.0.0.7       |
| /28  | 255.255.255.240 | 16         | 0.0.0.15      |
| /27  | 255.255.255.224 | 32         | 0.0.0.31      |
| /26  | 255.255.255.192 | 64         | 0.0.0.63      |
| /25  | 255.255.255.128 | 128        | 0.0.0.127     |
| /24  | 255.255.255.0   | 256        | 0.0.0.255     |
| /23  | 255.255.254.0   | 512        | 0.0.1.255     |
| /22  | 255.255.252.0   | 1024       | 0.0.3.255     |
| /21  | 255.255.248.0   | 2048       | 0.0.7.255     |
| /20  | 255.255.240.0   | 4096       | 0.0.15.255    |
| /19  | 255.255.224.0   | 8192       | 0.0.31.255    |
| /18  | 255.255.192.0   | 16,384     | 0.0.63.255    |
| /17  | 255.255.128.0   | 32,768     | 0.0.127.255   |
| /16  | 255.255.0.0     | 65,536     | 0.0.255.255   |
| /15  | 255.254.0.0     | 131,072    | 0.1.255.255   |
| /14  | 255.252.0.0     | 262,144    | 0.3.255.255   |
| /13  | 255.248.0.0     | 524,288    | 0.7.255.255   |
| /12  | 255.240.0.0     | 1,048,576  | 0.15.255.255  |
| /11  | 255.224.0.0     | 2,097,152  | 0.31.255.255  |
| /10  | 255.192.0.0     | 4,194,304  | 0.63.255.255  |
| /9   | 255.128.0.0     | 8,388,608  | 0.127.255.255 |
| /8   | 255.0.0.0       | 16,777,216 | 0.255.255.255 |

### IPv6

An IPv6 `/p` contains `2^(128 - p)` addresses and, when `n >= p`, `2^(n - p)` subnets of size `/n`. A blank cell means the enclosing prefix is smaller than a subnet of that size.

The table retains legacy **binary** shorthand: K = `2^10`, M = `2^20`, G = `2^30`, T = `2^40`, E = `2^60`, Z = `2^70`, and Y = `2^80`, not decimal SI multipliers. These are counts, not data sizes. Ordinary SLAAC LANs use `/64`; `/127` is useful for router point-to-point links ([RFC 6164](https://www.rfc-editor.org/rfc/rfc6164)).

| Prefix | /48  | /56  | /64  | /127     | # Addresses |
|--------|------|------|------|----------|-------------|
| /24    | 16M  | 4G   | 1T   | 8388608Y | 16777216Y   |
| /25    | 8M   | 2G   | 512G | 4194304Y | 8388608Y    |
| /26    | 4M   | 1G   | 256G | 2097152Y | 4194304Y    |
| /27    | 2M   | 512M | 128G | 1048576Y | 2097152Y    |
| /28    | 1M   | 256M | 64G  | 524288Y  | 1048576Y    |
| /29    | 512K | 128M | 32G  | 262144Y  | 524288Y     |
| /30    | 256K | 64M  | 16G  | 131072Y  | 262144Y     |
| /31    | 128K | 32M  | 8G   | 65536Y   | 131072Y     |
| /32    | 64K  | 16M  | 4G   | 32768Y   | 65536Y      |
| /33    | 32K  | 8M   | 2G   | 16384Y   | 32768Y      |
| /34    | 16K  | 4M   | 1G   | 8192Y    | 16384Y      |
| /35    | 8K   | 2M   | 512M | 4096Y    | 8192Y       |
| /36    | 4K   | 1M   | 256M | 2048Y    | 4096Y       |
| /37    | 2K   | 512K | 128M | 1024Y    | 2048Y       |
| /38    | 1K   | 256K | 64M  | 512Y     | 1024Y       |
| /39    | 512  | 128K | 32M  | 256Y     | 512Y        |
| /40    | 256  | 64K  | 16M  | 128Y     | 256Y        |
| /41    | 128  | 32K  | 8M   | 64Y      | 128Y        |
| /42    | 64   | 16K  | 4M   | 32Y      | 64Y         |
| /43    | 32   | 8K   | 2M   | 16Y      | 32Y         |
| /44    | 16   | 4K   | 1M   | 8Y       | 16Y         |
| /45    | 8    | 2K   | 512K | 4Y       | 8Y          |
| /46    | 4    | 1K   | 256K | 2Y       | 4Y          |
| /47    | 2    | 512  | 128K | 1Y       | 2Y          |
| /48    | 1    | 256  | 64K  | 512Z     | 1Y          |
| /49    |      | 128  | 32K  | 256Z     | 512Z        |
| /50    |      | 64   | 16K  | 128Z     | 256Z        |
| /51    |      | 32   | 8K   | 64Z      | 128Z        |
| /52    |      | 16   | 4K   | 32Z      | 64Z         |
| /53    |      | 8    | 2K   | 16Z      | 32Z         |
| /54    |      | 4    | 1K   | 8Z       | 16Z         |
| /55    |      | 2    | 512  | 4Z       | 8Z          |
| /56    |      | 1    | 256  | 2Z       | 4Z          |
| /57    |      |      | 128  | 1Z       | 2Z          |
| /58    |      |      | 64   | 512E     | 1Z          |
| /59    |      |      | 32   | 256E     | 512E        |
| /60    |      |      | 16   | 128E     | 256E        |
| /61    |      |      | 8    | 64E      | 128E        |
| /62    |      |      | 4    | 32E      | 64E         |
| /63    |      |      | 2    | 16E      | 32E         |
| /64    |      |      | 1    | 8E       | 16E         |

## IP addresses

The following lists IPv4 special-purpose allocations from [IANA](https://www.iana.org/assignments/iana-ipv4-special-registry/iana-ipv4-special-registry.xhtml), not just suballocations of `192.0.0.0/24`. The registry's Source, Destination, Forwardable, and Globally Reachable flags are distinct; registration does not guarantee a route on a particular network.

`192.0.0.0/24` is usable only where a more-specific reservation permits it. Private-use space is not globally unique, and `100.64.0.0/10` is shared address space, not another RFC 1918 private range.

|        Address Block           |                  Name                     |                 RFC                   | Allocation Date   | Termination Date   |
|:------------------------------:|:-----------------------------------------:|:-------------------------------------:|:-----------------:|:------------------:|
|           0.0.0.0/8            |              "This network"               |         [RFC791], Section 3.2         |      1981-09      |        N/A         |
|           0.0.0.0/32           |        "This host on this network"        |      [RFC1122], Section 3.2.1.3       |      1981-09      |        N/A         |
|           10.0.0.0/8           |                Private-Use                |               [RFC1918]               |      1996-02      |        N/A         |
|         100.64.0.0/10          |           Shared Address Space            |               [RFC6598]               |      2012-04      |        N/A         |
|          127.0.0.0/8           |                 Loopback                  |      [RFC1122], Section 3.2.1.3       |      1981-09      |        N/A         |
|         169.254.0.0/16         |                Link Local                 |               [RFC3927]               |      2005-05      |        N/A         |
|         172.16.0.0/12          |                Private-Use                |               [RFC1918]               |      1996-02      |        N/A         |
|        192.0.0.0/24            |         IETF Protocol Assignments         |        [RFC6890], Section 2.1         |      2010-01      |        N/A         |
|          192.0.0.0/29          |      IPv4 Service Continuity Prefix       |               [RFC7335]               |      2011-06      |        N/A         |
|          192.0.0.8/32          |            IPv4 dummy address             |               [RFC7600]               |      2015-03      |        N/A         |
|          192.0.0.9/32          |       Port Control Protocol Anycast       |               [RFC7723]               |      2015-10      |        N/A         |
|         192.0.0.10/32          | Traversal Using Relays around NAT Anycast |               [RFC8155]               |      2017-02      |        N/A         |
| 192.0.0.170/32, 192.0.0.171/32 |           NAT64/DNS64 Discovery           |    [RFC8880], [RFC7050], Section 2.2    |      2013-02      |        N/A         |
|          192.0.2.0/24          |        Documentation (TEST-NET-1)         |               [RFC5737]               |      2010-01      |        N/A         |
|        192.31.196.0/24         |                 AS112-v4                  |               [RFC7535]               |      2014-12      |        N/A         |
|        192.52.193.0/24         |                    AMT                    |               [RFC7450]               |      2014-12      |        N/A         |
|         192.88.99.0/24         |      Deprecated (6to4 Relay Anycast)      |               [RFC7526]               |      2001-06      |      2015-03       |
|         192.88.99.2/32         |         6a44-relay anycast address        |               [RFC6751]               |      2012-10      |        N/A         |
|         192.168.0.0/16         |                Private-Use                |               [RFC1918]               |      1996-02      |        N/A         |
|        192.175.48.0/24         |      Direct Delegation AS112 Service      |               [RFC7534]               |      1996-01      |        N/A         |
|         198.18.0.0/15          |               Benchmarking                |               [RFC2544]               |      1999-03      |        N/A         |
|        198.51.100.0/24         |        Documentation (TEST-NET-2)         |               [RFC5737]               |      2010-01      |        N/A         |
|         203.0.113.0/24         |        Documentation (TEST-NET-3)         |               [RFC5737]               |      2010-01      |        N/A         |
|          240.0.0.0/4           |                 Reserved                  |         [RFC1112], Section 4          |      1989-08      |        N/A         |
|       255.255.255.255/32       |             Limited Broadcast             | [RFC8190], [RFC919], Section 7 |      1984-10      |        N/A         |

The more-specific `192.88.99.2/32` entry has its own status; do not infer it from the terminated enclosing 6to4 allocation. For IPv6, consult the separate [IANA IPv6 special-purpose registry](https://www.iana.org/assignments/iana-ipv6-special-registry/iana-ipv6-special-registry.xhtml).

[RFC791]: https://www.rfc-editor.org/rfc/rfc791
[RFC1122]: https://www.rfc-editor.org/rfc/rfc1122
[RFC1918]: https://www.rfc-editor.org/rfc/rfc1918
[RFC6598]: https://www.rfc-editor.org/rfc/rfc6598
[RFC3927]: https://www.rfc-editor.org/rfc/rfc3927
[RFC6890]: https://www.rfc-editor.org/rfc/rfc6890
[RFC7335]: https://www.rfc-editor.org/rfc/rfc7335
[RFC7600]: https://www.rfc-editor.org/rfc/rfc7600
[RFC7723]: https://www.rfc-editor.org/rfc/rfc7723
[RFC8155]: https://www.rfc-editor.org/rfc/rfc8155
[RFC8880]: https://www.rfc-editor.org/rfc/rfc8880
[RFC7050]: https://www.rfc-editor.org/rfc/rfc7050
[RFC5737]: https://www.rfc-editor.org/rfc/rfc5737
[RFC7535]: https://www.rfc-editor.org/rfc/rfc7535
[RFC7450]: https://www.rfc-editor.org/rfc/rfc7450
[RFC7526]: https://www.rfc-editor.org/rfc/rfc7526
[RFC6751]: https://www.rfc-editor.org/rfc/rfc6751
[RFC7534]: https://www.rfc-editor.org/rfc/rfc7534
[RFC2544]: https://www.rfc-editor.org/rfc/rfc2544
[RFC1112]: https://www.rfc-editor.org/rfc/rfc1112
[RFC8190]: https://www.rfc-editor.org/rfc/rfc8190
[RFC919]: https://www.rfc-editor.org/rfc/rfc919

Further, useful lists:

- [IPv4 Blocks](https://en.wikipedia.org/wiki/List_of_assigned_/8_IPv4_address_blocks)
- [Reserved IP Addresses](https://en.wikipedia.org/wiki/Reserved_IP_addresses)
- [IP ranges by country](https://github.com/herrbischoff/country-ip-blocks)
- [Cybercrime IP Feed](https://iplists.firehol.org/)

### IPv4 possible notations

Examples of historical `inet_aton`-style representations of `8.8.8.8` ([source](https://lucb1e.com/randomprojects/php/funnip.php?ip=8.8.8.8)). Some parsers accept decimal, octal, hexadecimal, or fewer than four components; modern strict parsers may reject them. This is not an exhaustive list. Use canonical dotted-decimal addresses for portable configuration and consistent validation.

- 8.8.8.8
- 134744072
- 0x8080808
- 01002004010
- 8.526344
- 8.0x80808
- 8.02004010
- 8.8.2056
- 8.8.0x808
- 8.8.04010
- 8.8.8.0x8
- 8.8.8.010
- 8.8.0x8.8
- 8.8.0x8.0x8
- 8.8.0x8.010
- 8.8.010.8
- 8.8.010.0x8
- 8.8.010.010
- 8.0x8.2056
- 8.0x8.0x808
- 8.0x8.04010
- 8.0x8.8.8
- 8.0x8.8.0x8
- 8.0x8.8.010
- 8.0x8.0x8.8
- 8.0x8.0x8.0x8
- 8.0x8.0x8.010
- 8.0x8.010.8
- 8.0x8.010.0x8
- 8.0x8.010.010
- 8.010.2056
- 8.010.0x808
- 8.010.04010
- 8.010.8.8
- 8.010.8.0x8
- 8.010.8.010
- 8.010.0x8.8
- 8.010.0x8.0x8
- 8.010.0x8.010
- 8.010.010.8
- 8.010.010.0x8
- 8.010.010.010
- 0x8.526344
- 0x8.0x80808
- 0x8.02004010
- 0x8.8.2056
- 0x8.8.0x808
- 0x8.8.04010
- 0x8.8.8.8
- 0x8.8.8.0x8
- 0x8.8.8.010
- 0x8.8.0x8.8
- 0x8.8.0x8.0x8
- 0x8.8.0x8.010
- 0x8.8.010.8
- 0x8.8.010.0x8
- 0x8.8.010.010
- 0x8.0x8.2056
- 0x8.0x8.0x808
- 0x8.0x8.04010
- 0x8.0x8.8.8
- 0x8.0x8.8.0x8
- 0x8.0x8.8.010
- 0x8.0x8.0x8.8
- 0x8.0x8.0x8.0x8
- 0x8.0x8.0x8.010
- 0x8.0x8.010.8
- 0x8.0x8.010.0x8
- 0x8.0x8.010.010
- 0x8.010.2056
- 0x8.010.0x808
- 0x8.010.04010
- 0x8.010.8.8
- 0x8.010.8.0x8
- 0x8.010.8.010
- 0x8.010.0x8.8
- 0x8.010.0x8.0x8
- 0x8.010.0x8.010
- 0x8.010.010.8
- 0x8.010.010.0x8
- 0x8.010.010.010
- 010.526344
- 010.0x80808
- 010.02004010
- 010.8.2056
- 010.8.0x808
- 010.8.04010
- 010.8.8.8
- 010.8.8.0x8
- 010.8.8.010
- 010.8.0x8.8
- 010.8.0x8.0x8
- 010.8.0x8.010
- 010.8.010.8
- 010.8.010.0x8
- 010.8.010.010
- 010.0x8.2056
- 010.0x8.0x808
- 010.0x8.04010
- 010.0x8.8.8
- 010.0x8.8.0x8
- 010.0x8.8.010
- 010.0x8.0x8.8
- 010.0x8.0x8.0x8
- 010.0x8.0x8.010
- 010.0x8.010.8
- 010.0x8.010.0x8
- 010.0x8.010.010
- 010.010.2056
- 010.010.0x808
- 010.010.04010
- 010.010.8.8
- 010.010.8.0x8
- 010.010.8.010
- 010.010.0x8.8
- 010.010.0x8.0x8
- 010.010.0x8.010
- 010.010.010.8
- 010.010.010.0x8
- 010.010.010.010

## TTL as OS identifier

An observed IPv4 TTL is only a weak fingerprint: routers decrement it, applications can override it, and network devices may normalize it. IPv6 uses Hop Limit instead. You cannot reliably identify an OS from one observed value.

The following preserves a historical collection of stack/version observations, not verified defaults for every release. Some rows conflict because settings and measurement conditions differ. Linux documents an initial `ip_default_ttl` of **64**, including the [Linux 2.4 documentation](https://cdn.kernel.org/pub/linux/kernel/people/marcelo/linux-2.4/Documentation/networking/ip-sysctl.txt); it is configurable.

| OS                | Version               | Protocol     | TTL |
|-------------------|-----------------------|--------------|-----|
| *nix (Linux/Unix) |                       |              | 64  |
| AIX               | 3.2, 4.1              | ICMP         | 255 |
| AIX               |                       | TCP          | 60  |
| AIX               |                       | UDP          | 30  |
| BSDI              | BSD/OS 3.1 and 4.0    | ICMP         | 255 |
| Cisco             |                       | ICMP         | 254 |
| Compaq            | Tru64 v5.0            | ICMP         | 64  |
| DEC Pathworks     | V5                    | TCP and UDP  | 30  |
| Foundry           |                       | ICMP         | 64  |
| FreeBSD           | 5                     | ICMP         | 64  |
| FreeBSD           | 3.4, 4.0              | ICMP         | 255 |
| FreeBSD           | 2.1R                  | TCP and UDP  | 64  |
| HP-UX             | 9.0x                  | TCP and UDP  | 30  |
| HP-UX             | 11                    | ICMP         | 255 |
| HP-UX             | 11                    | TCP          | 64  |
| HP-UX             | 10.2                  | ICMP         | 255 |
| HP-UX             | 10.01                 | TCP and UDP  | 64  |
| Irix              | 6.x                   | TCP and UDP  | 60  |
| Irix              | 6.5.3, 6.5.8          | ICMP         | 255 |
| Irix              | 5.3                   | TCP and UDP  | 60  |
| Linux             | Red Hat 9             | ICMP and TCP | 64  |
| Linux             | 2.4 kernel (documented default) | ICMP | 64 |
| Linux             | 2.2.14 kernel         | ICMP         | 255 |
| Linux             | 2.0.x kernel          | ICMP         | 64  |
| MPE/IX (HP)       |                       | ICMP         | 200 |
| MacOS/MacTCP      | X (10.5.6)            | ICMP/TCP/UDP | 64  |
| MacOS/MacTCP      | 2.0.x                 | TCP and UDP  | 60  |
| NetBSD            |                       | ICMP         | 255 |
| Netgear FVG318    |                       | ICMP and UDP | 64  |
| OS/2              |                       | TCP/IP 3.0   | 64  |
| OSF/1             | V3.2A                 | TCP          | 60  |
| OSF/1             | V3.2A                 | UDP          | 30  |
| OpenBSD           | 2.6 & 2.7             | ICMP         | 255 |
| OpenVMS           | 07.01.2002            | ICMP         | 255 |
| Solaris           | 2.8                   | TCP          | 64  |
| Solaris           | 2.5.1, 2.6, 2.7, 2.8  | ICMP         | 255 |
| Solaris/AIX       |                       |              | 254 |
| Stratus           | TCP_OS (14.3+)        | TCP and UDP  | 64  |
| Stratus           | TCP_OS (14.2-)        | TCP and UDP  | 30  |
| Stratus           | TCP_OS                | ICMP         | 255 |
| Stratus           | STCP                  | ICMP/TCP/UDP | 60  |
| SunOS             | 5.7                   | ICMP and TCP | 255 |
| SunOS             | 4.1.3/4.1.4           | TCP and UDP  | 60  |
| Ultrix            | V4.2 – 4.5            | ICMP         | 255 |
| Ultrix            | V4.1/V4.2A            | TCP          | 60  |
| Ultrix            | V4.1/V4.2A            | UDP          | 30  |
| VMS/Multinet      |                       | TCP and UDP  | 64  |
| VMS/TCPware       |                       | TCP          | 60  |
| VMS/TCPware       |                       | UDP          | 64  |
| VMS/UCX           |                       | TCP and UDP  | 128 |
| VMS/Wollongong    | 1.1.1.1               | TCP          | 128 |
| VMS/Wollongong    | 1.1.1.1               | UDP          | 30  |
| Windows           | for Workgroups        | TCP and UDP  | 32  |
| Windows           | XP                    | ICMP/TCP/UDP | 128 |
| Windows           | Vista                 | ICMP/TCP/UDP | 128 |
| Windows           | Server 2008           | ICMP/TCP/UDP | 128 |
| Windows           | Server 2003           |              | 128 |
| Windows           | NT 4.0 SP6+           |              | 128 |
| Windows           | NT 4.0 SP5-           |              | 32  |
| Windows           | NT 4.0                | TCP and UDP  | 128 |
| Windows           | NT 4 WRKS SP 3, SP 6a | ICMP         | 128 |
| Windows           | NT 4 Server SP4       | ICMP         | 128 |
| Windows           | NT 3.51               | TCP and UDP  | 32  |
| Windows           | ME                    | ICMP         | 128 |
| Windows           | 98, 98 SE             | ICMP         | 128 |
| Windows           | 98                    | ICMP         | 32  |
| Windows           | 98                    | TCP          | 128 |
| Windows           | 95                    | TCP and UDP  | 32  |
| Windows           | 7                     | ICMP/TCP/UDP | 128 |
| Windows           | 2000 pro              | ICMP/TCP/UDP | 128 |
| Windows           | 2000 family           | ICMP         | 128 |
| Windows           | 10                    | ICMP/TCP/UDP | 128 |
| Windows           |                       |              | 128 |
| juniper           |                       | ICMP         | 64  |

## TCP Fingerprints

A TCP fingerprint combines observed IP/TCP fields and option patterns into a probabilistic clue about a network stack. Routing, tunnels, NAT, proxies, offload, and configuration can change those observations; none of these fields uniquely identifies an OS.

| #  | Field/Option                     | Typical Values / Patterns                         | What It Usually Indicates                                                               |
|----|----------------------------------|---------------------------------------------------|-----------------------------------------------------------------------------------------|
| 1 | MSS (Maximum Segment Size) | 1460, 1440, 1380, 536 | With a 1500-byte MTU and base headers, 1460 is typical for IPv4 and 1440 for IPv6; tunnels and path constraints alter this. Not an OS signature by itself. |
| 2 | Window Scale | Shift count 0–14; multiplier `2^shift` | A shift of 8 means a multiplier of 256; 256 or 512 cannot be the encoded shift count. Negotiated in SYNs; SYN window fields themselves are not scaled. |
| 3 | SACK Permitted | Present/absent in SYN | Advertises selective-acknowledgment capability; depends on stack and configuration. |
| 4 | Timestamps Option | Present/absent | A configurable TCP capability, not a universal Linux/macOS/Windows distinction. |
| 5 | ECN (Explicit Congestion Notification) | TCP negotiation flags and IP ECN field | Indicates congestion-notification negotiation/use, not a browser or OS identity. |
| 6 | Window Size | 65535, 5840, 64240, 29200 | The 16-bit advertised field and negotiated scale reflect receive-buffer and connection state; these values are not exclusive to one OS. |
| 7 | TTL (Time To Live) | 64, 128, 255 are common initial values | Observed TTL is affected by hop count and configuration; IPv6 uses Hop Limit. |
| 8 | IP Version | 4 or 6 | Reflects available connectivity and address selection, not how advanced a user is. |
| 9 | Source Port Range | Common defaults: Linux 32768–60999; modern Windows 49152–65535 | Ephemeral ranges are configurable and NAT may rewrite ports; older Windows commonly used 1025–5000. |
| 10 | TCP Option Ordering | MSS, SACK, Timestamp, WS, among other orders | Useful as one heuristic in a multi-field signature; shared implementations and intermediaries can produce the same order. |

### TLS fingerprints

TLS fields require observing the TLS handshake, not just TCP headers. They usually characterize an application or library configuration, not necessarily the underlying OS. A TLS-terminating proxy can replace the fingerprint.

| # | Field/Option | Typical Values / Patterns | Interpretation |
|---|--------------|---------------------------|----------------|
| 11 | TLS versions | TLS 1.2, TLS 1.3 | Inspect offered/negotiated versions; the TLS 1.3 ClientHello retains a legacy version field, so that field alone is insufficient. |
| 12 | Cipher suites | Ordered list in ClientHello | Can provide clues about a TLS library/application; not a guaranteed browser identity. |
| 13 | TLS extensions | Supported Groups, ALPN, SNI, Supported Versions | Presence and ordering can contribute to a fingerprint but vary with configuration and protocol evolution. |

References: [RFC 7323 (window scaling and timestamps)](https://www.rfc-editor.org/rfc/rfc7323), [Linux IP sysctls](https://docs.kernel.org/networking/ip-sysctl.html), [Windows dynamic port ranges](https://learn.microsoft.com/en-us/troubleshoot/windows-server/networking/default-dynamic-port-range-tcpip-chang), [RFC 8915 (NTS)](https://www.rfc-editor.org/rfc/rfc8915), and [RFC 8446 (TLS 1.3)](https://www.rfc-editor.org/rfc/rfc8446).
