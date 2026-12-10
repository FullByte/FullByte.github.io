---
date: 2025-01-16
modified: 2025-01-27
description: I played with the Ulanzi Smart Pixel Clock and flashed the custom firmware awtrix3
tags:
- Tech
- Hardware
---

# Ulanzi Smart Pixel Clock

I played with the Ulanzi Smart Pixel Clock and flashed the custom firmware [awtrix3](https://github.com/Blueforcer/awtrix3)

Configure Wi-Fi and the clock's IP address in the AWTRIX web interface. For MQTT, configure the address of an actual broker; the computer publishing commands need not be the broker. HTTP commands below go directly to the clock and do not require MQTT.

Set the time zone using the POSIX string for Berlin: `CET-1CEST,M3.5.0/2,M10.5.0/3`. The POSIX UTC-offset sign is inverted: `CET-1` means UTC+1. The transition rules select the last Sundays of March and October.

For details on the MQTT API check [this documentation](https://blueforcer.github.io/awtrix3/#/api).

Here are some examples with curl:

## Control device using Curl

These are Bash examples. Set `AWTRIX_URL` to your clock's address first; `192.0.2.10` is a documentation placeholder, not a public device. The requests have connection/overall timeouts and report HTTP errors. On Windows, use Bash for these quoting rules rather than copying them unchanged into Windows PowerShell.

```sh
AWTRIX_URL='http://192.0.2.10'
```

Some basic commands to get started:

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"color":[0,0,0]}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/indicator1"

curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"color":[255,0,0],"blink":1000}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/indicator1"

curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"text":"LOL 0xfab1","rainbow":true}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/notify"

curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"text":"Hello World"}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/notify"
```

Now some more examples :)

Simple Notification

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"text":"Hello Awtrix!","duration":10}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/notify"
```

Rainbow Text Notification

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"text":"Rainbow Notification!","rainbow":true,"duration":15}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/notify"
```

Set Indicator 1 to Red

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"color":[255,0,0]}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/indicator1"
```

Blink Indicator 2 with Green

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"color":[0,255,0],"blink":500}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/indicator2"
```

Fade Indicator 3 with Blue

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"color":[0,0,255],"fade":1000}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/indicator3"
```

Set Mood Light with Warm Temperature

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"brightness":150,"kelvin":3000}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/moodlight"
```

Set Mood Light with Custom Color

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"brightness":200,"color":"#FFA500"}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/moodlight"
```

Disable Mood Light

Send an empty body, not the JSON object `{}`:

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '' "$AWTRIX_URL/api/moodlight"
```

Turn Off the Matrix

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"power":false}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/power"
```

Put Device to Sleep for 30 Seconds

Deep sleep cannot be cancelled over the API; wake-up is by the timer or the middle button.

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"sleep":30}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/sleep"
```

Create a Custom App

Icon `"1"` must already be available on the clock; an ID alone does not install an icon.

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"text":"Custom App Example","icon":"1","duration":10}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/custom?name=myapp"
```

Update the Custom App

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"text":"Updated App Content!","color":"#00FF00"}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/custom?name=myapp"
```

Remove the Custom App

Deletion requires an empty body. For multi-page custom apps, deletion matches the name prefix, so choose distinct app names.

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '' "$AWTRIX_URL/api/custom?name=myapp"
```

Draw a Circle and Rectangle

Coordinates below fit the Ulanzi's 32 × 8 matrix; the original example drew outside the visible rows.

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"draw":[{"dc":[10,4,3,"#FF0000"]},{"dr":[15,2,10,5,"#00FF00"]}]}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/notify"
```

Play a Predefined Sound

This expects `alarm` to exist as a ringtone in the clock's `MELODIES` folder. It is not a guaranteed built-in sound.

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"sound":"alarm"}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/sound"
```

Play an RTTTL Sound String

The `/rtttl` endpoint takes the raw ringtone string. A notification can instead include an `rtttl` JSON property:

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data 'Mario:d=4,o=5,b=140:e6,8e6,8e6,8c6,8e6,8g6' -H 'Content-Type: text/plain' "$AWTRIX_URL/api/rtttl"
```

Reboot the Device

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST "$AWTRIX_URL/api/reboot"
```

Perform a Factory Reset

