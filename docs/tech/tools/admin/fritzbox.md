---
date: 2023-12-22
modified: 2026-12-11
description: Reboot a FRITZ!Box through its LAN TR-064 interface and capture traffic for local analysis.
tags:
- Tech
- Tools
---

# Fritzbox

## Remote Reboot

This is a **Windows CMD/batch** example for a FRITZ!Box you administer on a trusted LAN. Enable TR-064/application access in FRITZ!OS and use a dedicated FRITZ!Box user with the required permissions. The address and available actions depend on the model/configuration.

The HTTP endpoint on port 49000 is **not encrypted** and is not a WAN remote-access endpoint. Prefer certificate-verified HTTPS when supported (use the security port returned by `DeviceInfo:GetSecurityPort`) or an appropriately protected management network. Do not expose TR-064 directly to the internet or disable certificate checks with `-k`.

``` bat
@echo off
set "IP=192.168.178.1"
set "FRITZUSER=rebootuser"
set "location=/upnp/control/deviceconfig"
set "uri=urn:dslforum-org:service:DeviceConfig:1"
set "action=Reboot"

curl.exe --fail-with-body --silent --show-error --connect-timeout 5 --max-time 30 ^
  --anyauth --user "%FRITZUSER%" ^
  --header "Content-Type: text/xml; charset=utf-8" ^
  --header "SOAPAction: \"%uri%#%action%\"" ^
  --data "<?xml version='1.0' encoding='utf-8'?><s:Envelope s:encodingStyle='http://schemas.xmlsoap.org/soap/encoding/' xmlns:s='http://schemas.xmlsoap.org/soap/envelope/'><s:Body><u:Reboot xmlns:u='urn:dslforum-org:service:DeviceConfig:1'></u:Reboot></s:Body></s:Envelope>" ^
  "http://%IP%:49000%location%"
if errorlevel 1 exit /b 1
```

`curl.exe` prompts for the password rather than storing it in the batch file or command line. `--fail-with-body` requires curl 7.76 or newer. A reboot interrupts connectivity; a lost response does not prove the action failed, so do not blindly retry it.

References: [DeviceConfig actions](https://fritz.support/resources/TR-064_Device_Config.pdf), [TR-064 remote access differs from LAN access](https://fritz.support/resources/TR-064_Remote_Access.pdf).

## Log Network Traffic

On current FRITZ!OS, open **Help and Info → FRITZ!Box Support → Packet Captures** in the authenticated web interface. Older versions provide <http://192.168.178.1/html/capture.html>; use your router's actual address.

Select the relevant interface, start the capture, reproduce the issue, then stop and save it. Open the saved file in [Wireshark](wireshark.md). Capture only traffic you are authorised to inspect; captures can contain personal data and unencrypted application content. Keep them private and limit retention.
