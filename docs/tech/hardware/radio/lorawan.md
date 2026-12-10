---
date: 2024-12-05
modified: 2024-12-05
description: LoRa versus LoRaWAN, with photos of CircuitMess Chatter peer-to-peer communicators.
tags:
- Tech
- Hardware
---

# LoRa and LoRaWAN

**LoRa** is a radio modulation technology. **LoRaWAN** defines a networking protocol and architecture commonly used with LoRa radios. A LoRa-capable device does not automatically implement LoRaWAN.

A typical LoRaWAN path is **end device -> gateway -> network server -> application server**. The gateway forwards radio packets over an IP connection; the network server handles network-level processing. The network can be private and does not inherently require a public Internet service. See the [LoRa Alliance overview](https://lora-alliance.org/about-lorawan/).

A LoRaWAN installation needs a compatible device stack, network provisioning and the appropriate regional radio settings. These are separate from simply exchanging radio packets between two devices.

## Chatter

[CircuitMess Chatter](https://circuitmess.com/products/chatter) is a pair of DIY wireless communicators. Its [stock firmware](https://github.com/CircuitMess/Chatter-Firmware) uses a custom peer-to-peer message protocol over LoRa, rather than a LoRaWAN gateway/network-server setup.

These photos show text and picture messages on Chatter devices. They are examples of direct radio chat, not proof of a LoRaWAN join or gateway connection.

![Text-message conversation on a CircuitMess Chatter](_chatter1.webp)

![Picture message on a CircuitMess Chatter](_chatter2.webp)

![Text and picture messages on a CircuitMess Chatter](_chatter3.webp)
