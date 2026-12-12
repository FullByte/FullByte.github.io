---
date: 2023-12-22
modified: 2023-12-22
description: Security-tool references, authorized lab enumeration, forward proxies, YARA, and document analysis.
tags:
- Tech
- Tools
---

# Helper

Use active scanning, load generation, and interface-changing tools only within an explicitly authorized scope. Historical lab examples are not instructions to scan unrelated networks. Review downloaded tools before running them and protect captures, credential-audit files, and reports.

## First steps

- Bash variable assignment: `IP="192.0.2.10"` (replace this documentation address with your authorized lab host)
- scan all TCP ports: `nmap -p- "$IP"` (UDP requires a separate scan; port 0 is reserved)
- if port 80/443 open check dirbuster: ```dirbuster```
- if SMB is open, list shares: `smbclient -L "$IP"` (authentication may be required; this does not list every folder)

## Chat between two users with netcat

Netcat variants have different listening syntax. Using **Nmap Ncat** consistently:

- User 1 listens on the intended private interface: `ncat --listen 10.9.182.239 3303`
- The other user connects: `ncat 10.9.182.239 3303`

This is a plain TCP byte stream, not authenticated/encrypted messaging. Use loopback (`127.0.0.1`) for a same-machine demo; do not expose a listener publicly.

## Reverse proxy

This example is a **forward proxy** for clients, not a reverse proxy in front of a website.

On the proxy's Debian/Kali host:

``` sh
sudo apt install tinyproxy
```

Edit `/etc/tinyproxy/tinyproxy.conf`, retaining the package's service-user and other required settings. Bind to the intended private interface and allow only authorized clients, for example:

```text
Port 8888
Listen 192.0.2.10
Allow 127.0.0.1
Allow 192.0.2.20
ConnectPort 443
```

Replace both documentation IPs with your proxy/client addresses and restrict the firewall accordingly. Never remove access controls to make an open proxy. Restart the service after reviewing the configuration.

On the authorized client:

``` sh
export http_proxy=http://proxy-machine:8888
export https_proxy=http://proxy-machine:8888
export no_proxy=localhost,127.0.0.1,::1
```

The `http://` proxy URL is intentional for HTTP CONNECT; it does not disable HTTPS certificate verification of the destination. These environment variables affect only software that honors them.

## guake

Install

``` sh
sudo apt-get update
sudo apt-get install guake -y
mkdir -p ~/.config/autostart
cp -i /usr/share/applications/guake.desktop ~/.config/autostart/guake.desktop
```

- open: `F12`
- new tab: `CTRL`+`SHIFT`+`T`

## Wireshark

