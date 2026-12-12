---
date: 2023-12-22
modified: 2023-12-22
description: Disable public registration in Gitea while retaining administrator-created accounts.
tags:
- Tech
- Tools
---

# Gitea

| What          | Where |
|---------------|-------|
| Official Page | <https://about.gitea.com/> |
| Source        | <https://github.com/go-gitea/gitea> |
| Download      | <https://dl.gitea.com/gitea/> |
| Install       | <https://docs.gitea.com/installation/install-from-binary> |

## Setup

Disable public registration so administrators create new accounts. This does not remove existing accounts, disable their login, or make repositories private.

Edit the **active** `app.ini`, adding the setting to its existing `[service]` section. The location depends on installation; common paths are `custom/conf/app.ini` and `/etc/gitea/conf/app.ini`. Check the service's `--config` argument rather than creating a second, unused configuration.

```ini
[service]
DISABLE_REGISTRATION = true
```

Restart the exact Gitea service/container for the change to take effect, then check registration in a signed-out/private browser window and confirm an administrator can still create an account.

For the official Docker image, the equivalent environment setting is `GITEA__service__DISABLE_REGISTRATION=true`; recreate the container with the updated environment while preserving its data volume. If anonymous browsing must also be restricted, review `REQUIRE_SIGNIN_VIEW` separately.

See the [configuration reference](https://docs.gitea.com/administration/config-cheat-sheet). Registration settings and defaults should be checked against your installed version.
