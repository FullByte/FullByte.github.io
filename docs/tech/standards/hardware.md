---
date: 2023-12-22
modified: 2023-12-22
description: Motherboard form factors, network rates, storage formats, display resolutions, and illustrative latency ranges.
tags:
- Tech
- Standards
---

# Hardware

## Motherboard Form Factors

Dimensions are nominal; inch values are rounded. Check the actual board dimensions, mounting points, and case specifications, especially for boards marketed as E-ATX.

| Form Factor      | Size (WxL)  | Size (WxL) cm   | Description                                                                                                 |
|------------------|-------------|-----------------|-------------------------------------------------------------------------------------------------------------|
| ATX              | 12" x 9.6"  | 30.5cm x 24.4cm | Standard size, widely used in mid to full-sized desktops. Supports multiple expansion slots.                |
| Micro-ATX (mATX) | 9.6" x 9.6" | 24.4cm x 24.4cm | A smaller version of ATX. Fewer expansion slots but maintains compatibility with ATX cases.                 |
| Mini-ITX         | 6.7" x 6.7" | 17cm x 17cm     | Compact form factor, popular for small form factor (SFF) builds. Typically has one expansion slot.          |
| Extended ATX     | Varies; often 12" x 13" | Varies; often 30.5cm x 33cm | Vendor-dependent label for larger boards; not a guarantee of one size or case compatibility. |
| Nano-ITX         | 4.7" x 4.7" | 12cm x 12cm     | Even smaller than Mini-ITX. Less common and used for specialized applications.                              |
| Pico-ITX         | 3.9" x 2.8" | 10cm x 7.2cm    | One of the smallest form factors. Limited expansion and I/O capabilities.                                   |
| BTX (full-size)  | 12.8" x 10.5" | 32.5cm x 26.7cm | Intended as an ATX successor with a different layout; microBTX and picoBTX have smaller widths.             |
| FlexATX          | 9.0" x 7.5" | 22.9cm x 19.1cm | A variation of ATX with a smaller size. Less common.                                                        |
| Mini-DTX         | 8.0" x 6.7" | 20.3cm x 17cm   | Slightly larger than Mini-ITX, allowing for an extra expansion slot.                                        |

## Network

Rates below are nominal PHY/link rates or explicitly identified examples and targets, not application throughput. Wi-Fi maxima require the standard's highest supported channel width, stream count, and modulation; most devices support much less. Mbps and Gbps measure bits per second, not bytes per second.

