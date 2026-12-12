---
date: 2023-12-22
modified: 2023-12-22
description: Clone GitLab repositories over HTTPS without putting access tokens in URLs.
tags:
- Tech
- Tools
---

# GitLab

| What          | Where |
|---------------|-------|
| Official Page | <https://about.gitlab.com/> |
| Source        | <https://gitlab.com/gitlab-org/gitlab> |
| Download      | <https://about.gitlab.com/install/> |
| Install       | <https://docs.gitlab.com/install/> |

## Clone with HTTPS and Access Token

Create a [personal access token](https://docs.gitlab.com/user/profile/personal_access_tokens/) in your GitLab account settings. For Git over HTTPS, use `read_repository` for clone/fetch/pull or `write_repository` when pushing is required; avoid the broader `api` scope for Git-only access. Set a short, appropriate expiry.

Replace the namespace/project below, but **do not put the token in the URL**:

``` sh
git clone https://gitlab.com/NAMESPACE/PROJECT.git
```

When prompted, enter a nonempty username (your GitLab username is convenient) and use the token as the password. A configured credential helper may provide credentials instead of prompting; use an OS-backed credential manager, not Git's plaintext `credential.helper store`.

Embedding a token in a clone URL exposes it in shell history, process arguments, and `.git/config`. If a real token was used that way, revoke/rotate it, replace the remote with a token-free URL, and remove exposed copies. For self-managed GitLab, substitute its trusted hostname and keep TLS verification enabled.

For CI, prefer the platform's appropriately scoped job token or project/deploy credentials rather than a developer's personal token.
