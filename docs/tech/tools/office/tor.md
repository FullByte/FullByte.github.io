---
date: 2023-12-22
modified: 2026-12-12
description: Tor privacy limitations and running a volunteer Snowflake proxy.
tags:
- Tech
- Tools
---

# Tor

Tor is a free, open-source network designed to reduce linkability between users and destinations by routing connections through volunteer relays. It does **not** guarantee that you cannot be tracked: logging into an identifying account, unsafe browser changes and traffic-correlation attacks can undermine anonymity. Use HTTPS for end-to-end protection to ordinary websites; Tor alone does not encrypt the exit-to-website connection.

| What          | Where |
|---------------|-------|
| Official Page | <https://www.torproject.org/> |
| Source        | [Tor Browser source](https://gitlab.torproject.org/tpo/applications/tor-browser) |
| Download      | <https://www.torproject.org/download/> |
| Install       | Use the official Tor Browser download for your platform; installing a `tor` daemon is not installing Tor Browser. |

Tor Browser routes its own traffic, not every application on your device. Avoid extra extensions or changes that make its fingerprint unusual. See the [Tor documentation](https://support.torproject.org/about-tor/).

## snowflake-proxy

Snowflake is a censorship-circumvention transport. Running a volunteer proxy helps other users reach a Tor bridge; it does not make your own browsing anonymous and is **not a Tor exit relay**.

The following example is for **Docker Engine on Linux**, using host networking. Save it as `compose.yaml` in a dedicated directory. Docker Desktop host networking is platform/version-dependent and may need explicit enabling; do not assume this Linux configuration works unchanged on Windows/macOS.

```yaml
services:
  snowflake-proxy:
    image: thetorproject/snowflake-proxy:latest
    network_mode: host
    container_name: snowflake-proxy
    pull_policy: always
    restart: unless-stopped
    command: ["-summary-interval", "1m"]
```

Start and inspect just this service using Compose v2:

```sh
docker compose up -d snowflake-proxy
docker compose logs --tail=50 snowflake-proxy
```

When you intend to stop volunteering:

```sh
docker compose stop snowflake-proxy
```

Do not enable `-unsafe-logging`: it disables privacy-preserving log scrubbing. Keep logs limited and protected. The `latest` tag changes over time; use a verified version/digest when reproducibility matters.

WebRTC/STUN and the host's NAT/firewall determine connectivity. A running container is not proof that clients can use it; inspect connection summaries and follow the [official standalone proxy guide](https://community.torproject.org/relay/setup/snowflake/standalone/). It recommends stable connectivity and suitable UDP reachability, not indiscriminately opening all host ports.
