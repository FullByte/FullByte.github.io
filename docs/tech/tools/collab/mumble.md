---
date: 2023-12-22
modified: 2023-12-22
description: Install Mumble's voice server, configure access and capacity, and allow the correct TCP/UDP ports.
tags:
- Tech
- Tools
---

# Mumble

| What          | Where                                                  |
|---------------|--------------------------------------------------------|
| Official Page | <https://www.mumble.info/>                             |
| Source        | <https://github.com/mumble-voip/mumble>                |
| Documentation | <https://www.mumble.info/documentation/mumble-server/> |

## Install on Debian/Ubuntu

``` sh
sudo apt-get update
sudo apt-get install mumble-server
```

Install the `mumble` client on participants' desktops, not necessarily on the headless server. On Debian/Ubuntu packages that provide the configuration helper, use it for initial server/admin setup:

``` sh
sudo dpkg-reconfigure mumble-server
sudoedit /etc/mumble-server.ini
```

Check your package's actual configuration path/service name. Back up the file and merge settings into it, preserving database/log paths and permissions. For a small private server, for example:

``` ini
port=64738
users=20
bandwidth=558000
welcometext="Welcome to our private voice server."
serverpassword=REPLACE_WITH_A_UNIQUE_JOIN_PASSWORD
```

Replace the password **before exposing the server**; quote values containing commas and follow the config's escaping rules. `users` is the maximum concurrent client count, and `bandwidth` is the **per-user** speech bandwidth limit in bits/second, not a total server limit.

The join password is not the `SuperUser` administrator password. Set the latter through the package's setup/admin procedure and use registered users and channel ACLs for ongoing administration. Keep both credentials and the database private.

For your own TLS certificate, configure `sslCert`/`sslKey` with files readable by the service and protect the private key. Otherwise Mumble generates a certificate; verify its fingerprint out of band before trusting it. Do not expose the Ice administration port (normally 6502) publicly; keep it disabled or localhost-only with appropriate secrets. `registerPassword` is for the public directory, not joining/admin access; leave public registration unconfigured for a private server.

Restart after editing and inspect errors:

``` sh
sudo systemctl restart mumble-server
sudo systemctl status mumble-server --no-pager
sudo journalctl -u mumble-server --no-pager -n 50
```

See the [configuration reference](https://www.mumble.info/documentation/administration/config-file/) and your installed version's sample file.

Mumble needs both TCP and UDP on the configured port (default 64738). Review host/provider/router rules and adapt them if the port changed:

``` sh
sudo ufw allow 64738/tcp
sudo ufw allow 64738/udp
```

Before enabling UFW remotely, allow your actual SSH/management port, retain a recovery console, and review the existing rules. Then:

``` sh
sudo ufw enable
sudo ufw status numbered
```

Connect a client using the server's hostname, port, and join password, verify its certificate, and test voice from another network. A successful TCP connection alone does not prove UDP voice connectivity.
