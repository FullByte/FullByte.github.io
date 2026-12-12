---
date: 2023-12-22
modified: 2023-12-22
description: Copy files with Robocopy while checking destinations, previewing mirrors, and handling exit codes.
tags:
- Tech
- Tools
---

# Robocopy

Robocopy performs resilient Windows file copies. A copy or mirror is not a historical/versioned backup.

| What | Where                                                                                      |
|------|--------------------------------------------------------------------------------------------|
| Docs | <https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/robocopy> |

## Example

A non-deleting copy script. Replace the paths, and create the marker `.backup-target` **only on the verified intended destination device** before scheduling:

```bat
@echo off
set "SRC=C:\source\path"
set "DST=E:\destination"
if not exist "%SRC%\." (
  echo Source directory is missing. 1>&2
  exit /b 1
)
if not exist "E:\.backup-target" (
  echo Verified destination marker is missing. 1>&2
  exit /b 1
)
robocopy "%SRC%" "%DST%" /E /XJ /R:5 /W:5
if errorlevel 8 exit /b 1
exit /b 0
```

The script does the following:

- `C:\source\path`: This is the source directory you want to backup.
- `E:\destination`: This is the destination directory on your USB drive.
- `/E`: Copies subdirectories, including empty ones, without deleting destination-only files.
- `/XJ`: Excludes junction points to avoid unintentionally traversing linked directory trees.
- `/R:5`: This option sets the number of retries on failed copies to 5. If a file cannot be copied due to an error, Robocopy will try to copy it again up to 5 times.
- `/W:5`: This option sets the wait time between retries to 5 seconds.

Robocopy codes **0-7 are nonfatal result states; 8 or greater indicate failure**. The batch wrapper converts those to conventional success/failure for Task Scheduler. Inspect logs/results even for nonfatal mismatches or destination extras. Default `/COPY:DAT` preserves data, attributes, and timestamps, not all NTFS security information.

For an intentional mirror, first preview:

```bat
robocopy "C:\source\path" "E:\destination" /MIR /XJ /R:5 /W:5 /L
```

`/MIR` includes destination deletion. Remove `/L` **only after** reviewing both paths and the deletion list; never point it at a drive root or a folder containing unrelated files. Missing/incomplete source data can otherwise destroy a good destination copy.

More options (add to a complete source/destination command):

- Exclude files: `/XF "*.tmp" "*.log"`.
- Exclude directories: `/XD "excludethis"` (not `/XF`).
- Exclude hidden **files**: `/XA:H`; this does not mean "exclude every hidden directory".
- Use `/S` instead of `/E` if empty directories should be omitted.
- For appropriate FAT/exFAT timestamp comparisons, consider `/FFT` (two-second precision).

## Tips

### USB

Renaming a volume to "O" sets its **label**, not its drive letter. Assign a preferred letter such as `O:` in Disk Management if needed, but confirm it is still the intended device before every job. Update all script paths/marker checks consistently; a letter alone is not a reliable device identity.

USB drive letters can change or be reused by another device. A destination marker is an additional guard, not authentication: do not copy it to arbitrary drives. Check free space and keep an independent/versioned backup for important files.

![robocopy_usb](_robocopy_usb.webp)

### Windows Task Scheduler

Use the Windows Task Scheduler to run the script regularly e.g.:

Set a trigger e.g. a regular time to run the backup:

![robocopy_schedule](_robocopy_schedule1.webp)

Link the bat file created earlier:

![robocopy_schedule](_robocopy_schedule2.webp)

Choose conditions such as AC power and an available network as appropriate. A network condition alone does not prove that a particular WiFi network, VPN, share, or USB target is ready; retain script-level destination checks.

![robocopy_schedule](_robocopy_schedule3.webp)

Allow enough runtime for the expected copy size, avoid overlapping jobs, and monitor the task's result/log. A forced timeout can interrupt a copy; choose it deliberately rather than assuming termination means completion:

![robocopy_schedule](_robocopy_schedule4.webp)