`erase` formats flash storage and EEPROM, removing stored files and configuration, but preserves Wi-Fi settings. It is destructive, not just a restart:

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST "$AWTRIX_URL/api/erase"
```

Reset Settings

`resetSettings` resets the settings-API configuration without deleting stored flash files or Wi-Fi settings:

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST "$AWTRIX_URL/api/resetSettings"
```

Navigate to Next App

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST "$AWTRIX_URL/api/nextapp"
```

Switch to a Specific App

```sh
curl -fS --connect-timeout 5 --max-time 10 -X POST --data '{"name":"Time"}' -H 'Content-Type: application/json' "$AWTRIX_URL/api/switch"
```

## Message Tool

I wrote a simple Python script to write messages to a selected device. The HTTP request runs in a worker thread; a queue lets the Tk main thread update the widgets without freezing the window. It reports connection/HTTP errors, uses connect/read timeouts and rejects blank messages. Clearing the entry only clears the local form, not an already-sent notification.

### Prepare

Use a virtual environment and install Requests and PyInstaller with the same interpreter that runs the script:

``` powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install requests pyinstaller
python -m tkinter
```

Tkinter comes with standard Windows Python installations; it is not a package to install with `pip install tkinter`. On Debian/Ubuntu, install the distribution's `python3-tk` package if needed. `python -m tkinter` checks that the GUI toolkit can open a window.

### Script

This is the script named "screenmessage.py":

``` python
import tkinter as tk
from queue import Empty, Queue
from threading import Thread

import requests

results: Queue[str] = Queue()

def post_notification(url: str, message: str) -> None:
    try:
        response = requests.post(
            url, json={"text": message, "duration": 10}, timeout=(5, 5)
        )
        if 200 <= response.status_code < 300:
            result = f"Accepted: {response.text}"
        else:
            result = f"Error {response.status_code}: {response.text}"
    except requests.RequestException as error:
        result = f"Request failed: {error}"
    results.put(result)

def poll_results() -> None:
    try:
        result = results.get_nowait()
    except Empty:
        pass
    else:
        output_label.config(text=result)
        send_button.config(state=tk.NORMAL)
    root.after(100, poll_results)

def send_notification() -> None:
    message = message_entry.get().strip()
    if not message:
        output_label.config(text="Enter a message before sending.")
        return
    selected_ip = ip_var.get()
    url = f"http://{selected_ip}/api/notify"
    send_button.config(state=tk.DISABLED)
    output_label.config(text="Sending...")
    Thread(target=post_notification, args=(url, message), daemon=True).start()

def clear_message() -> None:
    message_entry.delete(0, tk.END)
    output_label.config(text="")

# Create the main window
root = tk.Tk()
root.title("Notification Sender")

# Create a dropdown menu to select the IP address
# Replace these documentation addresses with your clocks' actual IPs.
ip_var = tk.StringVar(value="192.0.2.10")
ip_options = [
    ("Device1", "192.0.2.10"),
    ("Device2", "192.0.2.11")
]
ip_label = tk.Label(root, text="Select IP Address:")
ip_label.pack(pady=5)

# Dropdown with labeled options
def update_dropdown() -> None:
    menu = ip_dropdown['menu']
    menu.delete(0, 'end')
    for name, ip in ip_options:
        menu.add_command(label=f"{name} ({ip})", command=lambda value=ip: ip_var.set(value))
ip_dropdown = tk.OptionMenu(root, ip_var, "")
ip_dropdown.pack(pady=5)
update_dropdown()

# Create a label and an entry field to input the message
message_label = tk.Label(root, text="Enter your message:")
message_label.pack(pady=5)

message_entry = tk.Entry(root, width=40)
message_entry.pack(pady=5)

# Create a button to send the notification
send_button = tk.Button(root, text="Send Notification", command=send_notification, padx=10, pady=5)
send_button.pack(pady=10)

# Create a second button to clear the message
clear_button = tk.Button(root, text="Clear Message", command=clear_message, padx=10, pady=5)
clear_button.pack(pady=10)

# Create a label to display the output
output_label = tk.Label(root, text="", wraplength=400, justify="left")
output_label.pack(pady=10)

# Start the main event loop
root.after(100, poll_results)
root.mainloop()
```

### Build

Run this command to build the executable for windows:

``` powershell
python -m PyInstaller --onefile --noconsole screenmessage.py
```

The executable will be in the subfolder `dist` named `screenmessage.exe`.
