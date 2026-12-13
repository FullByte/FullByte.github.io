---
date: 2023-12-22
modified: 2025-01-09
description: My live music setup, Windows audio routing and GoPro capture in OBS.
tags:
- Making
- Music
---

# My Setup

## Backup

My backup principles:

- 3-2-1: Keep three copies, including the working copy, on two different storage media, with one copy off-site.
- LOCKSS: Lots of Copies Keep Stuff Safe
- Include project files, recorded audio, presets and licence-recovery files, and check that backups can be restored.

## Music

![pc-setup-music](_edm-setup.drawio.svg)

### Windows 10 Setup

These are the relevant Windows Settings pages:

- App volume and device preferences: `ms-settings:apps-volume`
- Sound Control Panel: `explorer shell:::{F2DDFC82-8F12-4CDD-B7DC-D4FE1425AA4D}`

### VB Audio

[VB-Audio](https://vb-audio.com) provides virtual audio devices and mixers. I use VB-CABLE and Voicemeeter.

### VB-CABLE Virtual Audio Device

VB-CABLE routes audio between applications. Send an application's playback to **CABLE Input**, then select **CABLE Output** as the recording input in the receiving application.

### Voicemeeter Potato {#voice-meeter-potato}

![voice-meeeter-startup](_voice-meeeter-startup.webp)

#### License

For a Windows reinstall on the same CPU and motherboard, export the device footprint from an activated Voicemeeter Potato installation. Right-click the Challenge Code field to access the footprint functions.

1. Back up the footprint and your Response Code outside the PC.
2. Reinstall Windows and the audio drivers, then install Voicemeeter Potato.
3. Enter the email address used for the licence.
4. Import the saved footprint.
5. Enter the matching Response Code.

Hardware or licensing-version changes can require a new Response Code through **REGEN** in the VB-Audio account. The developer documents the [footprint and Challenge/Response procedure](https://forum.vb-audio.com/viewtopic.php?p=7683).

### Hardware

#### UR22C

Install the Yamaha Steinberg USB driver and select its ASIO driver in Cubase's audio-system settings.

![ur22c-driver-settings](_ur22c-driver-settings.webp)

### Tools

#### Cubase

Cubase handles recording, editing and mixing in this setup. See my [Cubase and controller notes](index.md).

## Video

### Cams

![gopro](_gopro-usb-capturecard.webp)

### OBS

I use a GoPro HERO7 Black connected over HDMI to a USB capture card.

I am using a cheap capture card called "Amozo 4K HDMI Video Capture Card, USB 3.0 Game Capture Card 1080P".

Windows recognises my card without a separate driver installation. The following OBS settings work for my setup:

- In **Sources**, click **+** and choose **Video Capture Device**.
- Choose the capture card as the device; mine appears as **USB3. 0 capture** in the screenshot.
- Change the following settings:
  - Click "Deactivate"
  - Set **Resolution/FPS Type** to **Custom** and **Resolution** to **1920x1080**.
  - FPS choose "60"
  - Video format select "MJPEG"

![_gopro-usb-capturecard](_gopro-usb-capturecard.webp)

To align the camera with the separate audio interface, record a visible hand clap and compare the picture with the sound. If audio arrives first, add the measured delay in milliseconds under **Advanced Audio Properties → Sync Offset**. If video arrives first, add a **Render Delay** filter to that video source. Record another clap to check the alignment.
