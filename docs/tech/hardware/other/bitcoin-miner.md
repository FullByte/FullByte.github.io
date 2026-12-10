---
date: 2023-12-22
modified: 2023-12-22
description: Bitcoin miner using ASIC Chips attached via USB (2015)
tags:
- Tech
- Hardware
---

# Bitcoin miner

Bitcoin miner using ASIC Chips attached via USB (2015)

These are historical notes for USB ASICs, not a current mining-profitability guide. Pool addresses, Raspberry Pi packages and startup methods have changed since 2015. Use the [BFGMiner build documentation](https://github.com/luke-jr/bfgminer/blob/bfgminer/README) and [ASIC notes](https://github.com/luke-jr/bfgminer/blob/bfgminer/README.ASIC) for the checkout and device you actually use.

## Install and configure BFGMiner

Install the build tools and required development libraries first; `./configure` reports missing dependencies. On Debian-derived systems, the core requirements include:

``` sh
sudo apt install git build-essential autoconf automake libtool pkg-config \
    libcurl4-gnutls-dev libjansson-dev uthash-dev libusb-1.0-0-dev libudev-dev
```

Then build from the checkout. Optional interfaces can require additional libraries:

``` sh
git clone https://github.com/luke-jr/bfgminer &&
cd bfgminer &&
./autogen.sh &&
./configure &&
make
```

An old Raspberry Pi workaround added `slub_debug=FP` to the single line in `/boot/cmdline.txt`. It enables kernel slab debugging; it is not a general mining requirement. Do not copy it to a current system without a reason relevant to that kernel.

Configure BFGMiner using your pool's current Stratum endpoint and worker credentials. The following endpoint and credentials are placeholders, not a working pool. Start with the device's default clock rather than assuming an old frequency register applies:

``` sh
./bfgminer -S antminer:all -o stratum+tcp://pool.example.invalid:3333 \
    -u USERNAME.WORKER -p POOL_PASSWORD
```

### Historical autostart

The old setup used `/etc/rc.local`. That method is not enabled by default on every modern distribution. `PiMiner.py` also belongs to a separate PiMiner/LCD project; it is not supplied by the BFGMiner checkout.

``` sh
sudo nano /etc/rc.local
```

The following original excerpt was intended to go before `exit 0`, but its pool command lines are **truncated**. Preserve it as a record, not something to paste into a startup file:

``` txt
cd /home/pi/PiMiner
sudo python PiMiner.py &

cd /home/pi/bfgminer
#BITCOIN.CZ
#sudo screen -S bfgminer -d -m sudo ./bfgminer -S antminer:all -o stratum.bitcoin.cz$
#CEX.IO
#sudo screen -S bfgminer -d -m sudo ./bfgminer -S antminer:all -o stratum+tcp://nl1.$
#BTC GUILD
sudo screen -S bfgminder -d -m sudo ./bfgminer -S antminer:all -o eu-stratum.bt$
```

The historical session name also contains a typo, `bfgminder`. List existing Screen sessions and attach to the actual one rather than assuming a unique session:

``` sh
sudo screen -ls
sudo screen -r bfgminder
```

Stop a foreground miner with Ctrl+C, including after attaching to Screen. If a process must be stopped by PID, identify it first and send a normal termination signal to that specific process:

``` sh
pgrep -af '(^|[[:space:]/])(PiMiner\.py|bfgminer)([[:space:]]|$)'
```

Use the actual PID from that output, for example `kill -TERM 1234`; use elevated privileges only if the process belongs to another account.

### Historical AntMiner U1 frequency table

The original `--bmsc-freq` reference is not the same option as a BFGMiner `--set`/`--set-device` setting. The hash rates are nominal reference values, not measured results or recommendations to overclock another device:

| Clock (MHz) | Nominal hash rate (GH/s) | Historical `--bmsc-freq` value |
|-------------|-------------------------|-------------------------------|
| 200 | 1.6 | 0781 (Default) |
| 225 | 1.8 | 0881 |
| 250 | 2.0 | 0981 |
| 275 | 2.2 | 0A81 |

## Setup GPIO for visual output on attached LCD board

### Historical LCD setup

The following commands use an old Adafruit repository and Python 2 packages. They document the 2015 setup, not a current Python 3 installation recipe:

``` txt
sudo apt update
sudo apt install git
git clone http://github.com/adafruit/Adafruit-Raspberry-Pi-Python-Code.git
sudo apt install python-dev
sudo apt install python-rpi.gpio
```

The original `/etc/modules` additions were:

``` text
i2c-bcm2708
i2c-dev
```

The old dependency commands were:

``` txt
sudo apt install python-smbus
sudo apt install i2c-tools
```

The old `/etc/modprobe.d/raspi-blacklist.conf` workaround commented out these lines:

``` text
#blacklist spi-bcm2708
#blacklist i2c-bcm2708
```

For a current Raspberry Pi, enable I2C through `sudo raspi-config`, use the appropriate Python 3 library for the actual LCD, and inspect available buses before choosing a number:

``` sh
i2cdetect -l
```

The historical bus-1 check was `sudo i2cdetect -y 1`. A bus scan is not a functional test of the LCD or proof that the old PiMiner code is compatible.
