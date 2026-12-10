---
date: 2023-12-22
modified: 2023-12-22
description: Inherit up to nine resource-group tags without changing existing resource values, using an Azure Policy initiative.
tags:
- Tech
- Cloud
---

# Policies

## Add Multiple Tags to Resources if Missing

Use an **initiative** containing nine references to the built-in [Inherit a tag from the resource group if missing](https://github.com/Azure/azure-policy/blob/master/built-in-policies/policyDefinitions/Tags/InheritTag_Add_Modify.json) policy.

Each reference checks its own tag: the resource must be missing it, and the parent resource group's value must be non-empty. Existing resource values, including different values, remain unchanged.

A single `anyOf` rule followed by nine unconditional `add` operations does not provide that behavior: one missing tag activates every operation. Also, `modify` operation conditions cannot call `field()` or `resourceGroup()`, so they cannot supply the missing per-tag checks.

### Define the Initiative

Save this full REST request body as `inherit-nine-rg-tags.json`. It is an initiative definition, not a policy-rule fragment to paste into the custom policy rule editor.

``` json
{
  "properties": {
    "displayName": "Inherit nine resource group tags if missing",
    "policyType": "Custom",
    "description": "Inherits up to nine non-empty resource group tags only when each resource tag is missing. Existing values are preserved.",
    "metadata": {
      "category": "Tags"
    },
    "parameters": {
      "tagName1": {
        "type": "String",
        "metadata": {
          "displayName": "First Tag Name",
          "description": "Name of the tag, such as 'environment'"
        }
      },
      "tagName2": {
        "type": "String",
        "metadata": {
          "displayName": "Second Tag Name",
          "description": "Name of the tag, such as 'environment'"
        }
      },
      "tagName3": {
        "type": "String",
        "metadata": {
          "displayName": "Third Tag Name",
          "description": "Name of the tag, such as 'environment'"
        }
      },
      "tagName4": {
        "type": "String",
        "metadata": {
          "displayName": "Fourth Tag Name",
          "description": "Name of the tag, such as 'environment'"
        }
      },
      "tagName5": {
        "type": "String",
        "metadata": {
          "displayName": "Fifth Tag Name",
          "description": "Name of the tag, such as 'environment'"
        }
      },
      "tagName6": {
        "type": "String",
        "metadata": {
          "displayName": "Sixth Tag Name",
          "description": "Name of the tag, such as 'environment'"
        }
      },
      "tagName7": {
        "type": "String",
        "metadata": {
          "displayName": "Seventh Tag Name",
          "description": "Name of the tag, such as 'environment'"
        }
      },
      "tagName8": {
        "type": "String",
        "metadata": {
          "displayName": "Eighth Tag Name",
          "description": "Name of the tag, such as 'environment'"
        }
      },
      "tagName9": {
        "type": "String",
        "metadata": {
          "displayName": "Ninth Tag Name",
          "description": "Name of the tag, such as 'environment'"
        }
      }
    },
    "policyDefinitions": [
      {
        "policyDefinitionReferenceId": "inheritTag1",
        "policyDefinitionId": "/providers/Microsoft.Authorization/policyDefinitions/ea3f2387-9b95-492a-a190-fcdc54f7b070",
        "parameters": {
          "tagName": { "value": "[parameters('tagName1')]" }
        }
      },
      {
        "policyDefinitionReferenceId": "inheritTag2",
        "policyDefinitionId": "/providers/Microsoft.Authorization/policyDefinitions/ea3f2387-9b95-492a-a190-fcdc54f7b070",
        "parameters": {
          "tagName": { "value": "[parameters('tagName2')]" }
        }
      },
      {
        "policyDefinitionReferenceId": "inheritTag3",
        "policyDefinitionId": "/providers/Microsoft.Authorization/policyDefinitions/ea3f2387-9b95-492a-a190-fcdc54f7b070",
        "parameters": {
          "tagName": { "value": "[parameters('tagName3')]" }
        }
      },
      {
        "policyDefinitionReferenceId": "inheritTag4",
        "policyDefinitionId": "/providers/Microsoft.Authorization/policyDefinitions/ea3f2387-9b95-492a-a190-fcdc54f7b070",
        "parameters": {
          "tagName": { "value": "[parameters('tagName4')]" }
        }
      },
      {
        "policyDefinitionReferenceId": "inheritTag5",
        "policyDefinitionId": "/providers/Microsoft.Authorization/policyDefinitions/ea3f2387-9b95-492a-a190-fcdc54f7b070",
        "parameters": {
          "tagName": { "value": "[parameters('tagName5')]" }
        }
      },
      {
        "policyDefinitionReferenceId": "inheritTag6",
        "policyDefinitionId": "/providers/Microsoft.Authorization/policyDefinitions/ea3f2387-9b95-492a-a190-fcdc54f7b070",
        "parameters": {
          "tagName": { "value": "[parameters('tagName6')]" }
        }
      },
      {
        "policyDefinitionReferenceId": "inheritTag7",
        "policyDefinitionId": "/providers/Microsoft.Authorization/policyDefinitions/ea3f2387-9b95-492a-a190-fcdc54f7b070",
        "parameters": {
          "tagName": { "value": "[parameters('tagName7')]" }
        }
      },
      {
        "policyDefinitionReferenceId": "inheritTag8",
        "policyDefinitionId": "/providers/Microsoft.Authorization/policyDefinitions/ea3f2387-9b95-492a-a190-fcdc54f7b070",
        "parameters": {
          "tagName": { "value": "[parameters('tagName8')]" }
        }
      },
      {
        "policyDefinitionReferenceId": "inheritTag9",
        "policyDefinitionId": "/providers/Microsoft.Authorization/policyDefinitions/ea3f2387-9b95-492a-a190-fcdc54f7b070",
        "parameters": {
          "tagName": { "value": "[parameters('tagName9')]" }
        }
      }
    ]
  }
}
```

After signing in with Azure CLI, replace `SUBSCRIPTION_ID` with the definition's subscription and submit the payload:

``` ps1
az rest --method put --url "https://management.azure.com/subscriptions/SUBSCRIPTION_ID/providers/Microsoft.Authorization/policySetDefinitions/inherit-nine-rg-tags?api-version=2023-04-01" --body '@inherit-nine-rg-tags.json'
```

This creates the definition only. To use fewer than nine tags, remove the unused parameters and their corresponding policy references.

### Assign and Remediate

In **Azure Policy > Definitions**, select the initiative and assign it to the subscription or a narrower resource-group scope. Supply the tag names on the **Parameters** tab.

In the assignment's **Remediation** settings, select a system-assigned managed identity and its location, or select an existing user-assigned identity. This built-in declares the **Contributor** role in `roleDefinitionIds`; creating the initiative alone does not grant that role. Portal assignment can grant the required permissions when the caller is authorized to do so.

For existing resources, create remediation tasks for the relevant policy references (`inheritTag1` through `inheritTag9`). Review their results and the resource tags after completion. Each remediation task for an initiative targets a particular policy definition reference.

The built-in uses `Indexed` mode for taggable resources; it does not add tags to the parent resource groups themselves.

Sources: [initiative structure](https://learn.microsoft.com/en-us/azure/governance/policy/concepts/initiative-definition-structure), [modify behavior](https://learn.microsoft.com/en-us/azure/governance/policy/concepts/effect-modify), and [remediation](https://learn.microsoft.com/en-us/azure/governance/policy/how-to/remediate-resources).
