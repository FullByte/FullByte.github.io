---
date: 2023-12-22
modified: 2023-12-22
description: Open remote ARM JSON templates in the Azure portal, visualize dependencies, and distinguish App Service websites from Kudu endpoints.
tags:
- Tech
- Cloud
---

# Azure Portal

## Info

| What          | Where                       |
|---------------|-----------------------------|
| Official Page | <https://portal.azure.com/> |

## Azure Helper

### Azure JSON Template deployment via Link

Append a **URL-encoded raw ARM JSON template URL** to `https://portal.azure.com/#create/Microsoft.Template/uri/`. A GitHub page displaying the file is not the raw template URL.

```ps1
$templateUrl = "https://raw.githubusercontent.com/Azure/azure-quickstart-templates/master/quickstarts/microsoft.network/vnet-two-subnets/azuredeploy.json"
$encodedUrl = [uri]::EscapeDataString($templateUrl)
$deploymentUrl = "https://portal.azure.com/#create/Microsoft.Template/uri/$encodedUrl"
$deploymentUrl
```

[Open the two-subnet VNet template](https://portal.azure.com/#create/Microsoft.Template/uri/https%3A%2F%2Fraw.githubusercontent.com%2FAzure%2Fazure-quickstart-templates%2Fmaster%2Fquickstarts%2Fmicrosoft.network%2Fvnet-two-subnets%2Fazuredeploy.json).

The link opens the deployment form; it does not create resources until you review the parameters and submit the deployment. This route supports remote ARM **JSON**, not remote `.bicep` source files.

### ARM File visualization

ARMViz is a separate template dependency visualizer. Its historical URL uses `http://armviz.io/#/?load=` followed by the encoded template URL:

[Visualize the two-subnet template](http://armviz.io/#/?load=https%3A%2F%2Fraw.githubusercontent.com%2FAzure%2Fazure-quickstart-templates%2Fmaster%2Fquickstarts%2Fmicrosoft.network%2Fvnet-two-subnets%2Fazuredeploy.json).

Visualization is not deployment or validation. You can also inspect the JSON in the portal's **Deploy a custom template > Build your own template in the editor** workflow.

### Azure Service Links (Placeholder)

| Endpoint | Purpose |
| --- | --- |
| `https://yourwebsite.azurewebsites.net` | App Service website |
| `https://yourwebsite.scm.azurewebsites.net` | Kudu/SCM deployment and diagnostic site; requires authorized access |

These are public-Azure App Service hostname patterns, not URLs for every Azure hosting service.

Reference: [Deploy to Azure button](https://learn.microsoft.com/en-us/azure/azure-resource-manager/templates/deploy-to-azure-button).
