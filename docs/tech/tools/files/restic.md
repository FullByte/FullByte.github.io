---
date: 2023-12-22
modified: 2025-01-09
description: Create encrypted restic backups, verify and restore snapshots, and preview retention policies safely.
tags:
- Tech
- Tools
---

# Restic

Restic is a fast and secure backup program that supports deduplication, encryption, and a variety of backends (like local storage, SFTP, and cloud providers). 
It has native storage backends and can optionally use an [rclone backend](https://restic.readthedocs.io/en/stable/030_preparing_a_new_repo.html#other-services-via-rclone); it does not require rclone for every cloud backup.

| What          | Where                                                           |
|---------------|-----------------------------------------------------------------|
| Official Page | <https://restic.net/>                                           |
| Source        | <https://github.com/restic/restic>                              |
| Install       | <https://restic.readthedocs.io/en/stable/020_installation.html> |

## Tips

- Run `restic check` for repository structure/metadata consistency; add `--read-data` to verify all stored data, or rotate through `--read-data-subset` checks for large repositories.
- Perform test restores. A successful backup/check is not proof that an application can be recovered.
- Restic does **not** provide the claimed `--before`/`--after` backup hooks. Use a wrapper or backup orchestrator for database dumps/service coordination, and propagate failures. Copying live database files alone may not produce a consistent backup.
- Keep repository passwords/recovery material securely backed up separately from the repository. Losing all usable credentials makes encrypted backups inaccessible.
- Exit code `3` from `backup` means some source data could not be read: a snapshot may exist, but the backup is incomplete.

## Examples

### Basic Backup

The examples use Bash. Replace paths with verified values and use a password file supplied securely (for example, from a secret manager). It should contain the repository password and have restrictive permissions; do not put real passwords directly in scripts or use the sample text `YourPassword`.

Create a **new** repository once; do not reinitialize an existing one. Keep it outside the source tree and preferably on independent storage:

```bash

#!/usr/bin/env bash
set -eu
export RESTIC_REPOSITORY=/path/to/repo
export RESTIC_PASSWORD_FILE=/path/to/protected-password-file

restic init
```

Then back up a directory to that repository:

```bash
#!/usr/bin/env bash
set -eu
export RESTIC_REPOSITORY=/path/to/repo
export RESTIC_PASSWORD_FILE=/path/to/protected-password-file
restic backup /path/to/data
restic snapshots
```

### Backup with Exclusions

Backup a directory but exclude certain patterns:

```bash
#!/bin/bash
set -eu
export RESTIC_REPOSITORY=/path/to/repo
export RESTIC_PASSWORD_FILE=/path/to/protected-password-file

restic backup /path/to/data --exclude '*.log' --exclude '/path/to/data/temp'
```

### Backup to S3

Back up to a dedicated prefix in an existing S3 bucket. Configure an appropriate AWS credential chain/profile or short-lived role credentials separately; do not hardcode access keys. Initialize the repository once before its first backup:

```bash
#!/bin/bash
set -eu
export RESTIC_REPOSITORY=s3:s3.amazonaws.com/bucket_name/restic
export RESTIC_PASSWORD_FILE=/path/to/protected-password-file

restic backup /path/to/data
```

### Automated Cleanup

Preview retention before deleting anything. Policies are combined, and default grouping is by host and backup paths; tags do not automatically isolate retention groups. Confirm the repository and all affected groups:

```bash

#!/bin/bash
set -eu
export RESTIC_REPOSITORY=/path/to/repo
export RESTIC_PASSWORD_FILE=/path/to/protected-password-file

# Keep the last 7 daily backups, 4 weekly backups, and 6 monthly backups
restic forget --dry-run --keep-daily 7 --keep-weekly 4 --keep-monthly 6
```

Only after review, apply the policy and reclaim unreferenced data:

```bash
#!/bin/bash
set -eu
export RESTIC_REPOSITORY=/path/to/repo
export RESTIC_PASSWORD_FILE=/path/to/protected-password-file
restic forget --prune --keep-daily 7 --keep-weekly 4 --keep-monthly 6
restic check
```

This is destructive: forgotten/pruned snapshots cannot be relied on for recovery. Plan pruning separately from active backups; see [retention details](https://restic.readthedocs.io/en/stable/060_forget.html).

### Mount a Repository

On a supported Unix/FUSE setup, mount into an empty user-owned directory for read-only browsing. This is not a substitute for a test restore:

```bash
#!/bin/bash
set -eu
export RESTIC_REPOSITORY=/path/to/repo
export RESTIC_PASSWORD_FILE=/path/to/protected-password-file

mkdir -p "$HOME/restic-mount"
restic mount "$HOME/restic-mount"
```

### Backup with Tags

Backup data with specific tags for easier management:

```bash
#!/bin/bash
set -eu
export RESTIC_REPOSITORY=/path/to/repo
export RESTIC_PASSWORD_FILE=/path/to/protected-password-file

restic backup /path/to/data --tag monthly --tag critical
```

### List Snapshots with Tags

List only the snapshots with a specific tag:

```bash
#!/bin/bash
set -eu
export RESTIC_REPOSITORY=/path/to/repo
export RESTIC_PASSWORD_FILE=/path/to/protected-password-file

restic snapshots --tag monthly
```

### Restore a Snapshot

List snapshots, select the intended ID, and restore into a **new** directory rather than overwriting live data:

```bash
restic -r /path/to/repo --password-file /path/to/protected-password-file restore SNAPSHOT_ID --target /path/to/new-restore-directory
```

The restored tree includes the backed-up path hierarchy. To restore just a subtree without its parent hierarchy, find its path with `restic ls SNAPSHOT_ID` and use `SNAPSHOT_ID:/path/inside/snapshot` as the restore source. On Windows, restoring some security metadata requires additional privileges; do not ignore reported restore errors. Inspect files, permissions, and application recovery requirements; see [restore guidance](https://restic.readthedocs.io/en/stable/050_restore.html).

### Backup and Send Notification

Backup data and send a notification email if the backup fails:

```bash
#!/bin/bash
set -u
set -o pipefail
export RESTIC_REPOSITORY=/path/to/repo
export RESTIC_PASSWORD_FILE=/path/to/protected-password-file

if restic backup /path/to/data; then
    exit 0
else
    status=$?
    printf 'Backup failed (exit %s).\n' "$status" >&2
    if ! printf 'Backup failed (exit %s).\n' "$status" | mail -s "Restic Backup Failure" your@email.com; then
        printf '%s\n' 'Failure notification could not be sent.' >&2
    fi
    exit "$status"
fi
```

`mail` requires a separately configured mail transport. Notification failure must not turn a failed/incomplete backup into a successful scheduled job.
