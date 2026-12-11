---
date: 2023-12-22
modified: 2026-12-11
description: Transfer files with croc using a private relay, distinguish relay passwords from transfer codes, and configure Docker or Azure hosting.
tags:
- Tech
- Tools
---

# Croc

| What          | Where                                     |
|---------------|-------------------------------------------|
| Source        | <https://github.com/schollz/croc>         |
| Official Page | <https://getcroc.com/> ([original explanation](https://schollz.com/tinker/croc6/)) |
| Windows       | `choco install croc`                      |
| Ubuntu        | Download a matching release `.deb`, then `sudo apt install ./croc_VERSION-1_ARCH.deb`; see [upstream installation options](https://github.com/schollz/croc#install). |

`croc` transfers files/folders with end-to-end encryption using a **transfer code**. `--pass`/`CROC_PASS` is the shared **relay password**, not that per-transfer code. Share generated codes only with the intended recipient over a trusted channel.

The examples below use **PowerShell** and an existing private relay. In a fresh session, prompt for its password rather than putting it into shell history:

``` ps1
$RelayPassword = Read-Host "Relay password" -AsSecureString
if ($RelayPassword.Length -eq 0) { throw "Relay password must not be empty." }
$env:CROC_PASS = [System.Net.NetworkCredential]::new("relay", $RelayPassword).Password
croc --relay "localhost:9009" send file.txt
```

`localhost` means the relay is on the same machine, not an arbitrary remote server. Environment variables must contain the plaintext value for the child process and are not hidden from privileged local/container administrators. Avoid logging them or using `--remember` to save secrets unintentionally.

## Docker

A local-only relay (Docker must already be installed/running). This uses the password from the preceding setup:

``` ps1
docker run -d --name croc-relay -p 127.0.0.1:9009-9013:9009-9013 -e CROC_PASS schollz/croc:latest
```

The default relay uses **TCP ports 9009–9013**. For other computers, bind to an appropriate private/VPN interface and permit all configured relay ports. Do not accidentally expose a local relay to every network interface. Pin a verified image tag/digest for reproducible production use; `latest` is mutable.

Azure Container Instances example (**creates billable, publicly reachable infrastructure**). It assumes an existing `rg-croc`, a selected/authenticated Azure subscription, an available region/quota, and the relay password set above. Replace the DNS label with one available to you:

``` ps1
az container create --resource-group rg-croc --name croc --image schollz/croc:latest --os-type Linux --sku Standard --restart-policy Always --location westeurope --cpu 1 --memory 1 --ports 9009 9010 9011 9012 9013 --secure-environment-variables "CROC_PASS=$env:CROC_PASS" --ip-address Public --dns-name-label croc-your-unique-suffix
```

Use [secure environment values](https://learn.microsoft.com/en-us/azure/container-instances/container-instances-environment-variables#secure-values) rather than ordinary environment values in the ACI resource. They hide the value from normal resource output, **not from local process-argument inspection or administrators inside the container**. Do not enable CLI debug logging with secrets. Obtain the endpoint with `az container show --resource-group rg-croc --name croc --query ipAddress.fqdn --output tsv`.

## Usage

Example how to use croc when running an own instance:

``` ps1
croc --relay "croc.service.0xfab1.net:9009" send file-or-folder.name
```

Replace this example hostname with your relay's address. The recipient must use the **same relay and relay password**; run `croc --relay "your-relay.example.com:9009"` and enter the received transfer code at the prompt. This avoids putting the code directly in process arguments. Receiving a file does not establish that its contents are safe.

When finished with these examples, clear the session's password variables:

``` ps1
Remove-Item Env:CROC_PASS
Remove-Variable RelayPassword
```