| Standard                            | Rate               | Description                                                 |
|-------------------------------------|--------------------|-------------------------------------------------------------|
| Ethernet (10BASE-T)                 | 10 Mbps            | Early standard for wired LANs.                              |
| Ethernet (100BASE-TX/Fast Ethernet) | 100 Mbps           | Increased speed over original Ethernet.                     |
| Gigabit Ethernet (1000BASE-T)       | 1 Gbps             | High-speed wired LANs, backbone for many networks.          |
| 10 Gigabit Ethernet                 | 10 Gbps            | Very high-speed wired LANs, used for data centers.          |
| Wi-Fi 802.11a                       | Up to 54 Mbps      | Operates in 5 GHz band, less interference than 2.4 GHz.     |
| Wi-Fi 802.11b                       | Up to 11 Mbps      | Early Wi-Fi standard, operates in 2.4 GHz band.             |
| Wi-Fi 802.11g                       | Up to 54 Mbps      | Improved speed over 802.11b, operates in 2.4 GHz band.      |
| Wi-Fi 802.11n                       | Up to 600 Mbps     | MIMO technology, operates in both 2.4 GHz and 5 GHz bands.  |
| Wi-Fi 802.11ac (Wi-Fi 5)            | Up to 6.93 Gbps    | 5 GHz PHY; maximum uses 8 spatial streams and a 160 MHz channel. |
| Wi-Fi 802.11ax (Wi-Fi 6/6E)         | Up to 9.6 Gbps     | Wi-Fi 6 commonly uses 2.4/5 GHz; Wi-Fi 6E adds 6 GHz where permitted. |
| LoRa                                | Configuration-dependent; typically a few kbps | Long-range, low-power modulation; rate depends on bandwidth, spreading factor, and coding rate. |
| Bluetooth 4.2 LE                    | 1 Mbps PHY        | Low Energy rate, not a description of Bluetooth Classic/EDR rates. |
| Bluetooth 5 LE                      | Up to 2 Mbps PHY   | Optional LE 2M PHY; LE Coded trades data rate for greater range. |
| 5G NR                               | 20 Gbps peak downlink target | IMT-2020 evaluation target, not routine single-device throughput. |
| 4G LTE-Advanced                     | 1 Gbps low-mobility target | [IMT-Advanced research target](https://www.itu.int/en/ITU-R/study-groups/rsg5/rwp5d/imt-adv/Pages/default.aspx), not a fixed LTE category limit or routine service rate. |
| 3G UMTS                             | 384 kbps (early mobile example) | Rates vary; later HSPA upgrades provide substantially higher rates. |
| Zigbee                              | 250 kbps (2.4 GHz) | Low power, mesh networking for home automation.             |
| Z-Wave                              | 9.6, 40, or 100 kbps | Depends on PHY and region; mesh networking primarily for home automation. |
| NFC                                 | 424 kbps           | Short-range, often used for contactless payments.           |
| Thread                              | 250 kbps           | Low-power, mesh networking for home IoT.                    |

## Storage

The decade-based ranges are illustrative consumer-market history, not standardized capacities or exhaustive limits.

### Floppy Disks

- 8-inch: 80 KB to 1.2 MB
- 5.25-inch: 110 KB to 1.2 MB
- 3.5-inch: 720 KB (DD), 1.44 MB (HD), or 2.88 MB (ED)

Floppy capacity labels use historical conventions: a standard "1.44 MB" disk holds 1,474,560 bytes, not 1.44 million bytes.

### Hard Disk Drives (HDDs)

- 1990s: 40 MB to 10 GB
- 2000s: 20 GB to 500 GB
- 2010s: 500 GB to 4 TB became common for consumer devices
- 2020s: 2 TB to 16 TB (and even larger capacities for enterprise solutions)

### Solid-State Drives (SSDs)

- Late 2000s: 32 GB to 256 GB
- Early 2010s: 128 GB to 1 TB
- Late 2010s: 256 GB to 4 TB became more standard for consumer devices
- 2020s: 512 GB to 8 TB (with enterprise solutions offering even larger capacities)

### Optical Discs

- CD-ROM: ~700 MB
- DVD: 4.7 GB (single layer) to 8.5 GB (dual layer)
- Blu-ray: 25 GB (single layer) to 50 GB (dual layer), with higher capacities like 100 GB for triple-layer discs

### Flash Drives (USB Sticks)

- Early 2000s: 32 MB to 512 MB
- Late 2000s: 1 GB to 16 GB
- 2010s: 8 GB to 128 GB became common
- 2020s: 16 GB to 1 TB (though larger capacities like 2 TB exist, they're less common)

### SD Cards

The [SD Association defines these capacity classes](https://www.sdcard.org/developers/sd-standard-overview/capacity-sd-sdhc-sdxc-sduc/); the ranges do not imply that every capacity is commercially available or supported by every reader.

- SD: up to 2 GB
- SDHC: over 2 GB, up to 32 GB
- SDXC: over 32 GB, up to 2 TB
- SDUC: over 2 TB, up to 128 TB

## Screen standards

### Resolution

Pixel dimensions alone do not specify refresh rate, interlacing, or aspect ratio.

Standard Definition (SD) examples:

- 720 x 480 (NTSC DVD)
- 720 x 576 (PAL DVD)

High Definition (HD):

- 1280 x 720 (720p)
- 1920 x 1080 (1080p or Full HD)

Ultra High Definition (UHD):

- 3840 x 2160 (4K or UHD)
- 7680 x 4320 (8K or Super Hi-Vision)

Others:

- 640 x 480 (VGA; a computer-display resolution)
- 1600 x 900 (HD+)
- 2560 x 1440 (QHD/Quad HD; not UHD or DCI 2K)
- 2048 x 1080 (DCI 2K)
- 4096 x 2160 (DCI 4K)

Mobile and Tablet Resolutions:

- 800 x 480 (WVGA)
- 1136 x 640 (iPhone 5/5S/5C)
- 1334 x 750 (iPhone 6/6S/7/8)
- 1920 x 1200 (WUXGA)
- 2048 x 1536 (iPad Retina)
- 2560 x 1600 (Nexus 10, WQXGA)

Computer Monitors:

- 1024 x 768 (XGA)
- 1280 x 1024 (SXGA)
- 1440 x 900 (WXGA+)
- 1680 x 1050 (WSXGA+)
- 1920 x 1200 (WUXGA)

### Pixels per Inch

To calculate pixels per inch, divide the pixel diagonal by the physical diagonal in inches: `PPI = sqrt(width_px^2 + height_px^2) / diagonal_inches`.

![screen PPI formula](_screens_PPI_formula1.webp)

For example, for a 5-inch screen with a resolution of 1920 x 1080:

![screen PPI formula](_screens_PPI_formula2.webp)

So, the PPI would be approximately 440.58 for this screen.

Some other examples:

- 13.3" @ 1080p = 165.63 PPI
- 22" @ 1080p = 100.13 PPI
- 25" @ 1080p = 88.12 PPI
- 22" @ 1440p = 133.51 PPI
- 24" @ 1440p = 122.38 PPI
- 25" @ 1440p = 117.49 PPI
- 27" @ 1440p = 108.79 PPI
- 32" @ 1440p = 91.79 PPI
- 27" @ 4k = 163.18 PPI
- 36" @ 4k = 122.38 PPI
- 50" @ 4k = 88.12 PPI

## Response Times

These are illustrative estimates and example service targets, not universal standards or guarantees. Measurements depend on workload, hardware, network path, and test conditions; distinguish averages from tail percentiles such as p95 and p99.

### Display Monitors

The ranges refer to example pixel-transition times, not total input lag. Fast modern panels can fall outside these ranges; gray-to-gray and moving-picture response-time figures are not interchangeable.

- TN (Twisted Nematic) panels: 1ms - 5ms
- IPS (In-Plane Switching) panels: 4ms - 10ms
- OLED panels: Typically under 1ms

### Web Servers

Example classification; specify whether measuring time to first byte or the complete response, and whether measuring at the server or client.

- Fast response: Under 200ms
- Average response: 200ms - 500ms
- Slow response: Over 500ms

### Databases

- In-memory databases (like Redis): Sub-millisecond to a few milliseconds
- Traditional relational databases (like MySQL, PostgreSQL): Single-digit milliseconds for simple queries, but complex operations can take much longer

### APIs (Application Programming Interfaces)

A separate example classification, not an industry-wide SLA; define the measurement boundary and percentile before comparing services.

- Fast response: Under 100ms
- Average response: 100ms - 300ms
- Slow response: Over 300ms

### Customer Support (for IT-related issues)

Example first-response targets, not resolution deadlines. Actual priorities and SLAs depend on the support agreement.

- Immediate/Urgent: Within 1 hour or less
- High priority: Within 4 hours
- Medium priority: Within 24 hours
- Low priority: Within 72 hours or more

### Disk Access

- NVMe SSDs: Typically under 0.1ms
- SATA SSDs: Around 0.2ms - 0.5ms
- HDDs: 5ms - 10ms (for 7200 RPM drives), 15ms - 20ms (for 5400 RPM drives)

### Network Latency

- Local Area Network (LAN): Under 1ms
- Wide Area Network (WAN) or Internet: Varies widely based on distance, routing, and other factors. Can range from a few milliseconds to several hundred milliseconds.

### Cloud Services

- Content Delivery Networks (CDNs): Tens of milliseconds, depending on the user's proximity to the nearest edge location
- Cloud storage (like AWS S3, Google Cloud Storage): Typically tens to hundreds of milliseconds, depending on the operation and network conditions
