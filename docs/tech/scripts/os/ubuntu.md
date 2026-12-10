---
date: 2023-12-22
modified: 2026-12-10
description: Ubuntu and Debian release references, server setup, SSH, firewall rules, updates, backups and WebDAV mounts.
tags:
- Tech
- Scripting
---

# Ubuntu

Ubuntu is an ancient african word, meaning "I can't configure Debian".[^1]

[^1]: <https://www.urbandictionary.com/define.php?term=ubuntu>

These notes were originally used on Ubuntu 22.04. Check your release before applying package or service configuration:

``` sh
cat /etc/os-release
```

## Release Reference

Ubuntu is derived from Debian, primarily by importing and modifying packages from **Debian unstable (Sid)** during development. It is not built from one numbered Debian stable release. The Debian columns below show **which Debian release was stable when that Ubuntu version first shipped**, as a historical lookup, not a base-version or package-compatibility guarantee.

### Ubuntu Versions and Contemporary Debian Releases

Support status checked on **2026-12-10**. Older versions remain here for reference:

| Ubuntu Version | Ubuntu Code Name | Debian Stable at Ubuntu Release | Debian Code Name | Ubuntu Status |
|----------------|------------------|---------------------------------|------------------|---------------|
| 26.10 | Stonking Stingray | Debian 13 | Trixie | Latest interim release; supported until July 2027 |
| 26.04 LTS | Resolute Raccoon | Debian 13 | Trixie | Latest LTS; standard support until May 2031 |
| 25.10 | Questing Quokka | Debian 13 | Trixie | Deprecated / end of life |
| 25.04 | Plucky Puffin | Debian 12 | Bookworm | Deprecated / end of life |
| 24.10 | Oracular Oriole | Debian 12 | Bookworm | Deprecated / end of life |
| 24.04 LTS | Noble Numbat | Debian 12 | Bookworm | Standard support until May 2029 |
| 23.10 | Mantic Minotaur | Debian 12 | Bookworm | Deprecated / end of life |
| 23.04 | Lunar Lobster | Debian 11 | Bullseye | Deprecated / end of life |
| 22.10 | Kinetic Kudu | Debian 11 | Bullseye | Deprecated / end of life |
| 22.04 LTS | Jammy Jellyfish | Debian 11 | Bullseye | Standard support until May 2027 |
| 20.04 LTS | Focal Fossa | Debian 10 | Buster | Standard support ended; Ubuntu Pro/ESM until May 2030 |
| 18.04 LTS | Bionic Beaver | Debian 9 | Stretch | Standard support ended; Ubuntu Pro/ESM until May 2028 |
| 16.04 LTS | Xenial Xerus | Debian 8 | Jessie | Deprecated for standard/ESM use; paid Legacy coverage available |
| 14.04 LTS | Trusty Tahr | Debian 7 | Wheezy | Deprecated for standard/ESM use; paid Legacy coverage available |
| 12.04 LTS | Precise Pangolin | Debian 6 | Squeeze | Deprecated / end of life |

For example, Ubuntu 24.04 shipped while Debian 12 Bookworm was stable and Debian 13 Trixie was still in development. Calling it simply "based on Debian 13" would be misleading. To identify a particular package's Debian origin, inspect its changelog and Ubuntu changes rather than relying on this table.

### Debian Version Lookup

This table gives Debian's own release status, independently of the Ubuntu status above. The latest stable point release at the time of this check is **Debian 13.8**, released on 2026-11-21.

| Debian Version | Code Name | Status as of 2026-12-10 |
|----------------|-----------|------------------------|
| 15 | Duke | Future release; codename announced, not released |
| 14 | Forky | Testing; not yet a stable release |
| 13 | Trixie | Current stable; regular support until August 2028, LTS until June 2030 |
| 12 | Bookworm | Oldstable; LTS until June 2028 |
| 11 | Bullseye | Deprecated / archived; regular and LTS support ended, third-party paid ELTS available |
| 10 | Buster | Deprecated / archived; regular and LTS support ended, third-party paid ELTS available |
| 9 | Stretch | Deprecated / archived; regular and LTS support ended, third-party paid ELTS available |
| 8 | Jessie | Deprecated / end of life |
| 7 | Wheezy | Deprecated / end of life |
| 6 | Squeeze | Deprecated / end of life |