[Wireshark](https://www.wireshark.org/) analyzes packet captures. Capture only authorized traffic; use the platform's capture-permission setup rather than running the entire GUI as root. Captures can contain credentials and personal data.

## seclists

[SecLists](https://github.com/danielmiessler/SecLists): `sudo apt install seclists` on Kali. Package availability and paths vary; Kali commonly uses `/usr/share/seclists` (lowercase).

## wfuzz

<https://github.com/xmendez/wfuzz>

HTTP fuzzing tool; limit request volume and scope. Parameter fuzzing is active traffic, not passive browsing.

## Spiderfoot

<https://github.com/smicallef/spiderfoot>

OSINT automation framework. Some modules call external services or perform active checks; select modules deliberately rather than assuming every collection method is passive.

## Hash-identifier

Tools such as [hashID](https://github.com/psypanda/hashID) suggest possible hash formats. Length/character patterns alone cannot uniquely identify an algorithm, salting, or encoding.

### Decodify

<https://github.com/s0md3v/Decodify>

## MacChanger

[GNU MAC Changer](https://github.com/alobbs/macchanger) changes an interface's MAC address. Changes may disrupt connectivity and do not provide general anonymity; use only on your own/authorized equipment.

## Sleuthkit

<https://www.sleuthkit.org/> provides filesystem/forensic analysis tools. Analyze copies or appropriately read-only evidence rather than altering the original disk.

## pwdumpstats

Generate statistics from a pwdump file

``` sh
git clone https://github.com/Dionach/pwdumpstats "$HOME/pwdumpstats"
```

Run example:

``` sh
python3 "$HOME/pwdumpstats/pwdumpstats.py" "/path/to/authorized-audit.pwdump"
```

The input is a pwdump/username-and-hash audit file, **not a plain wordlist such as rockyou**. John/hashcat pot files are separate optional inputs; both input and output can expose sensitive account information.

## CODA Pentest Scripts

``` sh
git clone https://github.com/codagroup/pentestscripts "$HOME/pentestscripts"
```

Historical script collection: review its Python/runtime requirements and code before using it. Cloning a repository does not install dependencies or make scripts safe to execute.

## DDosify

The Ddosify project evolved into **Anteon**; its load engine is maintained under [ddosify_engine](https://github.com/getanteon/anteon/tree/master/ddosify_engine). It is a performance-testing tool, not permission to generate traffic against arbitrary services.

| Content | Info                                      |
|---------|-------------------------------------------|
| Source  | <https://github.com/getanteon/anteon> |
| Legacy Docker image | `ddosify/ddosify` (verify current provenance/version before use) |

Example:

``` sh
ddosify run -t http://127.0.0.1:8080 -n 1 -d 1
```

Run only against an intentionally started test service; current engine documentation uses the `run` subcommand (older releases invoked flags directly). Confirm syntax against your engine version. A one-iteration smoke test is not a capacity benchmark, and a multi-step configuration could issue more than one request.

## Eyewitness

[EyeWitness](https://github.com/RedSiege/EyeWitness) captures screenshots and service information for authorized assessments: `sudo apt install eyewitness` on distributions providing it. Browser dependencies and supported input formats vary.

## FreeIPMI

FreeIPMI: ```sudo apt install freeipmi-tools```

## Frogger

``` sh
git clone https://github.com/commonexploits/vlan-hopping "$HOME/frogger"
```

Historical VLAN-hopping assessment tool; review the script and dependencies first. It can change interfaces/transmit traffic and belongs only in an isolated, authorized network lab.

## hcxtools

`hcxtools` processes/converts compatible wireless captures; `hcxdumptool` is a separate capture/transmission tool. Kali installation: `sudo apt install hcxdumptool hcxtools`. Installing them is not authorization to capture or disrupt nearby networks.

## mimikatz

source: <https://github.com/gentilkiwi/mimikatz>

Windows credential/security research tool. Use only in an isolated authorized lab; do not run it on a shared workstation or treat credential output as harmless diagnostics.

## YARA

[YARA](https://virustotal.github.io/yara/), is the "pattern matching swiss knife for malware researchers (and everyone else)". ([source](https://github.com/virustotal/yara))

Here are [some rules](https://github.com/Yara-Rules/rules) and [some usage examples](https://github.com/InQuest/awesome-yara).

Simple example to find the EICAR testfile:

```yara title="yara-EICAR-rule.yar"
rule eicaryara   {
    meta:
      author="0xfab1"
      description="EICAR example"
    strings:
      $a="X5O"
      $b="EICAR"
      $c="ANTIVIRUS"
      $d="TEST"
    condition:
      $a and $b and $c and $d
  }
```

Then run ```yara yara-EICAR-rule.yar targetfile```

This teaching rule checks four independent strings and can match unrelated content; it is **not an exact EICAR signature or a malware verdict**. Use carefully tested rules and inspect context. Do not disable antivirus protection merely to create/run a test fixture.

## oledump-py

[oledump.py](https://blog.didierstevens.com/programs/oledump-py/) is a program by [Didier](https://didierstevens.com/) [Stevens](https://twitter.com/DidierStevens) to analyze OLE files. It uses the maintained [olefile](https://olefile.readthedocs.io/en/latest/OLE_Overview.html) package (historically named OleFileIO_PL) to parse Microsoft OLE compound files, including older Office documents and embedded `vbaProject.bin` data. Modern `.docx`/`.xlsx` containers are ZIP-based, not themselves the same OLE format.

- Run oledump on a supported file and it will show you the available streams
- The letter M next to stream indicate that the stream contains VBA macros
- Use -s to select a stream; Use -v to decompress the VBA macro source code, use -d to dump the output
- You can scan the streams with [YARA rules](#yara) and write python plugins

Analyze untrusted documents in an isolated environment without opening them in Office or enabling macros. Dumping/decompressing VBA is analysis, not a recommendation to execute it.
