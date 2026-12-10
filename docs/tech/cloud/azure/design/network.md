---
date: 2023-12-22
modified: 2023-12-22
description: Compare Azure traffic distribution and connectivity options by scope, protocol, and routing behavior.
tags:
- Tech
- Cloud
---

# Network

## Load-balancing options

These services operate at different layers. [Traffic Manager](https://learn.microsoft.com/en-us/azure/traffic-manager/traffic-manager-overview) returns DNS answers; it does not proxy application traffic. Both DNS routing and TCP/UDP load balancing can be used for HTTP(S) applications without providing HTTP-aware routing.

| Service | Scope | Mechanism / Traffic |
| --- | --- | --- |
| Azure Front Door | Global | HTTP(S) reverse proxy, acceleration, caching, and Layer-7 routing. |
| Traffic Manager | Global | DNS-based endpoint selection; application traffic goes directly to the selected endpoint. |
| Application Gateway | Regional | HTTP(S) proxy with Layer-7 routing; also supports TCP/TLS proxy configurations. |
| Azure Load Balancer | Regional | Layer-4 TCP/UDP distribution; public or internal frontends. |
| Cross-region Load Balancer | Global | Public Layer-4 distribution across regional load balancers. |

DNS caching affects how quickly Traffic Manager changes reach clients. Front Door and Application Gateway can make routing decisions at the HTTP layer; Load Balancer does not inspect URLs.

See the [load-balancing comparison](https://learn.microsoft.com/en-us/azure/architecture/guide/technology-choices/load-balancing-overview) and [Application Gateway TCP/TLS proxy documentation](https://learn.microsoft.com/en-us/azure/application-gateway/tcp-tls-proxy-overview).

## Connection Options

| Option | Purpose |
| --- | --- |
| [ExpressRoute](https://learn.microsoft.com/en-us/azure/expressroute/expressroute-introduction) | Private connectivity from an on-premises network through a connectivity provider to Microsoft cloud services. |
| [VPN Gateway](https://learn.microsoft.com/en-us/azure/vpn-gateway/vpn-gateway-about-vpngateways) | Encrypted IPsec site-to-site or point-to-site connectivity, commonly over the public internet. |
| [Private Link](https://learn.microsoft.com/en-us/azure/private-link/private-link-service-overview) | Access a supported service through a private endpoint in a virtual network; it is not an on-premises connectivity circuit. |

Private endpoints require DNS resolution to their private IP addresses from the client network. Creating one does not automatically disable the service's public endpoint.
