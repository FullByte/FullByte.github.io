---
date: 2024-11-26
modified: 2026-12-11
description: Self-hosted Gotify notifications and a GitHub Actions example with safely handled message content.
tags:
- Tech
- Tools
---

# Gotify

Gotify is a self-hosted notification server with a web interface and HTTP API. Create an **application token** for sending messages; client tokens serve a different purpose.

| What          | Where |
|---------------|-------|
| Official Page | <https://gotify.net/> |
| Source        | <https://github.com/gotify/server> |
| Download      | <https://github.com/gotify/server/releases> |
| Install       | <https://gotify.net/docs/install> |

## Using gotify with github actions

Example notification step **after a successful container build** in an `ubuntu-latest` job. Store `GOTIFY_URL` (the HTTPS server base URL) and `GOTIFY_TOKEN` (an application token) in GitHub Actions secrets.

Pass the commit message through an environment variable, not directly into shell source. `--form-string` also prevents a leading `@` in message text from being interpreted as a file upload.

```yml
- name: Notify Gotify
  shell: bash
  env:
    GOTIFY_URL: ${{ secrets.GOTIFY_URL }}
    GOTIFY_TOKEN: ${{ secrets.GOTIFY_TOKEN }}
    MESSAGE: ${{ github.event.head_commit.message || github.sha }}
  run: |
    curl --fail-with-body --silent --show-error \
      --connect-timeout 10 --max-time 30 \
      --header "X-Gotify-Key: ${GOTIFY_TOKEN}" \
      --form-string "title=0xfab1.net updated" \
      --form-string "message=${MESSAGE}" \
      --form-string "priority=5" \
      "${GOTIFY_URL%/}/message"
```

The token is sent in a header rather than a URL query string. Do not enable shell tracing or verbose HTTP logging for this step. Transport errors and HTTP 4xx/5xx responses fail the step. This command does not follow redirects; use the server's actual API base URL. Automatic retries can create duplicate notifications. See [Gotify's message API](https://gotify.net/docs/pushmsg).