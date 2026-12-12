---
date: 2023-12-22
modified: 2023-12-22
description: Copy directory contents with rsync, or safely remove successfully transferred source files.
tags:
- Tech
- Tools
---

# rsync

| What          | Where                                        |
|---------------|----------------------------------------------|
| Official Page | <https://rsync.samba.org/>                   |
| Documentation | <https://rsync.samba.org/documentation.html> |

Copy directory contents recursively, preserving archive attributes:

``` sh
rsync -a -- "/path/to/source/folder/" "/path/to/destination/folder/"
```

The source's trailing `/` means **its contents**, rather than nesting `folder` under the destination. Quote paths containing spaces. Without `-r` or `-a`, the original directory example skips recursion.

To remove successfully copied source files, preview the operation first:

``` sh
rsync -a --checksum --remove-source-files --dry-run --itemize-changes -- "/path/to/source/folder/" "/path/to/destination/folder/"
```

After checking the paths and preview, run without `--dry-run`:

``` sh
rsync -a --checksum --remove-source-files --itemize-changes -- "/path/to/source/folder/" "/path/to/destination/folder/"
```

`--checksum` compares content when deciding whether existing same-sized files need updating, rather than relying only on size/mtime. This costs extra disk I/O; it is separate from rsync's normal verification of transferred data.

Use this only for files that are no longer being written, with a destination outside the source tree. `--remove-source-files` removes synchronized **non-directory entries**, including symlinks, even when a matching destination did not need retransmission; it leaves source directories behind. It is not an atomic move, and errors can leave a mixture of copied and remaining files. Check the exit status and keep a backup.

This is not `--delete`, which removes destination entries absent from the source. `-a` does not include hard-link, ACL or extended-attribute preservation (`-H`, `-A`, `-X`); platform support varies. For remote-shell transfers, rsync must also be installed on the remote host.
