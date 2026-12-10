---
date: 2023-12-22
modified: 2023-12-22
description: Azure PowerShell authentication, configuration, resource helpers, and disk encryption examples.
tags:
- Tech
- Cloud
---

# Azure PowerShell

| What          | Where |
|---------------|-------|
| Documentation | <https://learn.microsoft.com/en-us/powershell/azure/> |
| Source        | <https://github.com/Azure/azure-powershell> |
| Releases      | <https://github.com/Azure/azure-powershell/releases> |
| Install       | `Install-Module -Name Az -Repository PSGallery -Scope CurrentUser` |

Use the **Az** modules; AzureRM was deprecated on February 29, 2024. PowerShell 7 is the cross-platform host; Cloud Shell already includes Azure PowerShell.

## Login

If on Linux, start PowerShell in bash with `pwsh`.

Sign in to Azure:

``` ps1
Connect-AzAccount
Get-AzContext
```

Use device code to login:

``` ps1
Connect-AzAccount -Tenant "TENANT_ID" -UseDeviceAuthentication
```

Select and verify a subscription:

```ps1
Set-AzContext -SubscriptionId "SUBSCRIPTION_ID"
Get-AzContext
```

Azure CLI and Azure PowerShell maintain separate contexts.

## Configuration

Set the default subscription for future sign-ins. This does not switch the current context; use `Set-AzContext` for that.

```ps1
Update-AzConfig -DefaultSubscriptionForLogin "SUBSCRIPTION_ID"
```

Disable the survey message, keep breaking-change messages, disable region recommendations, and disable Az telemetry:

```ps1
Update-AzConfig -DisplaySurveyMessage $false
Update-AzConfig -DisplayBreakingChangeWarning $true
Update-AzConfig -DisplayRegionIdentified $false
Update-AzConfig -EnableDataCollection $false
```

On Windows, disable Web Account Manager (WAM) for interactive authentication if you want the alternative sign-in flow. This setting is not relevant to Linux Cloud Shell.

```ps1
Update-AzConfig -EnableLoginByWam $false
```

Export settings:

```ps1
Export-AzConfig -Path (Join-Path $HOME 'AzConfig.json')
```

An example export after applying the settings above:

```json
{
    "Az": {
        "EnableDataCollection": false,
        "DisplaySurveyMessage": false,
        "DisplayBreakingChangeWarning": true,
        "DisplayRegionIdentified": false,
        "EnableLoginByWam": false,
        "DefaultSubscriptionForLogin": "SUBSCRIPTION_ID"
    }
}
```

Import saved settings:

```ps1
Import-AzConfig -Path (Join-Path $HOME 'AzConfig.json')
```

## Useful Information

### Managed images

Retrieve an existing managed image. Azure Compute Gallery images use the separate `Get-AzGalleryImageDefinition` and `Get-AzGalleryImageVersion` cmdlets.

``` ps1
Get-AzImage -ResourceGroupName 'ResourceGroup01' -ImageName 'Image01'
```

## Helpers

Resolve a tenant ID from its short `onmicrosoft.com` name or full tenant domain using public OpenID Connect metadata:

```ps1
$tenantName = (Read-Host 'Enter a tenant short name or domain').Trim()
if ([string]::IsNullOrWhiteSpace($tenantName)) {
    throw 'Enter a tenant name or domain.'
}
$tenantDomain = if ($tenantName.Contains('.')) { $tenantName } else { "$tenantName.onmicrosoft.com" }
$tenantPath = [uri]::EscapeDataString($tenantDomain)
$metadata = Invoke-RestMethod -Uri "https://login.microsoftonline.com/$tenantPath/v2.0/.well-known/openid-configuration" -ErrorAction Stop
$tenantId = [guid](([uri]$metadata.issuer).AbsolutePath.Trim('/').Split('/')[0])
$tenantId
```

You can't rename a resource group, but you can [move supported resources](https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/move-resource-group-and-subscription) into another existing resource group. The source group itself is not moved or renamed.

```ps1
$resourceIds = (Get-AzResource -ResourceGroupName "sourceResourceGroupName" -ErrorAction Stop).ResourceId
if (-not $resourceIds) {
    throw 'The source resource group contains no resources.'
}
Move-AzResource -DestinationResourceGroupName "destResourceGroupName" -ResourceId $resourceIds
```

Passing the IDs together allows dependent resources to be submitted in the same move operation.

Use `Out-GridView` on a Windows desktop to select a storage account. This GUI is not available in browser-based Linux Cloud Shell.

```ps1
$storageAccount = Get-AzStorageAccount | Out-GridView -Title "Select storage account" -OutputMode Single
if ($null -eq $storageAccount) {
    throw 'No storage account selected.'
}
$storageAccountName = $storageAccount.StorageAccountName
```

### Resource Providers

List registered resource providers:

Source: <https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/resource-providers-and-types>

``` ps1
Get-AzResourceProvider -ListAvailable | Where-Object { $_.RegistrationState -eq "Registered" } | Select-Object ProviderNamespace, RegistrationState
```

