---
date: 2023-12-22
modified: 2023-12-22
description: WSL commands, safe disk attachment and offline VHD compaction, and per-distribution/global configuration.
tags:
- Tech
- Tools
---

# WSL

| What | Where                                            |
|------|--------------------------------------------------|
| Docs | <https://learn.microsoft.com/en-us/windows/wsl/> |

## Commands

Some helpful [commands](https://learn.microsoft.com/windows/wsl/basic-commands), run from Windows PowerShell or CMD. Replace distribution and user names with those installed on your machine; Ubuntu 22.10 is end-of-life, so the examples use Ubuntu 24.04 LTS:

- Update WSL: ```wsl --update```
- Check installed components: ```wsl --version``` and ```wsl --status```
- List all available WSL distributions: ```wsl --list --online```
- List locally installed distros: ```wsl --list --verbose```
- Install a distribution: ```wsl --install -d Ubuntu-24.04```
- Set default distro: ```wsl --set-default Ubuntu-24.04```
- Open WSL from PowerShell as an existing Linux user: ```wsl --distribution Ubuntu-24.04 --user fab1```
- Stop one distribution: ```wsl --terminate Ubuntu-24.04```
- Stop all distributions and the WSL 2 VM: ```wsl --shutdown```; the next launch starts it again.
- Change an installed distro to WSL 2: ```wsl --set-version kali-linux 2``` (back up first).

Save work before termination or shutdown, including work in Docker/other WSL-backed applications. Do not rely on the old `LxssManager` service name to restart modern Store WSL.

The Linux root account typically has no usable password, not a random password you must change. `sudo` normally asks for your regular Linux user's password. To reset that user's password, launch your own distribution with `wsl --distribution Ubuntu-24.04 --user root` and run `passwd fab1` inside it; enabling root-password login is unnecessary.

Export a backup before conversion or deletion. Save and close applications first, then stop the distribution so files are not changing during export:

``` ps1
wsl --terminate Ubuntu-24.04
wsl --export Ubuntu-24.04 "D:\Backups\Ubuntu-24.04.tar"
```

Choose an existing backup directory with sufficient space and verify the export succeeded; back up bind-mounted Windows data separately. **`wsl --unregister DISTRIBUTION_TO_DELETE` permanently deletes that distribution's data, settings, and software**, not just its registration.

Current Store WSL includes the kernel and is updated with `wsl --update`. The architecture-specific kernel MSI is for older inbox/manual installations; follow the [manual installation guide](https://learn.microsoft.com/windows/wsl/install-manual) rather than forcing an old x64 installer on every machine.

[Mount Linux File System](https://learn.microsoft.com/windows/wsl/wsl2-mount-disk)

Physical disk mounting requires WSL 2 and administrator privileges. Inventory disks with `Get-CimInstance Win32_DiskDrive | Select-Object Index, Model, Size, DeviceID` (`wmic` is deprecated). Confirm the exact disk and partition before mounting: the whole disk must be available to WSL, so you cannot mount the Windows system disk or a disk in use by Windows. USB flash drives are not directly supported by this command; see [usbipd](usbipd.md) for USB-device sharing.

This example mounts partition 1 of a verified ext4 disk numbered **3** read/write. Replace the number/type with your actual disk; do not copy the example blindly:

``` ps1
wsl --mount '\\.\PHYSICALDRIVE3' --partition 1 --type ext4
wsl --distribution Ubuntu-24.04 -- lsblk -f
```

Use the mount location reported by WSL/`findmnt`, rather than assuming a fixed path. When finished, close files on that disk and run from Windows:

``` ps1
wsl --unmount '\\.\PHYSICALDRIVE3'
```

Omitting the disk path unmounts all disks attached with `wsl --mount`.

## Reclaim storage space

This is an advanced **offline** operation for a dynamically expanding WSL 2 VHDX. Make a verified backup first, save all work, and close Docker Desktop or other applications that might restart WSL. Do not compact a live disk, truncate the VHDX, or use DiskPart `clean`/`format`.

Choose the exact installed distribution:

``` ps1
wsl --list --verbose
$Distro = 'Ubuntu-24.04'
```

Measure guest filesystem usage and trim freed blocks **before** shutting down:

``` ps1
wsl --distribution $Distro -- df -h /
wsl --distribution $Distro -- sudo fstrim -v /
```

`df` reports filesystem capacity/used space inside Linux, not the host VHDX file size. Deleting files alone does not necessarily shrink that file. Stop if trim reports an error rather than assuming space was reclaimed.

Locate the standard `ext4.vhdx` for your chosen distribution, rejecting missing or ambiguous registrations:

``` ps1
$registrations = @(Get-ChildItem -LiteralPath HKCU:\Software\Microsoft\Windows\CurrentVersion\Lxss -ErrorAction Stop |
    Where-Object { $_.GetValue('DistributionName') -eq $Distro })
if ($registrations.Count -ne 1) {
    throw "Expected exactly one WSL registration for $Distro; found $($registrations.Count)."
}
$vhdx = Join-Path ($registrations[0].GetValue('BasePath')) 'ext4.vhdx'
Get-Item -LiteralPath $vhdx -ErrorAction Stop | Select-Object FullName, Length
```

For custom/import-in-place distributions, the filename may differ; use their actual registered VHDX and confirm it belongs to the chosen distribution. `Length` is the file's logical size; for sparse files, Windows "Size on disk" can be smaller.

Now stop **all** WSL instances:

``` ps1
wsl --shutdown
```

Do not run another Linux command before compaction: even `wsl ... df` starts WSL again. Open `diskpart` in an administrator terminal and replace the placeholder below with the verified full `$vhdx` path. Check `detail vdisk` before proceeding:

``` cmd
select vdisk file="PASTE_THE_VERIFIED_VHDX_PATH"
detail vdisk
attach vdisk readonly
compact vdisk
detach vdisk
exit
```

Check the VHDX's host file size again after detaching. Compaction reduces host allocation, not the filesystem capacity shown by `df`, and may reclaim less than expected. If DiskPart reports the disk is in use or cannot compact its storage type (including sparse VHD restrictions), stop and consult the current [WSL disk-space guidance](https://learn.microsoft.com/windows/wsl/disk-space) and [DiskPart requirements](https://learn.microsoft.com/windows-server/administration/windows-commands/compact-vdisk); do not force attachment or disable storage features blindly. `wsl --manage ... --resize` expands capacity on supported versions; it is not a compaction command.

## Configurations

To configure WSL there are [2 main config files](https://learn.microsoft.com/windows/wsl/wsl-config): `.wslconfig` and `wsl.conf`

- `.wslconfig` located in the Windows `%UserProfile%` directory to configure settings globally across all **WSL 2** distributions; it does not affect WSL 1.
- `wsl.conf` located in the /etc directory of the WSL distro to configure settings per-distribution.

These are **customization examples**, not recommended defaults to paste wholesale. Merge only needed settings and preserve existing configuration. For `Ubuntu-24.04`, `wsl.conf` can be accessed at `\\wsl.localhost\Ubuntu-24.04\etc\wsl.conf`; editing normally requires Linux root privileges.

``` ini
# Automatically mount Windows drive when the distribution is launched
[automount]

# Set to true will automount fixed drives (C:/ or D:/) with DrvFs under the root directory set above. Set to false means drives won't be mounted automatically, but need to be mounted manually or with fstab.
enabled = true

# Sets the directory where fixed drives will be automatically mounted. This example changes the mount location, so your C-drive would be /c, rather than the default /mnt/c. 
root = /

# DrvFs-specific options can be specified.  
options = "metadata,umask=077,fmask=011,case=off"

# Sets the `/etc/fstab` file to be processed when a WSL distribution is launched.
mountFsTab = true

# Keep generated hosts and DNS configuration unless you manage them yourself.
[network]
hostname = wslvm
generateHosts = true
generateResolvConf = true

# Set whether WSL supports interop process like launching Windows apps and adding path variables. Setting these to false will block the launch of Windows processes and block adding $PATH environment variables.
[interop]
enabled = true
appendWindowsPath = true

# Set the user when launching a distribution with WSL.
[user]
default = fab1

# Enable systemd on a supported WSL 2 installation if it is not already enabled.
[boot]
systemd = true
# Legacy non-systemd alternative, only with Docker Engine already installed:
# command = service docker start
```

Replace `fab1` with an existing account. DrvFs defaults to that account's UID/GID; if overriding them, get the real values with `id -u` / `id -g`, not a copied `1003`. `umask` combines with `fmask`/`dmask` using bitwise OR: `077` and `011` still give an effective file mask of `077`, which does **not** remove owner execute permission. These metadata settings do not override Windows access controls.

Setting `generateResolvConf=false` requires managing DNS yourself and can prevent DNS tunneling from working; disabling interop prevents launching Windows executables. With systemd, manage an installed Docker Engine through its systemd service instead of also adding a boot command (Docker Desktop integration is a different setup).

By default `.wslconfig` is located here: `C:\Users\<UserName>\.wslconfig`.

``` ini
# Settings apply across all Linux distros running on WSL 2
[wsl2]

# Limits VM memory to use no more than 4 GB, this can be set as whole numbers using GB or MB
memory=4GB

# Sets the VM to use two virtual processors
processors=2

# Specify a custom Linux kernel to use with your installed distros. The default kernel used can be found at https://github.com/microsoft/WSL2-Linux-Kernel
# kernel=C:\\temp\\myCustomKernel

# Legacy compatibility only; this does not make end-of-life images supported.
# kernelCommandLine=vsyscall=emulate

# Sets amount of swap storage space to 8GB, default is 25% of available RAM
swap=8GB

# Sets swapfile path location, default is %USERPROFILE%\AppData\Local\Temp\swap.vhdx
# swapfile=C:\\temp\\wsl-swap.vhdx

# Disables free-page reporting to Windows; may increase host memory pressure.
# This does not disable every mechanism that returns memory.
pageReporting=false

# Enables forwarding Windows localhost connections to WSL 2 under NAT networking.
localhostForwarding=true

# Disables nested virtualization
nestedVirtualization=false

# Turns on output console showing contents of dmesg when opening a WSL 2 distro for debugging
debugConsole=true
```

Custom kernel/swap paths are commented out because nonexistent paths can prevent startup; use an existing kernel and writable swap directory if enabling them. Memory, processor, swap, nested-virtualization, page-reporting, and debug-console values are deliberate overrides, not universal performance improvements. Normally leave defaults unless diagnosing a specific problem.

After saving per-distribution settings, save work and run `wsl --terminate <distribution>` from Windows, then relaunch. For global `.wslconfig` changes, use `wsl --shutdown` and relaunch; this stops every running distribution and WSL-backed workload.
