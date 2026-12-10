---
date: 2023-12-22
modified: 2023-12-22
description: Terraform setup, Azure authentication, and the init, plan, apply, and state workflow.
tags:
- Tech
- Cloud
---

# Terraform

Docs for Azure: <https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs>

## Azure setup

For local development, authenticate with Azure CLI and select a subscription. Creating a service principal is not required for this flow.

```ps1
az login
az account set --subscription "SUBSCRIPTION_ID"
$env:ARM_SUBSCRIPTION_ID = az account show --query id --output tsv
```

AzureRM 4.0 and later require an explicit subscription ID, supplied through `ARM_SUBSCRIPTION_ID` or the provider's `subscription_id` property. Selecting a subscription with `az account set` alone is not enough.

Create `main.tf`; `outputs.tf` and `variables.tf` are optional ways to organize the same configuration. This example targets AzureRM 5.x:

```hcl
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }
}

provider "azurerm" {
  features {}
}
```

Add resource declarations to this file before planning a deployment. `terraform init` downloads the providers and records selected versions in `.terraform.lock.hcl`; keep the lock file with the configuration.

### Service principal alternative

To create a service principal with Contributor access to the selected subscription:

```ps1
az ad sp create-for-rbac --name "terraform-example" --role Contributor --scopes "/subscriptions/$env:ARM_SUBSCRIPTION_ID"
```

For client-secret authentication, use the returned `appId`, `password`, and `tenant` as `ARM_CLIENT_ID`, `ARM_CLIENT_SECRET`, and `ARM_TENANT_ID`, together with `ARM_SUBSCRIPTION_ID`. Noninteractive runs can instead use [OIDC federation or managed identity](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs#authenticating-to-azure).

## Terraform basic commands

Run these commands from the directory containing the configuration:

```sh
terraform init
terraform fmt
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

`terraform fmt` rewrites formatting; `terraform fmt -check` checks it without changing files. `validate` checks configuration consistency, while `plan` also evaluates the proposed changes against state and Azure. Applying `tfplan` uses the saved plan rather than creating a new one.

Inspect state:

```sh
terraform show
terraform state list
```

Remove the resources managed by this configuration's state:

```sh
terraform destroy
```
