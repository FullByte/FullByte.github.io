---
date: 2023-12-22
modified: 2025-09-05
description: Authenticated omg.lol pastebin and status API examples with valid JSON and explicit error handling.
tags:
- Tech
- Tools
---

# OMG.lol

| What          | Where |
|---------------|-------|
| Official Page | <https://omg.lol/> |

See the [official API reference](https://api.omg.lol). These examples use Bash and curl with `--fail-with-body` (curl 7.76+). Supply `OMGLOL_ADDRESS` for your own address and `OMGLOL_TOKEN` securely through the environment; do not paste real tokens into shell history or source control. Check the JSON `request.success`/message as well as the HTTP status.

## Add Note

```sh
curl --fail-with-body --request POST \
  --header "Authorization: Bearer ${OMGLOL_TOKEN:?Set OMGLOL_TOKEN securely}" \
  --header 'Content-Type: application/json' \
  "https://api.omg.lol/address/${OMGLOL_ADDRESS:?Set OMGLOL_ADDRESS}/pastebin" \
  --data '{"title":"new-paste","content":"This is a new paste."}'
```

Pastebin POST creates **or updates** an entry by title; reusing a title can replace its content.

## Add Post

```sh
curl --fail-with-body --request POST \
  --header "Authorization: Bearer ${OMGLOL_TOKEN:?Set OMGLOL_TOKEN securely}" \
  --header 'Content-Type: application/json' \
  "https://api.omg.lol/address/${OMGLOL_ADDRESS:?Set OMGLOL_ADDRESS}/statuses" \
  --data '{"emoji":"\ud83d\udc68\ud83c\udffb\u200d\ud83d\udcbb","content":"Testing!","skip_mastodon_post":true}'
```

The JSON escapes encode the programmer emoji without mojibake. This creates a status, not a weblog post. `skip_mastodon_post` avoids an optional cross-post; the status itself is still published.

## Read Pastebin

```sh
curl --fail-with-body \
  --header "Authorization: Bearer ${OMGLOL_TOKEN:?Set OMGLOL_TOKEN securely}" \
  "https://api.omg.lol/address/${OMGLOL_ADDRESS:?Set OMGLOL_ADDRESS}/pastebin"
```

The authenticated request retrieves the entire pastebin for an authorized address. Without authentication, the same endpoint returns only listed pastes:

```sh
curl --fail-with-body \
  "https://api.omg.lol/address/${OMGLOL_ADDRESS:?Set OMGLOL_ADDRESS}/pastebin"
```

## Create Pastebin entry

```sh
curl --fail-with-body --request POST \
  --header "Authorization: Bearer ${OMGLOL_TOKEN:?Set OMGLOL_TOKEN securely}" \
  --header 'Content-Type: application/json' \
  "https://api.omg.lol/address/${OMGLOL_ADDRESS:?Set OMGLOL_ADDRESS}/pastebin" \
  --data '{"title":"another-paste","content":"This is another paste."}'
```

An unlisted paste is not an encrypted secret store. Do not publish credentials/private data, and do not blindly retry mutating requests after an uncertain response.
