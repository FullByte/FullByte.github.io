---
date: 2023-12-22
modified: 2023-12-22
description: Create encrypted VeraCrypt containers without overwriting existing data, and preserve recovery material.
tags:
- Tech
- Tools
---

# VeraCrypt

| What          | Where                                            |
|---------------|--------------------------------------------------|
| Official Page | <https://www.veracrypt.fr>                       |
| Docs          | <https://www.veracrypt.fr/en/Documentation.html> |
| Download      | <https://www.veracrypt.fr/en/Downloads.html>     |
| Install (Win) | `choco install veracrypt`                        |
| Source        | <https://github.com/veracrypt/VeraCrypt> |

For a first setup, follow the official [container tutorial](https://www.veracrypt.fr/en/Beginner%27s%20Tutorial.html): choose **Create an encrypted file container > Standard VeraCrypt volume**, select a **new, nonexistent filename**, choose size/filesystem, and create it with a strong password.

**Selecting an existing file as the new container overwrites it; it does not encrypt that file in place.** Partition/device creation is a different workflow and can destroy existing data. Do not select an existing drive or system partition just to try the tool.

Mount the container to an unused drive letter, copy files into the mounted volume, then dismount after closing applications using it. Mounted data is accessible to the running OS and applications; encryption at rest does not protect it from malware or an already-unlocked session.

Keep independent backups and securely retain any required password, keyfiles, and nondefault PIM. Back up volume headers where appropriate; a header backup is not a backup of file contents and cannot replace a forgotten password. For whole-container copies, dismount first to avoid inconsistent snapshots.

System encryption and hidden volumes require their own precautions. Review [secure backup guidance](https://www.veracrypt.fr/en/How%20to%20Back%20Up%20Securely.html) and preserve the required rescue media before changing an encrypted system. Verify downloaded installers against the publisher's current signatures/checksums.
