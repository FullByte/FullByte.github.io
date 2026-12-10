---
date: 2023-12-22
modified: 2023-12-22
description: Run a croc relay locally, import its image into Azure Container Registry, and deploy it to Azure Container Instances.
tags:
- Tech
- Cloud
---

# Container

## Run a croc relay locally

The [croc](https://github.com/schollz/croc) image is hosted on Docker Hub. The following **Bash** example runs a relay locally and exposes the same five TCP ports used by the Azure deployment below:

```sh
export CROC_PASS='YOURPASSWORD'
docker run -d --name croc-relay -p 9009-9013:9009-9013 \
  -e CROC_PASS -e CROC_RELAY_PORTS=9009,9010,9011,9012,9013 schollz/croc:latest
croc --pass "$CROC_PASS" --relay "localhost:9009" send file.txt
```

The receiver must use the same relay and password. `latest` is mutable; use a matching release tag when you need a repeatable image version.

## Prepare Azure resources

Run the Azure examples in the **same Bash session**. They require resource creation permissions and permission to assign a role on the registry. Change the subscription, registry name, DNS label, and relay password; registry names must be globally unique lowercase alphanumeric names.

```sh
set -euo pipefail
az login
az account set --subscription YOUR_SUBSCRIPTION_ID

rg=croc-rg
location=westeurope
registry=youruniqueacrname
dnsLabel=youruniquecrocrelay
export CROC_PASS='YOURPASSWORD'

az group create --name "$rg" --location "$location"
az acr create --resource-group "$rg" --name "$registry" --sku Basic \
  --admin-enabled false --role-assignment-mode rbac

registryId=$(az acr show --name "$registry" --query id --output tsv)
loginServer=$(az acr show --name "$registry" --query loginServer --output tsv)
```

## Import the image

Import the Docker Hub image without a local Docker engine:

```sh
az acr import --name "$registry" --source docker.io/schollz/croc:latest --image croc:latest
az acr repository list --name "$registry" --output table
```

Alternatively, use local Docker to pull, tag, and push it. Run this **instead of** the import command:

```sh
az acr login --name "$registry"
docker pull schollz/croc:latest
docker tag schollz/croc:latest "$loginServer/croc:latest"
docker push "$loginServer/croc:latest"
```

## Deploy Azure Container Instances

Give a user-assigned managed identity permission to pull from the registry. This registry uses RBAC-only permissions, for which `AcrPull` is the appropriate role.

```sh
az identity create --resource-group "$rg" --name croc-pull
identityId=$(az identity show --resource-group "$rg" --name croc-pull --query id --output tsv)
principalId=$(az identity show --resource-group "$rg" --name croc-pull --query principalId --output tsv)
az role assignment create --assignee-object-id "$principalId" \
  --assignee-principal-type ServicePrincipal --scope "$registryId" --role AcrPull
```

Allow the role assignment to propagate before the first image pull. Create the container group:

```sh
az container create --resource-group "$rg" --name croc-relay --location "$location" \
  --image "$loginServer/croc:latest" --os-type Linux --cpu 1 --memory 1 \
  --assign-identity "$identityId" --acr-identity "$identityId" \
  --ip-address Public --ports 9009 9010 9011 9012 9013 --dns-name-label "$dnsLabel" \
  --restart-policy Always \
  --environment-variables CROC_RELAY_PORTS=9009,9010,9011,9012,9013 \
  --secure-environment-variables "CROC_PASS=$CROC_PASS"
```

`az container create` provisions the Azure container group. A local `docker run` does not deploy anything to Azure. The registry admin account is not needed for this setup.

Inspect the state and logs, then retrieve the actual assigned hostname rather than constructing it:

```sh
az container show --resource-group "$rg" --name croc-relay --query instanceView.state --output tsv
az container logs --resource-group "$rg" --name croc-relay
fqdn=$(az container show --resource-group "$rg" --name croc-relay --query ipAddress.fqdn --output tsv)
croc --pass "$CROC_PASS" --relay "$fqdn:9009" send geohashing.png
```

## Custom DNS

My original setup used a CNAME named `croc` under `service.0xfab1.net`, pointing to `xfab1.westeurope.azurecontainer.io`, so I could use `croc.service.0xfab1.net`. That target is a historical example; point your CNAME to the hostname returned for your own container group.

```sh
croc --pass "$CROC_PASS" --relay "croc.service.0xfab1.net:9009" send geohashing.png
```

Sources:

- <https://learn.microsoft.com/en-us/azure/container-registry/container-registry-get-started-azure-cli>
- <https://learn.microsoft.com/en-us/azure/container-registry/container-registry-import-images>
- <https://learn.microsoft.com/en-us/azure/container-instances/using-azure-container-registry-mi>
