---
date: 2023-12-22
modified: 2025-01-27
description: Deploy Azure Static Web Apps with Terraform and Azure Pipelines, and distinguish sign-in routes from authentication callbacks.
tags:
- Tech
- Cloud
---

# Static Website

This page uses **Azure Static Web Apps**, not the static website feature of an Azure Storage account. Resource provisioning and publishing the website content are separate steps.

## Create resources with Terraform

Use the provider/authentication setup from [Terraform](../scripts/terraform.md), then add:

```hcl
resource "azurerm_resource_group" "site" {
  name     = "swa-example-rg"
  location = "West Europe"
}

resource "azurerm_static_web_app" "site" {
  name                = "swa-example"
  resource_group_name = azurerm_resource_group.site.name
  location            = azurerm_resource_group.site.location
  sku_tier            = "Free"
  sku_size            = "Free"

  lifecycle {
    ignore_changes = [repository_branch, repository_url]
  }
}

output "hostname" {
  value = azurerm_static_web_app.site.default_host_name
}
```

Run `terraform init`, `terraform plan`, and `terraform apply`. Retrieve the generated hostname with `terraform output -raw hostname`. The lifecycle rule keeps Terraform from undoing repository metadata associated by token-based pipeline deployments.

An app registration and enterprise application are **not required** for the preconfigured Microsoft Entra ID or GitHub sign-in providers. Custom identity-provider registration is a separate, optional setup.

## Publish with Azure Pipelines

1. Create an Azure DevOps repository containing the website under `app`, including `app\index.html`.
2. Add `app\staticwebapp.config.json` if you need routing or authorization rules.
3. Get the Static Web App's deployment token from its Azure portal resource and store it as the secret pipeline variable `SWA_DEPLOYMENT_TOKEN`.
4. Save the following as `azure-pipelines.yml` and create a pipeline that uses it:

```yaml
trigger:
  - main

pool:
  vmImage: ubuntu-latest

steps:
  - checkout: self
  - task: AzureStaticWebApp@0
    inputs:
      app_location: app
      api_location: ''
      output_location: ''
      skip_app_build: true
      skip_api_build: true
      azure_static_web_apps_api_token: $(SWA_DEPLOYMENT_TOKEN)
```

This deploys already-prepared HTML files without an Oryx build. The task runs on Linux agents. For a framework-based app, build it first and point `app_location` to the output directory, or enable the task's build and configure `output_location`.

## Authentication and routes

For example, protect pages under `/private/` with this `staticwebapp.config.json`:

```json
{
  "routes": [
    {
      "route": "/private/*",
      "allowedRoles": ["authenticated"]
    }
  ]
}
```

The preconfigured Entra ID provider allows any Microsoft account to sign in; `authenticated` does not restrict users to your tenant.

Use these routes to initiate authentication, replacing `SITE_HOST` with the deployed hostname:

| Action | URL |
| --- | --- |
| Entra ID sign-in | `https://SITE_HOST/.auth/login/aad` |
| GitHub sign-in | `https://SITE_HOST/.auth/login/github` |
| Sign-out | `https://SITE_HOST/.auth/logout` |
| Sign-out and return to the homepage | `https://SITE_HOST/.auth/logout?post_logout_redirect_uri=/` |
| Current user details | `https://SITE_HOST/.auth/me` |

### Custom Entra ID registration

Custom authentication requires the **Standard** plan: set both `sku_tier` and `sku_size` to `Standard`. Register the application in Entra ID and configure its web redirect URI. If provisioning with Terraform, the app registration and its service principal (enterprise application) are separate resources.

Merge this `auth` section into the configuration to use a tenant-specific registration:

```json
{
  "auth": {
    "identityProviders": {
      "azureActiveDirectory": {
        "registration": {
          "openIdIssuer": "https://login.microsoftonline.com/TENANT_ID/v2.0",
          "clientIdSettingName": "AZURE_CLIENT_ID",
          "clientSecretSettingName": "AZURE_CLIENT_SECRET"
        }
      }
    }
  }
}
```

Set `AZURE_CLIENT_ID` and `AZURE_CLIENT_SECRET` in the Static Web App's application settings. The configuration contains setting **names**, not the secret itself. Custom registrations disable the preconfigured providers.

The provider callback URLs are different from the links that initiate sign-in/sign-out:

| Callback | URL pattern | Entra ID example |
| --- | --- | --- |
| Sign-in | `https://SITE_HOST/.auth/login/PROVIDER_NAME_IN_CONFIG/callback` | `https://SITE_HOST/.auth/login/aad/callback` |
| Sign-out | `https://SITE_HOST/.auth/logout/PROVIDER_NAME_IN_CONFIG/callback` | `https://SITE_HOST/.auth/logout/aad/callback` |

Static Web Apps handles these callback endpoints; you do not create pages for them.

## Optional API and monitoring

For an Azure Functions API, add the API source directory, configure `api_location`, and set `skip_api_build: false` to build it (or supply already-built API artifacts). Application Insights is optional monitoring, not a requirement for publishing a static-only site.

References:

- [Azure Pipelines deployment task](https://learn.microsoft.com/en-us/azure/devops/pipelines/tasks/reference/azure-static-web-app-v0)
- [Authentication and authorization](https://learn.microsoft.com/en-us/azure/static-web-apps/authentication-authorization)
- [Custom authentication](https://learn.microsoft.com/en-us/azure/static-web-apps/authentication-custom)
