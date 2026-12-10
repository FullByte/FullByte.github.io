---
date: 2023-12-22
modified: 2023-12-22
description: Azure public-cloud endpoint metadata, OAuth resource identifiers, DNS suffixes, and legacy service addresses.
tags:
- Tech
- Cloud
---

# Service Endpoints

These values describe the **AzureCloud** environment. Azure Government and Azure operated by 21Vianet use different endpoints and suffixes.

Inspect the CLI's environment metadata without querying a subscription:

``` sh
az cloud show --name AzureCloud --query "{Endpoints:endpoints,Suffixes:suffixes}" -o json
```

An **endpoint** is an API or portal address. An **OAuth resource identifier** identifies the service for which a token is requested; it is not necessarily the URL used for API calls. A **DNS suffix** forms part of an instance-specific hostname.

## Endpoints and Resource Identifiers

| CLI field | Value | Meaning |
| --- | --- | --- |
| `activeDirectory` | `https://login.microsoftonline.com` | Microsoft Entra authority; authentication URLs also specify a tenant and protocol path. |
| `resourceManager` | `https://management.azure.com/` | Azure Resource Manager REST endpoint. |
| `activeDirectoryResourceId` | `https://management.core.windows.net/` | OAuth resource identifier in CLI metadata, distinct from the ARM REST endpoint. |
| `microsoftGraphResourceId` | `https://graph.microsoft.com/` | Microsoft Graph resource identifier; API requests add paths such as `/v1.0/`. |
| `batchResourceId` | `https://batch.core.windows.net/` | Azure Batch OAuth resource identifier, not an account's REST hostname. |
| `ossrdbmsResourceId` | `https://ossrdbms-aad.database.windows.net` | Resource identifier for Entra authentication to supported open-source database services. |
| `attestationResourceId` | `https://attest.azure.net` | Microsoft Azure Attestation resource identifier. |
| `synapseAnalyticsResourceId` | `https://dev.azuresynapse.net` | Azure Synapse data-plane resource identifier. |
| `appInsightsResourceId` | `https://api.applicationinsights.io` | Application Insights API resource identifier. |
| `logAnalyticsResourceId` | `https://api.loganalytics.io` | Log Analytics API resource identifier in CLI metadata. |
| `appInsightsTelemetryChannelResourceId` | `https://dc.applicationinsights.azure.com/v2/track` | Global Application Insights ingestion address; connection strings can specify a regional ingestion endpoint. |
| `portal` | `https://portal.azure.com` | Azure portal. |

## DNS Suffixes

| CLI field | Suffix | Service |
| --- | --- | --- |
| `acrLoginServerEndpoint` | `.azurecr.io` | Container Registry login server. |
| `keyvaultDns` | `.vault.azure.net` | Key Vault. |
| `mhsmDns` | `.managedhsm.azure.net` | Managed HSM. |
| `mysqlServerEndpoint` | `.mysql.database.azure.com` | Azure Database for MySQL. |
| `postgresqlServerEndpoint` | `.postgres.database.azure.com` | Azure Database for PostgreSQL. |
| `sqlServerHostname` | `.database.windows.net` | Azure SQL server hostname. |
| `storageEndpoint` | `core.windows.net` | Standard Storage endpoints, for example `<account>.blob.core.windows.net`. |
| `storageSyncEndpoint` | `afs.azure.net` | Azure File Sync. |
| `synapseAnalyticsEndpoint` | `.dev.azuresynapse.net` | Synapse workspace development endpoint. |
| `attestationEndpoint` | `.attest.azure.net` | Attestation provider hostname. |

## Legacy Values

The CLI still contains metadata for retired services. These entries identify older configurations, not current service recommendations.

| Legacy service / field | Value | Context |
| --- | --- | --- |
| Azure AD Graph (`activeDirectoryGraphResourceId`) | `https://graph.windows.net/` | Retired; use Microsoft Graph. |
| Data Lake Storage Gen1 (`activeDirectoryDataLakeResourceId`) | `https://datalake.azure.net/` | Retired service's OAuth resource identifier. |
| Data Lake Storage Gen1 filesystem | `azuredatalakestore.net` | Legacy DNS suffix; Gen2 uses Storage endpoints such as `<account>.dfs.core.windows.net`. |
| Data Lake Analytics catalog/jobs | `azuredatalakeanalytics.net` | Retired service's DNS suffix. |
| Azure Database for MariaDB | `.mariadb.database.azure.com` | Retired service's DNS suffix. |
| Azure Media Services | `https://rest.media.azure.net` | Retired service's resource identifier. |
| Classic service management (`management`) | `https://management.core.windows.net/` | Legacy service-management endpoint, not the ARM REST root. |
| Classic SQL management (`sqlManagement`) | `https://management.core.windows.net:8443/` | Legacy SQL management endpoint. |
| Gallery (`gallery`) | `https://gallery.azure.com/` | Legacy gallery metadata, not the modern ARM Compute Gallery API. |

Sources: [Azure CLI environment definitions](https://github.com/Azure/azure-cli/blob/dev/src/azure-cli-core/azure/cli/core/cloud.py), [Azure AD Graph migration](https://learn.microsoft.com/en-us/graph/migrate-azure-ad-graph-overview), and [Azure cloud configuration](https://learn.microsoft.com/en-us/cli/azure/cloud).