**Sid** always names Debian unstable; it is not a numbered stable release.

Sources: [Ubuntu releases](https://ubuntu.com/project/docs/release-team/list-of-releases/), [Ubuntu support lifecycle](https://ubuntu.com/about/release-cycle), [Ubuntu's Debian merges and syncs](https://ubuntu.com/project/docs/how-ubuntu-is-made/processes/merges-and-syncs/), and [Debian releases](https://www.debian.org/releases/).

## New VPS

Basic configuration for a new Ubuntu virtual private server. Keep your provider's recovery console available while changing SSH or firewall settings.

### Tools

This is an overview of all tools used:

| Category        | Tool                    | Type        | License / Source |
| --------------- | ----------------------- | ----------- | ---------------- |
| OS & Packages   | apt, systemctl          | Built-in    | Debian/Ubuntu    |
| Firewall        | UFW                     | Open-source | Canonical        |
| SSH             | OpenSSH                 | Open-source | BSD-style        |
| Monitoring      | htop / iotop            | Open-source | GPL              |
| Backups         | tar / cron              | Built-in    | GNU              |
| Updates         | unattended-upgrades     | Open-source | Debian           |
| Auditing        | Lynis                   | Open-source | GPLv3            |

### Steps

Read this as a basic setup and security checklist (there is always more that can be done :D ):

Connect to your new server and apply updates:

``` sh
ssh myusername@vps-ip
sudo apt update && sudo apt upgrade
uname -a
cat /etc/os-release
```

Use the account supplied by your provider. If only root access is supplied, use it to create a sudo-enabled user, then switch to that account. Do not enable root password login merely to follow this guide.

Create a user with administrative access through `sudo`:

``` sh
sudo adduser myusername
sudo usermod -aG sudo myusername
groups myusername       # myusername : myusername sudo
su - myusername
sudo whoami             # root
```

Configure time synchronization:

``` sh
sudo timedatectl set-timezone Europe/Berlin   # adjust accordingly
sudo timedatectl set-ntp true
timedatectl status
```

Use the time-sync service already installed, such as `systemd-timesyncd` or chrony; do not install a competing NTP service unnecessarily.

Enforce journald limits by editing `/etc/systemd/journald.conf` and set:

```txt
SystemMaxUse=500M
SystemMaxFileSize=100M
MaxRetentionSec=30day
```

Apply the changes with `sudo systemctl restart systemd-journald`. Retention limits remove older log data; choose values appropriate to your operational requirements.

#### SSH

Generate SSH Keys (on your local machine):

``` sh
ssh-keygen -t ed25519 -C "email@address.com"
cat ~/.ssh/id_ed25519.pub
```

Add Your Public Key to the Server (as your new user, not root)

``` sh
mkdir -p ~/.ssh
chmod 700 ~/.ssh
nano ~/.ssh/authorized_keys   # paste your public key here
chmod 600 ~/.ssh/authorized_keys
```

Test key-only SSH login from a new terminal on your local machine, keeping the original server session open:

``` sh
ssh -o PreferredAuthentications=publickey -o PasswordAuthentication=no myusername@vps-ip
```

Inspect `/etc/ssh/sshd_config` and its included files first. On Ubuntu, included snippets are read early, and the first obtained value usually wins. Create `/etc/ssh/sshd_config.d/00-local-hardening.conf` with:

``` txt
PasswordAuthentication no
KbdInteractiveAuthentication no
PubkeyAuthentication yes
PermitRootLogin no
```

Do not assume editing the main file overrides cloud-init snippets or `Match` blocks. Validate syntax and inspect the effective configuration:

```sh
sudo sshd -t
sudo sshd -T | grep -E '^(passwordauthentication|kbdinteractiveauthentication|pubkeyauthentication|permitrootlogin) '
sudo systemctl reload ssh
```

Retest the regular user's key login in a new terminal before closing the original session. Root SSH login should fail:

``` sh
ssh root@vps-ip
```

#### Firewall

Initial Setup

```sh
sudo apt install ufw
sudo ufw status
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp      # Allow SSH (default)
sudo ufw allow 80/tcp      # Allow HTTP
sudo ufw allow 443/tcp     # Allow HTTPS
```

Open HTTP/HTTPS only if you actually host those services. Provider-level firewall rules must allow the same ports.

Enable UFW and verify:

``` sh
sudo ufw enable
sudo ufw status verbose
```

Change SSH Port:

Changing the port is optional and is not a substitute for key authentication. Port 666 is only an example; choose an unused port. On socket-activated Ubuntu installations, `ssh.socket` may control the listener; inspect it before changing ports and confirm the actual listener with `sudo ss -ltnp`.

``` sh
sudo ufw allow 666/tcp
```

Edit SSH configuration `/etc/ssh/sshd_config` and find or add:

``` txt
Port 666
```

Test and restart SSH:

``` sh
sudo sshd -t
sudo systemctl restart ssh
```

From a new terminal, test the new connection:

``` sh
ssh -p 666 myusername@vps-ip
```

Do not close your old SSH session until this test works.

Once confirmed, remove the old SSH port rule:

``` sh
sudo ufw delete allow 22/tcp
```

Verify the final rules:

``` sh
sudo ufw status numbered
```

Result should look like this:

| Port    | Service      | Purpose               |
| ------- | ------------ | --------------------- |
| 666/tcp | SSH (custom) | Secure shell access   |
| 80/tcp  | HTTP         | Web traffic           |
| 443/tcp | HTTPS        | Encrypted web traffic |

#### Security

Install and configure fail2ban:

``` sh
sudo apt install fail2ban
sudo systemctl enable fail2ban
sudo systemctl start fail2ban
sudo systemctl status fail2ban
```

Add SSH-specific protection by editing `/etc/fail2ban/jail.local` and set:

``` txt
[sshd]
enabled = true
# Match your SSH port:
port = 666
backend = systemd
maxretry = 3
bantime = 1h
```

Validate and reload the jail after editing:

``` sh
sudo fail2ban-client -t
sudo systemctl restart fail2ban
sudo fail2ban-client status sshd
```

#### Hostname

Help identify machines in SSH sessions and logs:

``` sh
sudo hostnamectl set-hostname my-vps
sudo nano /etc/hosts
```

Update the existing `127.0.1.1` entry to the new hostname instead of appending conflicting entries. Check whether your provider manages this file through cloud-init.

#### Updates

Activating unattended upgrades to ensure the server stays up-to-date:

``` sh
sudo apt install unattended-upgrades apt-listchanges
```

Run this and select "yes"

``` sh
sudo dpkg-reconfigure unattended-upgrades
```

Edit this file `sudo nano /etc/apt/apt.conf.d/50unattended-upgrades` and uncomment line:

``` txt
"${distro_id}:${distro_codename}-security";
```

Consider a reboot window only if scheduled downtime is acceptable:

```txt
Unattended-Upgrade::Automatic-Reboot "true";
Unattended-Upgrade::Automatic-Reboot-Time "04:00";
```

Test the unattended upgrades:

``` sh
sudo unattended-upgrade --dry-run --debug
sudo systemctl status unattended-upgrades
```

#### Backups

Schedule automatic backups and maintenance tasks.

Store backups outside the directory being archived to avoid backing up the backups themselves. Example `/usr/local/sbin/backup-home.sh`:

``` sh
#!/bin/sh
set -eu
backup_dir=/var/backups/myusername
mkdir -p "$backup_dir"
chmod 700 "$backup_dir"
tar -czf "$backup_dir/backup_$(date +%F).tar.gz" -C /home myusername
```

Run this script as root so it can read all files and write to `/var/backups`. Make it executable and root-owned before scheduling it in `sudo crontab -e`.

``` sh
sudo chown root:root /usr/local/sbin/backup-home.sh
sudo chmod 700 /usr/local/sbin/backup-home.sh
```

Run the backup daily at 03:00, outside the example 04:00 reboot window:

``` txt
0 3 * * * /usr/local/sbin/backup-home.sh
```

The root cron job runs `/usr/local/sbin/backup-home.sh`; the ownership and permissions above make it root-managed.

#### Audit

Automated system security audit with [lynis](https://github.com/CISOfy/lynis/):

``` sh
sudo apt install lynis
sudo lynis audit system
```

## Checks

- [ ] SSH key authentication works
- [ ] Password authentication is disabled
- [ ] Root login is blocked
- [ ] Firewall is active and configured
- [ ] Automatic updates working
- [ ] Hosted services, if any, are configured for production
- [ ] HTTPS certificates, if applicable, are valid
- [ ] Off-server backups exist and a restore has been tested

## Config System

Update and clean up:

``` sh
sudo apt update && sudo apt upgrade && sudo apt autoremove && sudo apt autoclean
```

### Add/Remove User

Run account-administration commands as root or with `sudo`. `userdel -r` also removes the user's home directory. Locking a password does not prevent SSH-key authentication.

``` sh
adduser <user> # Add user
gpasswd -a <user> <group> # Add user to group
groups <user> # Show groups the user is added to
gpasswd -d <user> <group> # Remove user from group

passwd -l <user> # Lock the  User account
killall -9 -u <user> # Kill all running processes of the User
crontab -r -u <user> # Delete the user's cron jobs
userdel -r <user> # Delete/ remove user account and files
```

### Keyboard layout

``` sh
sudo dpkg-reconfigure keyboard-configuration
sudo service keyboard-setup restart
```

### New password

``` sh
passwd
```

## Mount WebDAV share

I use a FileRun server with WebDAV enabled. Replace the example URL, account and mount path with your own values.

Install `davfs2` and mount the drive e.g. to `/mnt/dav/`

``` sh
sudo apt-get install davfs2
sudo mkdir -p /mnt/dav
sudo mount -t davfs -o noexec https://filerun.0xfab1.net/remote.php/webdav/ /mnt/dav/
```

Use `umount` to unmount the WebDAV share:

``` sh
sudo umount /mnt/dav
```

Alternatively, use fstab to make mounting more convenient:

Run this command and make sure to allow unprivileged users to mount WebDAV resources:

``` sh
sudo dpkg-reconfigure davfs2
```

Additionally, make sure your user is a member of the davfs2 group, then sign out and back in:

``` sh
sudo usermod -a -G davfs2 fab1
```

Edit `/etc/fstab` and add a line, for example for `filerun.0xfab1.net`:

``` sh
https://filerun.0xfab1.net/remote.php/webdav/ /mnt/dav davfs _netdev,noauto,user,uid=fab1,gid=fab1 0 0
```

Edit `/etc/davfs2/secrets` and add username and password:

``` sh
/mnt/dav fab1 password
```

Use your actual account and set the secrets file's permissions with `sudo chmod 600 /etc/davfs2/secrets`.

Run this command to mount the WebDAV share to `/mnt/dav`

``` sh
mount /mnt/dav
```

## Install stuff

Download latest deb release and install it

``` sh
sudo apt-get install ./name.deb
```

## Firefox

Streaming-site support on Linux varies by provider. In Firefox, check that DRM-controlled content is enabled and Widevine is available. Spoofing an old Windows user-agent does not provide missing DRM support; consult the provider's supported-browser guidance.

## Regolith

[Regolith](https://regolith-desktop.com/) provides a keyboard-driven tiling desktop. Its X11 session uses i3; its Wayland session uses Sway.

Follow the [installation instructions for your Ubuntu release and architecture](https://regolith-desktop.com/docs/using-regolith/install/). The repository URL and session packages have changed since the older Jammy example, so do not copy that repository onto a newer release.

## Errors when updating

Start with the exact error rather than replacing every repository:

``` sh
cat /etc/os-release
sudo apt update
ls -l /etc/apt/sources.list /etc/apt/sources.list.d/
```

Ubuntu 24.04 and newer installations commonly use `/etc/apt/sources.list.d/ubuntu.sources` (deb822 format); older installations may use `/etc/apt/sources.list`. A missing legacy file is not itself an error.

1. Back up the affected source file before editing it.
2. Check that its suite matches your installed release, including the corresponding `-updates` and `-security` suites. Do not switch release codenames as a generic repair.
3. For a failing PPA or third-party repository, disable only its entry (`Enabled: no` in a `.sources` stanza, or comment its `.list` line), then retry `sudo apt update`.
4. Investigate DNS, connectivity, system time or signing-key errors as appropriate. Do not disable signature verification.

`/etc/apt/sources.list.d/` can contain essential official Ubuntu and vendor repositories, not just PPAs. Moving or deleting the entire directory can disable security updates.
