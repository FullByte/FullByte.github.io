---
date: 2024-12-17
modified: 2025-01-10
description: Simulate IoT Hub devices, send JSON telemetry from Python, and connect an ESP32 with a BME280 sensor.
tags:
- Tech
- Cloud
---

# IoT Hub

## Getting started

Use an existing IoT Hub and sign in to its subscription. The cloud-to-device examples require a Free or Standard-tier hub. Install or update the IoT extension:

```sh
az extension add --name azure-iot --upgrade
az login
az account set --subscription YOUR_SUBSCRIPTION_ID
```

Replace `YOUR_IOT_HUB_NAME` below with the hub's name or hostname; both are accepted. These CLI examples use key-based hub authentication, so the signed-in account needs permission to list the hub's keys.

Create a device identity:

```sh
az iot hub device-identity create -d simDevice -n YOUR_IOT_HUB_NAME
```

Simulate activity in one terminal:

```sh
az iot device simulate -d simDevice -n YOUR_IOT_HUB_NAME --msg-count 100 --msg-interval 5
```

View device-to-cloud telemetry in another terminal. Start the monitor before sending messages if you want to see the first ones:

```sh
az iot hub monitor-events --output table -p all -d simDevice -n YOUR_IOT_HUB_NAME
```

The simulator also receives and acknowledges cloud-to-device messages. The following simplified records illustrate those incoming messages, not the telemetry returned by `monitor-events`. `devicebound` means cloud-to-device.

Example message with no custom properties:

```json
{
  "Message Properties": {
    "content_encoding": "utf-8",
    "content_type": "text/plain; charset=UTF-8"
  },
  "Payload": "lol",
  "Topic": "/devices/simDevice/messages/devicebound"
}
```

Example message with one custom property:

```json
{
  "Message Properties": {
    "content_encoding": "utf-8",
    "content_type": "text/plain; charset=UTF-8",
    "key_test": "value_test"
  },
  "Payload": "test",
  "Topic": "/devices/simDevice/messages/devicebound"
}
```

Example message with multiple custom properties:

```json
{
  "Message Properties": {
    "1": "1",
    "2": "2",
    "content_encoding": "utf-8",
    "content_type": "text/plain; charset=UTF-8",
    "key_test": "value_test"
  },
  "Payload": "multi test",
  "Topic": "/devices/simDevice/messages/devicebound"
}
```

Once you have devices, query their identity/twin metadata rather than a nonexistent `devices.jobs` object:

```sql
SELECT deviceId, status, connectionState FROM devices
```

```sh
az iot hub query -n YOUR_IOT_HUB_NAME --query-command "SELECT deviceId, status, connectionState FROM devices"
```

`status` indicates whether the identity is enabled. `connectionState` can lag the actual connection and is not a reliable real-time health check. Twin queries do not return historical telemetry.

## Ubuntu Demo

Create a virtual environment and install the device SDK:

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install azure-iot-device
export IOTHUB_DEVICE_CONNECTION_STRING='HostName=YOUR_HUB.azure-devices.net;DeviceId=simDevice;SharedAccessKey=YOUR_DEVICE_KEY'
```

Use the **device's** connection string, not an IoT Hub policy connection string. Save this as `telemetry.py` and run `python telemetry.py`; Ctrl+C stops the simulation.

```py
import json
import os
import random
import time

from azure.iot.device import IoTHubDeviceClient, Message


def main() -> None:
    connection_string = os.environ["IOTHUB_DEVICE_CONNECTION_STRING"]
    device_client = IoTHubDeviceClient.create_from_connection_string(connection_string)

    try:
        print("Connecting to IoT Hub...")
        device_client.connect()
        print("Connected.")
        while True:
            payload = {
                "temperature": 20.0 + 5.0 * random.random(),
                "humidity": 60.0 + 10.0 * random.random(),
            }
            message = Message(json.dumps(payload))
            message.content_type = "application/json"
            message.content_encoding = "utf-8"

            print(f"Sending message: {message}")
            device_client.send_message(message)
            print("Message successfully sent.")
            time.sleep(5)
    except KeyboardInterrupt:
        print("Simulation stopped by user.")
    finally:
        device_client.shutdown()


