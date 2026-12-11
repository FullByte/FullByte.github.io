---
date: 2023-12-22
modified: 2026-12-11
description: Historical latency estimates, network transfer calculations, and illustrative mobile data rates.
tags:
- Tech
- Standards
---

# Speed

## Latency Table

These are historical, order-of-magnitude estimates from the widely circulated "latency numbers every programmer should know" lists, not current hardware benchmarks. Cache levels, CPU frequency, memory placement, storage, compression input, and contention all affect measurements. A disk seek refers to a mechanical hard disk, not an SSD.

The network serialization row is calculated explicitly for a **1 KiB payload at 1 Gbit/s**, excluding headers, framing, queueing, propagation, and retransmission. It is not an end-to-end latency measurement. The other values retain the older reference estimates.

| Medium                             | nanoseconds      | milliseconds |
|------------------------------------|------------------|--------------|
| L1 cache reference                 | 0.5 ns           | 0.0000005 ms |
| Branch mispredict                  | 5 ns             | 0.000005 ms  |
| L2 cache reference                 | 7 ns             | 0.000007 ms  |
| Mutex lock/unlock                  | 25 ns            | 0.000025 ms  |
| Main memory reference              | 100 ns           | 0.0001 ms    |
| Compress approximately 1 KB with Zippy (later open-sourced as Snappy) | 3,000 ns | 0.003 ms |
| Serialize 1 KiB payload at 1 Gbit/s | 8,192 ns         | 0.008192 ms  |
| Read 1 MB sequentially from memory | 250,000 ns       | 0.25 ms      |
| Round trip within same datacenter  | 500,000 ns       | 0.5 ms       |
| Read 1 MB sequentially from SSD    | 1,000,000 ns     | 1 ms         |
| Mechanical disk seek               | 10,000,000 ns    | 10 ms        |
| Read 1 MB sequentially from disk   | 20,000,000 ns    | 20 ms        |
| Send packet California → Netherlands → California | 150,000,000 ns | 150 ms |

`1 ms = 1,000,000 ns`. For a transfer, serialization time is `payload bits / link bit rate`; throughput and latency are different quantities. `1 byte = 8 bits`, so 100 Mbit/s is at most 12.5 MB/s before overhead. Network Mbit/s uses decimal millions; KiB means 1,024 bytes.

Reference: [Colin Scott's interactive latency estimates](https://colin-scott.github.io/personal_website/research/interactive_latency.html). Measure the actual workload and report distributions or percentiles, not just a single average.

## Mobile internet download speeds

These are selected radio profiles and rough historical examples, **not universal technology maxima or measured worldwide averages**. Icons depend on the device and operator. Radio conditions, spectrum bandwidth, carrier aggregation, MIMO, cell load, backhaul, and the tariff all affect actual throughput.

The last column preserves the original cheat-sheet examples; no measurement date, geography, or dataset was supplied, so they should not be treated as predictions. The GPRS/EDGE peaks assume ideal eight-slot configurations; many devices support fewer slots.

| Gen | Short | Technology / example profile | Illustrative peak downlink | Historical download example (unverified) |
|:---:|:-----:|:------------------:|:------------------:|:------------------:|
| 2G  | G   | GPRS | 0.171 Mbit/s | <0.1 Mbit/s |
| 2G  | E   | EDGE (EGPRS) | 0.474 Mbit/s | 0.1 Mbit/s |
| 3G  | 3G  | UMTS, basic profile | 0.384 Mbit/s | 0.1 Mbit/s |
| 3G  | H   | HSPA, selected profile | 7.2 Mbit/s | 1.5 Mbit/s |
| 3G  | H+  | HSPA+, selected profile | 21 Mbit/s | 4 Mbit/s |
| 3G  | H+  | DC-HSPA+, selected profile | 42 Mbit/s | 8 Mbit/s |
| 4G  | 4G  | LTE Category 4 | 150 Mbit/s | 15 Mbit/s |
| 4G+ | 4G+ | LTE-Advanced Cat6 | 300 Mbit/s | 30 Mbit/s |
| 4G+ | 4G+ | LTE-Advanced Cat9 | 450 Mbit/s | 45 Mbit/s |
| 4G+ | 4G+ | LTE-Advanced Cat12 | 600 Mbit/s | 60 Mbit/s |
| 4G+ | 4G+ | LTE-Advanced Cat16 | Approximately 979 Mbit/s | 90 Mbit/s |
| 5G  | 5G  | IMT-2020 / 5G | 20,000 Mbit/s IMT-2020 peak-downlink requirement | 150–200 Mbit/s |

The 5G figure is an **ITU evaluation requirement**, not a promise that a handset or live network delivers it, nor an absolute ceiling for every implementation. IMT-2020's 100 Mbit/s downlink user-experienced requirement is also an evaluation metric under specified conditions, not a global average. The earlier 1,000–10,000 Mbit/s example was not a maximum for all 5G systems.

Reference: [ITU-R M.2410, minimum performance requirements for IMT-2020](https://www.itu.int/pub/R-REP-M.2410).
