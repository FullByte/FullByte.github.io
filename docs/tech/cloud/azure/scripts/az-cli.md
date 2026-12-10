---
date: 2023-12-22
modified: 2023-12-22
description: Azure CLI authentication, subscription context, JSON queries, and image discovery.
tags:
- Tech
- Cloud
---

# Azure CLI

Reference: <https://learn.microsoft.com/en-us/cli/azure/>

The `sh` examples use Bash, including its variable assignment and command substitution syntax.

## Login

Use device code to sign in to a specific tenant:

``` sh
az login --tenant "TENANT_ID" --use-device-code
```

Select the subscription used by subsequent Azure CLI commands:

``` sh
az account set --subscription "subscription-id"
```

Store the current subscription ID in a Bash variable:

``` sh
subscriptionId="$(az account show --query id -o tsv)"
```

Azure CLI and Azure PowerShell maintain separate contexts; `az account set` does not change `Get-AzContext`.

## Who am I?

Sign in and inspect the current context:

``` sh
az login
az account show --output table
az ad signed-in-user show
az group list --output table
```

`az ad signed-in-user show` applies to user authentication, not service principal or managed identity logins. The `user` object in `az account show` identifies the current authentication type.

To list tenants, use the experimental `account` extension:

```sh
az extension add --name account
az account tenant list
```

To sign out, run `az logout`.

## JQ

Use jq to filter for only the results you want.

Example:

``` sh
az account list -o json | jq -r '.[].tenantId' | sort -u
```

This returns unique tenant IDs from the subscription list, not every tenant the user can access. Without jq, use `az account list --query "[].tenantId" -o tsv | sort -u`.

## Useful Information

### Marketplace images

Discover publishers, offers, and SKUs available in a region. `UbuntuServer` is a legacy Canonical offer; use the offers command to discover newer Ubuntu offers.

``` sh
az vm image list-publishers --location westus
az vm image list-offers --location westus --publisher Canonical
az vm image list-skus --location westus --publisher Canonical --offer UbuntuServer
```

### Azure Compute Gallery

Look up an existing gallery image definition:

```sh
imageId=$(az sig image-definition show --resource-group images --gallery-name imagegallery --gallery-image-definition ubuntu_standard --query id --output tsv)
```

Create separate Linux and Windows definitions in an existing gallery:

```sh
az sig image-definition create -g images -r imagegallery --gallery-image-definition ubuntu_standard --publisher Me --offer Ubuntu --sku 24.04 --os-type Linux --hyper-v-generation V2
az sig image-definition create -g images -r imagegallery --gallery-image-definition windows_standard --publisher Me --offer Windows --sku mysku --os-type Windows --hyper-v-generation V2
```

The `images` resource group and `imagegallery` gallery must already exist. A definition describes an image; it does not publish an image version. Its OS type and Hyper-V generation must match the source used when creating a version.