if __name__ == "__main__":
    main()
```

The JSON content type and UTF-8 encoding let IoT Hub routing inspect the message body. Add application properties through `message.custom_properties` when needed.

## ESP32 Weather Report

### Prepare ESP32

For a BME280 Sensor (I2C Setup) use the following connections:

- ESP32 3.3V to BME280 VIN
- ESP32 GND to BME280 GND
- ESP32 GPIO 21 (SDA) to BME280 SDA
- ESP32 GPIO 22 (SCL) to BME280 SCL

Pinout of my ESP32:

![esp32-pinout](_esp32-pinout.webp)

Pinout of my BME280 Sensor:

![BME280-Sensor-Pinou](_BME280-Sensor-Pinout.webp)

So the connection should look like this:

![ESP32-BME280-Connection](_ESP32-BME280-Connection.webp)

Once you are done, your IoT Device should look like this or better:

![iot_irl_mess](_iot_irl_mess.webp)

### Prepare PC

Install Azure CLI using the [Azure CLI notes](../scripts/az-cli.md), then install or update the IoT extension:

```ps1
az extension add --name azure-iot --upgrade
```

or

```sh
set -o pipefail
curl -fsSL https://aka.ms/InstallAzureCLIDeb | sudo bash
az extension add --name azure-iot --upgrade
```

Install Arduino IDE and add the following **Additional Boards Manager URL**, then install **esp32 by Espressif Systems**:

```txt
https://espressif.github.io/arduino-esp32/package_esp32_index.json
```

Connect the ESP32 and check if you see the device on any COM port.
On Windows, your attached ESP32 should appear in the device manager for example like this:

![esp32_driver](_esp32_driver.webp)

### Arduino IDE

Install the Azure SDK for Embedded C and the BME280 libraries through **Sketch > Include Library > Manage Libraries**:

- Azure SDK for C (`azure-sdk-for-c`)
- Adafruit BME280 Library and its Adafruit Unified Sensor/BusIO dependencies

Here is the example code I used:

- [Azure_IoT_Hub_ESP32.ino](_Azure_IoT_Hub_ESP32.ino)
- [Variables in iot_config.h](_Variables in iot_config.h)

The sketch includes `iot_configs.h` (plural). Merge the linked configuration values into that file, setting the Wi-Fi credentials, IoT Hub hostname, device ID, and device key.

Installed libraries for reference should look like this (probably newer versions):

![library_adafruit_collection](_library_adafruit_collection.webp)

![library_microsoft_c](_library_microsoft_c.webp)

Now follow these instructions:

1. Open **File > Examples > azure-sdk-for-c > az_esp32**.
2. Replace the sample's main `.ino` file with the linked sketch; do not add a second `.ino` with another `setup()`/`loop()`.
3. Keep the sample's `AzIoTSasToken.h/.cpp`, `SerialLogger.h/.cpp`, and configuration files. Installing the library alone does not supply those files beside a standalone sketch.
4. Select the matching ESP32 board and COM port under **Tools**, then upload through **Sketch > Upload**.

Select a compatible **Arduino-ESP32 3.x** release in Boards Manager for the linked sketch. It uses ESP-IDF 5-style nested MQTT configuration fields and is not compatible unchanged with the 2.x core. Its BME280 address is `0x76`; change `I2C_ADDRESS` to `0x77` if that is your module's configured address. The wiring and board settings here describe the pictured classic ESP32, not every ESP32 variant.

Optionally check the configure settings under the Tools menu, set the following:

- Upload Speed: 115200 (default is also acceptable, but faster speeds like 921600 can be used).
- CPU Frequency: 240 MHz (recommended for full performance).
- Flash Frequency: 40 MHz.
- Partition Scheme: Use "Default 4MB with spiffs" unless you have a specific reason to choose another.
- Port: Select the COM port that appears when you connect the ESP32 to your computer.

References:

- [IoT device simulation](https://learn.microsoft.com/en-us/cli/azure/iot/device#az-iot-device-simulate)
- [Device twins](https://learn.microsoft.com/en-us/azure/iot-hub/iot-hub-devguide-device-twins)
- [Device connection state](https://learn.microsoft.com/en-us/azure/iot-hub/monitor-device-connection-state)
