---
description: PocketBase setup and authenticated REST API examples.
tags:
- Tech
- Tools
---

# PocketBase

PocketBase is a Go backend with embedded SQLite, authentication, realtime subscriptions and an administration UI. It is still pre-1.0; upstream warns against production-critical use without accepting migration and compatibility risks.

- [Documentation and downloads](https://pocketbase.io/docs/)
- [Current source and releases](https://ganigeorgiev.com/pocketbase/pocketbase)

Extract the appropriate binary and run `./pocketbase serve` (Windows: `.\pocketbase.exe serve`) in a dedicated directory. By default it listens on `127.0.0.1:8090`; follow the first-run installer link to create your own superuser, then use `http://127.0.0.1:8090/_/`.

`pb_data` contains database/uploads and must be backed up and kept out of version control; `pb_migrations` contains collection migrations. `.config/code-server/config.yaml` configures code-server, **not PocketBase**. See `pocketbase --help` for supported CLI options.

## API

### Curl

These Bash/Git Bash examples target **your own instance**, not the project's documentation website. Use UTF-8 JSON and a plain header file without a BOM:

``` sh
PB_URL='http://127.0.0.1:8090'
```

Auth with Token

Put `Authorization:YOUR_AUTH_TOKEN` in a protected `auth-header.txt` file, replacing the placeholder with a valid token. This keeps the token out of curl's command-line arguments. The following administrative request requires a superuser token:

```sh
curl --fail-with-body --silent --show-error --header @auth-header.txt \
  "$PB_URL/api/collections/_superusers/records?perPage=50"
```

Auth with Username and Password

Create a protected `credentials.json` containing your own superuser's credentials (these are placeholders, not a working account):

``` json
{"identity":"YOUR_SUPERUSER_EMAIL","password":"YOUR_SUPERUSER_PASSWORD"}
```

``` sh
curl --fail-with-body --silent --show-error --header 'Content-Type: application/json' \
  --data-binary @credentials.json --output auth-response.json \
  "$PB_URL/api/collections/_superusers/auth-with-password"
```

The response in `auth-response.json` contains a sensitive `token` and `record`; protect it as a secret, not debug output to publish. MFA-enabled accounts may need additional authentication steps. Ordinary applications should authenticate their own auth collection (often `users`) and enforce collection rules, not distribute superuser credentials: superusers bypass those rules.

Protect/delete the credential, response and header files appropriately and use HTTPS for remote instances. PocketBase tokens are stateless; discarding a token locally does not revoke copies already held by someone else.
