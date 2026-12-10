---
date: 2023-12-22
modified: 2023-12-22
description: Bicep is a domain-specific language (DSL) that uses declarative syntax to deploy Azure resources.
tags:
- Tech
- Cloud
---

# Bicep

Bicep is a domain-specific language (DSL) that uses declarative syntax to deploy Azure resources.

- Docs: <https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/overview>
- Source: <https://github.com/Azure/bicep>
- Install the standalone CLI: `choco install -y bicep`
- Install the Azure CLI-managed compiler: `az bicep install`

The standalone `bicep` executable and the compiler managed by `az bicep` are separate installations.

## Links

- Azure Landing Zones Bicep modules: <https://github.com/Azure/ALZ-Bicep>
- Current landing-zone implementation guidance: [Landing Zone](../design/landing-zone.md)
- Azure Verified Modules: <https://azure.github.io/Azure-Verified-Modules/>

## From ARM to Bicep

You can export the template for a resource group, and then pass it directly to the decompile command. The following example shows how to decompile an exported template.

```ps1
Export-AzResourceGroup -ResourceGroupName "rg-your_resource_group_name" -Path .\my-arm-file.json
```

Convert the exported ARM template to `my-arm-file.bicep`:

```ps1
az bicep decompile --file .\my-arm-file.json
```

An export is not a complete reconstruction of the original source: some resource types or properties cannot be exported, and secrets are not included. Review the generated parameters and resource declarations, then compile the Bicep file to check it:

```ps1
az bicep build --file .\my-arm-file.bicep
```

Reference: <https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/decompile>

## Resource Naming

Keep naming conventions simple and follow each resource type's [name length, character, and uniqueness rules](https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/resource-name-rules).

For example, combine a prefix with a deterministic suffix and limit the result to 14 characters:

```bicep
param namePrefix string = 'vm-'
var resourceName = take(toLower('${namePrefix}${uniqueString(resourceGroup().id)}'), 14)
output generatedName string = resourceName
```

`uniqueString()` produces a deterministic hash, not a random value or a guarantee of global uniqueness. Truncation reduces the suffix available to distinguish resources; 14 characters is only this example's limit.

## Examples

### Data Lake Storage Gen2

The `az storage fs` commands manage Data Lake Storage Gen2 file systems and paths, not Azure Files shares. They require a storage account with hierarchical namespace enabled.

Save this template as `main.bicep`. Its default account name has a deterministic suffix; custom names must be globally unique and contain 3-24 lowercase letters or digits.

```bicep
@minLength(3)
@maxLength(24)
param storageName string = 'st${uniqueString(resourceGroup().id)}'

resource storage 'Microsoft.Storage/storageAccounts@2025-06-01' = {
  name: storageName
  location: resourceGroup().location
  kind: 'StorageV2'
  sku: {
    name: 'Standard_LRS'
  }
  properties: {
    isHnsEnabled: true
    supportsHttpsTrafficOnly: true
    minimumTlsVersion: 'TLS1_2'
    allowBlobPublicAccess: false
  }
}

output storageAccountName string = storage.name
```

Create a resource group, deploy, and use the deployed account's name consistently:

```ps1
az group create --name exampleRG --location westeurope
az deployment group create --resource-group exampleRG --name storage-example --template-file .\main.bicep
$storageName = az deployment group show --resource-group exampleRG --name storage-example --query properties.outputs.storageAccountName.value -o tsv
```

The signed-in identity needs data-plane access, such as **Storage Blob Data Contributor**, for the following `--auth-mode login` operations. Management-plane Contributor access alone does not grant this.

```ps1
az storage fs create -n my-file-system --account-name $storageName --auth-mode login
az storage fs directory create -n my-directory -f my-file-system --account-name $storageName --auth-mode login
az storage fs file upload -s "C:\myFolder\upload.txt" -p my-directory/upload.txt -f my-file-system --account-name $storageName --auth-mode login
az storage fs file download -p my-directory/upload.txt -f my-file-system -d "C:\myFolder\download.txt" --account-name $storageName --auth-mode login
```

The upload source and download destination directory must exist on the machine running Azure CLI. For Azure Files shares, use `az storage share-rm` instead.
