---
date: 2024-05-20
modified: 2024-05-20
tags:
- Making
- Hardware
---

# deej

[deej](https://github.com/omriharel/deej) is an open-source hardware volume mixer for Windows and Linux. Physical sliders can control individual applications or the master volume.

It needs both microcontroller firmware and the deej desktop client: the firmware sends slider values over USB serial, and the client changes the computer's audio levels. It is not a standalone USB keyboard. The upstream [configuration guide](https://github.com/omriharel/deej#slider-mapping-configuration) explains slider mappings and serial-port settings.

![Deej](_deej1.webp)
