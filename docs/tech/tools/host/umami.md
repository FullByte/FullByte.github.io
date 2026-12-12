---
date: 2023-12-22
modified: 2025-09-05
description: Umami self-hosted analytics and version-aware administrator password recovery without default credentials.
tags:
- Tech
- Tools
---

# Umami

| What          | Where                                     |
|---------------|-------------------------------------------|
| Official Page | <https://umami.is/>                       |
| Docs          | <https://umami.is/docs>                   |
| Source        | <https://github.com/umami-software/umami> |

Umami is an open-source, self-hosted web analytics solution.

## Reset Credentials

Prefer recovery through another authorized administrator or your deployment's supported process. For database-level recovery, first back up the database and verify the **installed version's schema**. The [Cloudron procedure](https://docs.cloudron.io/packages/umami/) updates an existing user; it does not require inserting a second administrator with a fixed UUID.

For a current PostgreSQL deployment using Umami's `"user"` table and bcrypt passwords, generate a **unique temporary password/hash** from the installed application's directory (where its `bcryptjs` dependency is available):

```sh
node --input-type=module -e 'import bcrypt from "bcryptjs"; import { randomBytes } from "node:crypto"; const password = randomBytes(24).toString("base64url"); console.log("Temporary password:", password); console.log("bcrypt hash:", bcrypt.hashSync(password, 10));'
```

Keep both outputs private. In an authorized database session, first identify the existing active administrator:

```sql
SELECT user_id, username, role
FROM "user"
WHERE username = 'admin' AND deleted_at IS NULL;
```

Replace the hash placeholder below with the generated hash. Run this **interactively**, inspect `RETURNING`, and commit only if exactly the intended account was updated; otherwise roll back:

``` sql
BEGIN;
UPDATE "user"
SET password = 'REPLACE_WITH_GENERATED_BCRYPT_HASH'
WHERE username = 'admin' AND role = 'admin' AND deleted_at IS NULL
RETURNING user_id, username;
```

Use `COMMIT;` after verification, or `ROLLBACK;` to cancel. A zero-row result is **not** a successful reset. Use the real existing username if it is not `admin`; do not change the account's role just to recover its password.

The original unquoted `user` insert is invalid for this PostgreSQL table, can collide with existing IDs/usernames, and introduces a publicly known `admin`/`umami` credential. Older MySQL/schema versions need their own supported procedure. After recovery, set the final password and revoke sessions through supported administration features; a direct database write does not guarantee invalidation of all legacy sessions. Password recovery does not remove MFA requirements.
