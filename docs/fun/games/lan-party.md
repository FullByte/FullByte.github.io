---
date: 2026-04-08
modified: 2026-04-08
description: Playing games locally in a network requires some preparation and some tools help get organized. Here are some notes I made on the topic :)
tags:
- Fun
- Games
---

# LAN Party

Playing games locally in a network requires some preparation and some tools help get organized. Here are some notes I made on the topic :)

Preparing:

- [ ] Make a list of all games that will be played and make sure all have downloaded, updated and started the game at least once prior to the LAN party
- [ ] Send a list of things to think about, e.g. equipment, snacks and a sleeping bag
- [ ] Make sure everyone is clear on when it starts and ends and where to show up
- [ ] Make sure everyone helps set up and clean up

Gamers Equipment

- [ ] Power supply
- [ ] Headphones
- [ ] Mouse
- [ ] Keyboard
- [ ] Screen
- [ ] PC
- [ ] Cables for PC

Personal Items

- [ ] Snacks and drinks
- [ ] Sleeping bag

On Site:

- [ ] Check circuit capacity and the ratings of sockets, extension leads and power strips; different rooms may share one circuit. Do not overload or daisy-chain power strips.
- [ ] Check for enough chairs and tables
- [ ] The LAN cables are long enough and you have enough free LAN ports

### Scan and Test Network

Check the actual subnet first and scan only a network you are authorized to test. The addresses below are examples, not automatic detection of your LAN.

- With Nmap installed, use host discovery rather than a service/script scan: ```nmap -sn -n 192.168.178.0/24```
- ```arp -a``` shows cached IPv4 neighbors, not every participant.
- Test a specific TCP service, for example the file server below: ```Test-NetConnection -ComputerName 192.168.178.41 -Port 8080 -InformationLevel Detailed```

Host discovery is not a complete census: firewalls, VLANs and Wi-Fi client isolation can affect visibility. A TCP port test does not test a game's UDP traffic.

### LAN Party Games

Free-to-play and free/open-source suggestions. Not every mode is free or supports offline LAN play; check accounts, downloads, versions and internet requirements before the event.

| Game                                                                            | Notes                                                   |
|---------------------------------------------------------------------------------|---------------------------------------------------------|
| [Trackmania](https://www.trackmania.com/)                                       | PC local-server hosting requires Club Access; Starter Access can join. See the current access comparison. |
| [Counter-Strike 2](https://store.steampowered.com/app/730/CounterStrike_2/)       | Replaced CS:GO; check server/client versions and mode requirements. |
| [Blobby Volley](http://blobbyvolley.de/)                                        | Set up a tournament and distribute the zipped game prior |
| [Rocket League](https://www.rocketleague.com/)                                  |                                                         |
| [StarCraft II](https://starcraft2.com)                                          |                                                         |
| [Warzone 2100](https://wz2100.net/)                                             |                                                         |
| [armagetronad](http://www.armagetronad.org)                                     |                                                         |
| [xonotic](https://xonotic.org/)                                                 |                                                         |
| [Luanti (formerly Minetest)](https://www.luanti.org/)                            | Game creation platform; install the same chosen game and compatible versions. |
| [The Battle for Wesnoth](https://www.wesnoth.org)                               |                                                         |
| [SuperTuxKart](https://supertuxkart.net/)                                       | Kart racing, similar to Mario Kart                      |
| [Teeworlds](https://www.teeworlds.com/)                                         | 2D platform shooter                                     |

[Trackmania's access comparison](https://www.trackmania.com/access?lang=en) distinguishes joining a PC local server from hosting one. The old Standard Access offer was discontinued in 2024.

Modern games that work well in LAN

- Age of Empires II Definitive Edition

Nice old games

- Quake III Arena
- Counterstrike 1.6
- Unreal Tournament
- Warcraft III

### Share Files

ZIP files can make authorized file sharing convenient. Create a dedicated `lan-share` directory containing only files you intend and are entitled to share; keep private files and symlinks out of it.

Replace `192.168.178.41` with the host's actual LAN IPv4 address, then run:

``` ps1
python -m http.server 8080 --bind 192.168.178.41 --directory .\lan-share
```

Guests can open `http://192.168.178.41:8080/`. This command has no authentication or TLS, so use it only temporarily on a trusted LAN and stop it with Ctrl+C afterward. Do not expose it to the internet.

### Windows Firewall

Keep the firewall enabled. Inspect the active network profile and existing inbound rules:

``` ps1
Get-NetConnectionProfile | Select-Object InterfaceAlias, NetworkCategory
Get-NetFirewallRule | Where-Object { $_.Enabled -eq 'True' -and $_.Direction -eq 'Inbound' } | Select-Object DisplayName, Direction, Action, Profile | Format-Table
```

For the file server above, an administrator can add a narrow inbound rule on the host. It applies only to a trusted **Private** network, TCP port 8080 and the local subnet; do not mark an untrusted network Private just to make it work.

``` ps1
New-NetFirewallRule -Name "LANParty-FileShare-8080" -DisplayName "LAN Party - File Share" -Direction Inbound -LocalPort 8080 -Protocol TCP -RemoteAddress LocalSubnet -Profile Private -Action Allow
```

Normal Windows client configurations already allow outbound traffic. Games may need different documented ports or UDP rules; allow only the specific application/traffic needed rather than opening a large port range.

Remove only the named rule created above when finished (administrator privileges required):

``` ps1
Remove-NetFirewallRule -Name "LANParty-FileShare-8080"
```

Do not disable the firewall or reset its entire policy as routine troubleshooting: a reset removes existing custom rules. Check the game's documented networking requirements and any organizational policy instead.

### Services

- Set up a tournament: <https://www.toornament.com>
- More counters: <https://scorecount.com/>