---
date: 2025-01-21
modified: 2025-01-21
description: Use VS Code, GitHub Copilot for Azure, and Azure MCP tools to explore and manage Azure resources.
tags:
- Tech
- Cloud
---

# VS Code

The combination of [GitHub Copilot](https://github.com/features/copilot), [VS Code](https://code.visualstudio.com/), and [GitHub Copilot for Azure](https://marketplace.visualstudio.com/items?itemName=ms-azuretools.vscode-azure-github-copilot) lets you explore Azure services, inspect resources, diagnose issues, and work with the Azure Developer CLI (`azd`) from your editor.

Current setup uses Copilot Chat's **Agent** mode and Azure tools. Older examples use the `@azure` chat participant; it is not required for the current agent-mode workflow.

## Setup

1. Install VS Code and GitHub Copilot, then sign in with a GitHub account that has Copilot access.
2. Install **GitHub Copilot for Azure**. It includes the [Azure MCP Server extension](https://marketplace.visualstudio.com/items?itemName=ms-azuretools.vscode-azure-mcp-server).
3. Sign in to Azure and select the subscription you intend to inspect:

    ```sh
    az login
    az account list --output table
    az account set --subscription "SUBSCRIPTION_ID"
    az account show --output table
    ```

4. Open Copilot Chat, select **Agent**, and check that the Azure tools are enabled in the tools picker.

Azure MCP can discover credentials from local Azure development tools. Actual resource access depends on the signed-in identity's permissions and the available tools; general service explanations do not require live resource access.

## Use cases

Here are some possible use cases:

- Understanding Azure services like AI, compute, containers, databases, and security.
- Comparing services (e.g., Azure Container Apps vs. Azure Kubernetes Service).
- Fetching information on resources (e.g., URLs of web apps).
- Summarizing resource usage and answering resource-specific queries.
- Diagnosing problems with Azure services like API Management, Kubernetes, or Redis.
- Summarizing logs for applications in services like Azure Container Apps.
- Estimating and reviewing historical Azure costs.
- Identifying the most expensive resources in a subscription.
- Searching and deploying application templates.
- Receiving step-by-step deployment guidance.

## Example prompts

```text
Which tenant and subscription am I working with?
List the resource groups in this subscription.
Compare Azure Container Apps and Azure Kubernetes Service for this application.
Explain the latest errors in this application's logs.
Generate a Bicep template for this application's Azure resources.
```

Cost and log analysis need access to the corresponding billing and monitoring data. Tool actions can request execution approval in VS Code.

References:

- [Get started with GitHub Copilot for Azure](https://learn.microsoft.com/en-us/azure/developer/github-copilot-azure/get-started)
- [Use Azure MCP Server in VS Code](https://learn.microsoft.com/en-us/azure/developer/azure-mcp-server/get-started/tools/visual-studio-code)
