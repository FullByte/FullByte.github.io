---
date: 2023-12-22
modified: 2023-12-22
description: Use Windows File Recovery with the correct scan mode and a separate recovery destination.
tags:
- Tech
- Tools
---

# File Recovery

Store: <https://www.microsoft.com/en-us/p/windows-file-recovery/9n26s50ln705?activetab=pivot:overviewtab>

First check the Recycle Bin, backups, and cloud version history. **Stop writing to the source drive**: installing software, downloading files, or creating a new partition there can overwrite deleted data. For important data or a physically failing disk, consider professional recovery rather than repeated scans.

Run Windows File Recovery from an elevated terminal after reviewing Microsoft's [current instructions](https://support.microsoft.com/en-us/windows/experience/backup-recovery/windows-file-recovery). The source and destination must be different volumes; prefer a separate physical destination device with sufficient free space. The tool creates `Recovery_<date and time>` there. Cloud storage and network shares are not supported.

Use `/regular` for recently deleted files on healthy NTFS volumes, or `/extensive` for older deletions, formatted/corrupt NTFS volumes, and FAT/exFAT. These replace the old examples' `/r` mode. Recovery is not guaranteed, especially after overwriting or SSD TRIM.

The examples below are PowerShell-compatible. **Replace `ExampleUser`, source `C:`, and destination `E:` with verified values**; quote filters containing spaces or wildcards. Do not run these examples blindly against your system drive.

Recover a specific file from your C: drive to the recovery folder on an E: drive.

``` ps1
winfr C: E: /regular /n "\Users\ExampleUser\Documents\QuarterlyStatement.docx"
```

Recover jpeg and png photos from your Pictures folder to the recovery folder on an E: drive.

``` ps1
winfr C: E: /extensive /n "\Users\ExampleUser\Pictures\*.JPEG" /n "\Users\ExampleUser\Pictures\*.PNG"
```

Recover your Documents folder from your C: drive to the recovery folder on an E: drive.

``` ps1
winfr C: E: /regular /n "\Users\ExampleUser\Documents\"
```

Recover PDF and Word files from your C: drive to the recovery folder on an E: drive.

``` ps1
winfr C: E: /regular /n "*.pdf" /n "*.docx"
```

Recover any file with the string "invoice" in the filename by using wildcard characters.

``` ps1
winfr C: E: /extensive /n "*invoice*"
```

Confirm the displayed source/destination before accepting the recovery prompt. Inspect recovered files rather than assuming a successful scan means their contents are intact.
