---
date: 2023-12-22
modified: 2026-12-10
description: Notes on installing, updating and configuring Kali Linux, including WSL and Win-KeX.
tags:
- Tech
- Scripting
---

# Kali

Notes on installing, configuring and using Kali.

## Kali user

Here are the [Kali default credentials](https://www.kali.org/docs/introduction/default-credentials/). Change the password for an existing default `kali` user. Use `sudo` for administration rather than enabling root login.

``` sh
sudo passwd kali
```

To add a user such as `0xfab1` with sudo access:

``` sh
sudo useradd -m 0xfab1
sudo passwd 0xfab1
sudo usermod -a -G sudo 0xfab1
sudo chsh -s /bin/bash 0xfab1
su - 0xfab1
whoami
```

## Update OS

If `apt update` reports the missing 2025 archive signing key, follow the [official keyring recovery instructions](https://www.kali.org/blog/new-kali-archive-signing-key/). Do not disable signature verification or use the deprecated `apt-key` command:

``` sh
sudo wget https://archive.kali.org/archive-keyring.gpg -O /usr/share/keyrings/kali-archive-keyring.gpg
gpg --show-keys --with-fingerprint /usr/share/keyrings/kali-archive-keyring.gpg
```

Verify the fingerprint against the official instructions. The 2025 signing key fingerprint is `827C8569F2518CC677FECA1AED65462EC8D5E4C5`.

As your regular sudo-enabled user, update Kali. Review the proposed package removals before confirming:

``` sh
sudo apt update && sudo apt full-upgrade && sudo apt autoremove && sudo apt autoclean
```

Install more tools (alternatively install `kali-linux-default` or `kali-linux-large`). `kali-linux-everything` requires substantial disk space:

``` sh
sudo apt-get install kali-linux-everything
```

Options to get current version

``` sh
lsb_release -a
cat /etc/os-release
hostnamectl
cat /proc/version
```

## Localization

Set a German keyboard layout for the current X11 session (`setxkbmap` does not configure Wayland):

``` sh
setxkbmap -layout de
```

For the console and system-wide X11 defaults on a systemd installation:

``` sh
sudo localectl set-keymap de
sudo localectl set-x11-keymap de
```

On Wayland, use your desktop's keyboard settings instead.

Set the German timezone:

``` sh
sudo timedatectl set-timezone Europe/Berlin
sudo timedatectl set-ntp on
```

## Enlarge Disk

Back up the VM and expand its virtual disk first. The following applies only to a plain ext4 partition such as `/dev/sda1`, with contiguous free space immediately after it. LVM, encrypted volumes and other filesystems require different steps.

``` sh
df -h
lsblk -f
sudo fdisk -l /dev/sda
sudo fdisk /dev/sda
```

1. Use `p` to record the partition's exact start sector, type and number.
2. Delete only the partition table entry with `d`, then recreate it with `n`, using the **same start sector**, partition number and type, and a larger end sector. Do not accept a different default start sector.
3. If prompted to remove an existing filesystem signature, answer **No**.
4. Use `p` to verify the layout before writing it with `w`. Reboot so the kernel sees the new partition size.
5. Grow the ext4 filesystem, then verify the available space:

``` sh
sudo reboot
# After reboot:
sudo resize2fs /dev/sda1
df -h
```

## WiFi issues

Check the NetworkManager.conf

``` sh
sudo nano /etc/NetworkManager/NetworkManager.conf
```

If "managed=false" set this to true

``` sh
[ifupdown]
managed=true
```

now save the file and restart the network manager.

``` sh
sudo systemctl restart NetworkManager
```

### Monitor Mode

List wireless interfaces and their types. Monitor interfaces have `type monitor`. Driver and hardware support are required:

``` sh
iw dev
iw dev | awk '$1 == "Interface" {iface = $2} $1 == "type" && $2 == "monitor" {print iface}'
iw dev wlan0 link
```

Replace `wlan0` with your interface name; `link` shows its connected access point.

## Get a GUI

Run `startx` if you are on a local machine, in a console and have an X11 desktop installed.

### Kali in WSL2 with GUI

In Windows PowerShell, update WSL and set an existing Kali installation to WSL 2:

``` ps1
wsl --update
wsl --set-version kali-linux 2
wsl --list --verbose
```

Inside Kali WSL, install Win-KeX:

``` sh
sudo apt update && sudo apt install -y kali-win-kex
kex --win -s
```

Choose one mode, rather than starting all of them:

- Window mode with sound: `kex --win -s`
- Enhanced Session Mode with sound: `kex --esm --ip -s`
- Seamless mode with sound: `kex --sl -s`

These commands follow the [official Win-KeX documentation](https://www.kali.org/docs/wsl/win-kex/). Use `kex --help` for the options supported by your installed version.

Add a profile in Windows Terminal for seamless mode with sound. Use a unique GUID if this example conflicts with an existing profile:

```json
{
      "guid": "{55ca431a-3a87-5fb3-83cd-11ececc031d2}",
      "hidden": false,
      "name": "Win-KeX",
      "commandline": "wsl -d kali-linux kex --sl --wtstart -s"
}
```

### Enable RDP for Azure

Allow SSH (22) and RDP (3389) only from trusted client IP addresses. Prefer Azure Bastion, a VPN or just-in-time access instead of public RDP.

The following Azure CLI command opens port 3389 broadly by default. Do not use it unchanged on an internet-facing VM; restrict the network security group's source addresses:

``` sh
az vm open-port --resource-group myResourceGroup --name myVM --port 3389
```

Connect via SSH to Kali and run the following commands:

``` sh
sudo apt update
sudo apt-get -y install xfce4
sudo apt-get -y install xrdp
sudo systemctl enable --now xrdp
echo xfce4-session >~/.xsession
sudo service xrdp restart
```

## Troubleshooting

### /dev/sda1 contains a file system with errors

Error

``` txt
(Initramfs): /dev/sda1 contains a file system with errors, check forced.
  Inodes that were a part of a corrupted orphan linked lost found.
  /dev/sda1 : UNEXPECTED INCONSISTENCY; RUN fsck manually.(I.e .,
  without -a or -p options). fsck exited with status code 4. The root
  filesystem on /dev/sda1 requires a manual fsck
```

Repair only an **unmounted** filesystem, from initramfs or a recovery environment. Back up important data first where possible. Interactive repair lets you review each proposed change; `-y` would accept all repairs automatically and can cause data loss.

``` sh
fsck -f /dev/sda1
exit
```