To register a specific resource provider run the following PowerShell command:

``` ps1
Register-AzResourceProvider -ProviderNamespace Microsoft.Compute
```

## Snippets

### Public IPs without IP configurations

Check resource associations rather than the displayed IP address. An attached dynamic IP can show `Not Assigned`, while an unattached static IP can already have an address.

This lists candidates without an `IpConfiguration` reference; NAT Gateway associations and other references are not covered, so it is not proof that an IP is unused.

``` ps1
foreach ($subscription in (Get-AzSubscription -ErrorAction Stop | Where-Object { $_.State -eq "Enabled" })) {
    Set-AzContext -SubscriptionId $subscription.Id -TenantId $subscription.TenantId -ErrorAction Stop | Out-Null
    Get-AzPublicIpAddress -ErrorAction Stop |
        Where-Object { $null -eq $_.IpConfiguration } |
        Select-Object @{Name="SubscriptionId"; Expression={$subscription.Id}}, ResourceGroupName, Name, IpAddress, PublicIpAllocationMethod, PublicIpAddressVersion |
        Format-Table
}
```

The subscription loops on this page leave the last selected subscription as the current context.

### Virtual Machine

#### Legacy Azure Disk Encryption (ADE)

ADE encrypts guest volumes using BitLocker on Windows or dm-crypt on Linux. It is scheduled to retire on **September 15, 2028**; use [encryption at host](https://learn.microsoft.com/en-us/azure/virtual-machines/disk-encryption) for new deployments.

The following legacy example assumes an existing VM, an ADE-enabled key vault in the VM's region and tenant, and an RSA key-encryption key in that vault. Pass the **VM's** resource group separately; it need not be the vault's resource group.

```ps1
function EncryptVM {
    param(
        [Parameter(Mandatory)][string]$KeyVault,
        [Parameter(Mandatory)][string]$KeyName,
        [Parameter(Mandatory)][string]$VM,
        [Parameter(Mandatory)][string]$VMResourceGroup
    )
    $kv = Get-AzKeyVault -VaultName $KeyVault -ErrorAction Stop
    $key = Get-AzKeyVaultKey -Name $KeyName -VaultName $KeyVault -ErrorAction Stop
    Set-AzVMDiskEncryptionExtension -ResourceGroupName $VMResourceGroup -DiskEncryptionKeyVaultId $kv.ResourceId -DiskEncryptionKeyVaultUrl $kv.VaultUri -VMName $VM -KeyEncryptionKeyVaultId $kv.ResourceId -KeyEncryptionKeyUrl $key.Id -SkipVmBackup -VolumeType "All" -ErrorAction Stop
}
```

`-SkipVmBackup` skips the extension's backup prerequisite check; the command does not create a backup.

References:

- [ADE scenarios](https://learn.microsoft.com/en-us/azure/virtual-machines/windows/disk-encryption-windows)
- [Key Vault prerequisites](https://learn.microsoft.com/en-us/azure/virtual-machines/windows/disk-encryption-key-vault)

#### Check ADE encryption status

The following script is based on the documentation on [verifying ADE status](https://learn.microsoft.com/en-us/azure/virtual-machines/linux/how-to-verify-encryption-status). This reports ADE guest-volume encryption, not all Azure disk encryption: managed disks have server-side encryption at rest even without ADE.

``` ps1
foreach ($subscription in (Get-AzSubscription -ErrorAction Stop | Where-Object { $_.State -eq "Enabled" } | Select-Object -ExpandProperty Id)) {
    Set-AzContext -SubscriptionId $subscription -ErrorAction Stop | Out-Null
    foreach ($resourcegroup in (Get-AzResourceGroup -ErrorAction Stop | Where-Object { $_.ProvisioningState -eq "succeeded" } | Select-Object -ExpandProperty ResourceGroupName)) {
        foreach ($vm in (Get-AzVM -ResourceGroupName $resourcegroup -ErrorAction Stop | Select-Object -ExpandProperty Name)) {
            Write-Host("# Status on " + $vm + " in RG " + $resourcegroup)
            Get-AzVMDiskEncryptionStatus -ResourceGroupName $resourcegroup -VMName $vm -ErrorAction Stop
        }
    }
}
```

Alternative table output, retrieving ADE status only once per VM:

``` ps1
foreach ($subscription in (Get-AzSubscription -ErrorAction Stop | Where-Object { $_.State -eq "Enabled" } | Select-Object -ExpandProperty Id)) {
    Set-AzContext -SubscriptionId $subscription -ErrorAction Stop | Out-Null
    Get-AzVM -ErrorAction Stop | ForEach-Object {
        $status = Get-AzVMDiskEncryptionStatus -ResourceGroupName $_.ResourceGroupName -VMName $_.Name -ErrorAction Stop
        [pscustomobject]@{
            SubscriptionId = $subscription
            ResourceGroupName = $_.ResourceGroupName
            MachineName = $_.Name
            OsVolumeEncrypted = $status.OsVolumeEncrypted
            DataVolumesEncrypted = $status.DataVolumesEncrypted
        }
    } | Format-Table
}
```
