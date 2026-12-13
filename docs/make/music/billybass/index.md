---
date: 2023-12-22
modified: 2023-12-22
description: My Bluetooth Billy Bass build with Arduino-controlled mouth and body movement.
tags:
- Making
- Music
---

# Billy Bass

I followed this [guide](https://maker.pro/arduino/projects/how-to-animate-billy-bass-with-bluetooth-audio-source) to build my own Bluetooth Billy Bass.

Shopping List:

- Big Mouth Billy Bass
- Arduino Nano-compatible board with ATmega328P and CH340 USB interface
- MX1508 dual H-bridge motor-driver board
- Amplifier board (Audio Amplifier Board, DROK 5W+5W Mini Amplifier Board PAM8406 DC 5V Digital Stereo Power Amp 2.0 Dual Channel Class D)
- Bluetooth module (Bluetooth Board, DROK 12V Audio Receiver Blue~Tooth Module DC 5V-12V)
- Speakers (Gikfun 4Ohm 40mm Diameter 3W Full Range Audio Speaker Stereo Woofer Loudspeaker for Arduino)
- Micro-USB board (Female Micro USB to DIP 5-Pin Pinboard 2.54mm Micro USB )

Remove the original Billy Bass electronics while retaining the motors. Wire the replacement components as shown below and fit them inside the enclosure:

![billybass-wire](_billybass.webp)

Download the [Arduino code](_BTBillyBassCode.zip). The archive includes `BTBillyBass.ino` and the `MX1508` library. Copy the library folder into the Arduino sketchbook's `libraries` directory, open the sketch, select the Nano board and its port, then upload it.

I tweaked the code so the mouth responds more quickly to pauses in the audio. This works well for speech; for music, the difference is less noticeable.

The motor-driver module in my build makes some audible noise. I would choose a quieter driver for another build.

Here are some pictures of Billy Bass in the making:

![billybass](_billybass1.webp)

![billybass](_billybass2.webp)

![billybass](_billybass3.webp)

This is the final result:

![billybass-result](_billybass-result.webp)

Demo Video:

<iframe width="560" height="315" src="https://www.youtube-nocookie.com/embed/0aSd-JRkPvE" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>
