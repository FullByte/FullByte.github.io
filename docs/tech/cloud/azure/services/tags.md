---
date: 2023-12-22
modified: 2023-12-22
description: Replace complete tag sets or merge selected tags on matching Azure resources.
tags:
- Tech
- Cloud
---

# Tags

## Select resources

Sign in and select a subscription as described in [Azure PowerShell](../scripts/az-powershell.md). These examples select storage accounts, a resource type that supports tags, in one resource group:

```ps1
$resourceList = Get-AzResource -ResourceGroupName "exampleRG" -ResourceType "Microsoft.Storage/storageAccounts" -ErrorAction Stop
```

Change the group/type to select the resources you intend to update. Not every Azure resource type supports tags. The following operations are alternatives, not a sequence to run together.

## Replace the entire tag set

Set exactly `key1=value1` and `key2=value2`, removing any other existing tags. `Replace` replaces the whole tag set; it does not rename `key1` to `key2`.

```ps1
$replacedTags = @{"key1"="value1"; "key2"="value2"}
foreach ($item in $resourceList) {
    Update-AzTag -ResourceId $item.ResourceId -Tag $replacedTags -Operation Replace -ErrorAction Stop
}
```

## Update one tag on matching resources

For resources whose **key1 tag has value1**, add or update `key3=value3` while preserving unrelated tags. Checking keys and values separately can accidentally match a value belonging to a different key.

```ps1
$updatedTags = @{"key3"="value3"}
foreach ($item in $resourceList) {
    $tags = $item.Tags
    if ($null -ne $tags -and $tags.ContainsKey("key1") -and $tags["key1"] -eq "value1") {
        Update-AzTag -ResourceId $item.ResourceId -Tag $updatedTags -Operation Merge -ErrorAction Stop
    }
}
```

## Merge multiple tags

On the same matching resources, add or update `key2` and `key3` without deleting other tags:

```ps1
$mergedTags = @{"key2"="value2"; "key3"="value3"}
foreach ($item in $resourceList) {
    $tags = $item.Tags
    if ($null -ne $tags -and $tags.ContainsKey("key1") -and $tags["key1"] -eq "value1") {
        Update-AzTag -ResourceId $item.ResourceId -Tag $mergedTags -Operation Merge -ErrorAction Stop
    }
}
```

`Merge` overwrites the values of supplied keys but leaves other keys intact. `Delete` selectively removes supplied tag names or name/value pairs.

Resource group and subscription tags are not inherited automatically; use an [inheritance policy](../design/policies.md) for that behavior.

Reference: <https://learn.microsoft.com/en-us/powershell/module/az.resources/update-aztag>
