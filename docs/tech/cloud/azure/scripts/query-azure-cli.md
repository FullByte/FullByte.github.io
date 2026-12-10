---
date: 2023-12-22
modified: 2023-12-22
description: Query VM SSH public keys with JMESPath and subscription metadata with Azure Resource Graph.
tags:
- Tech
- Cloud
---

# Query Azure CLI

Docs: <https://learn.microsoft.com/en-us/cli/azure/query-azure-cli>

`--query` uses JMESPath to filter a command's JSON result. Azure Resource Graph's `-q` uses Kusto Query Language (KQL); these are different query languages.

## Query VM

Get the SSH public keys recorded in a Linux VM's deployment configuration:

```ps1
az vm show -g resourcegroup -n LinuxVM --query osProfile.linuxConfiguration.ssh.publicKeys -o json
```

Example output:

```json
[
  {
    "keyData": "ssh-rsa AAAAB3NzaC1yc2EAAAAD...a8EufjquNi1p9 fab1@fab1",
    "path": "/home/fab1/.ssh/authorized_keys"
  }
]
```

Get only the first key's `keyData`:

```ps1
az vm show -g resourcegroup -n LinuxVM --query 'osProfile.linuxConfiguration.ssh.publicKeys[0].keyData' -o json
```

```json
"ssh-rsa AAAAB3NzaC1yc2EAAAAD...a8EufjquNi1p9 fab1@fab1"
```

Use `-o tsv` instead of JSON to get the raw key without JSON quotes. To return all recorded keys:

```ps1
az vm show -g resourcegroup -n LinuxVM --query 'osProfile.linuxConfiguration.ssh.publicKeys[].keyData' -o tsv
```

These queries return provisioning metadata, not private keys or the current contents of the guest's `authorized_keys` file. A VM can have no recorded SSH public keys.

## Query Resource Graph

Install the Resource Graph extension:

```ps1
az extension add --name resource-graph
```

Get accessible subscriptions and their `quotaId` metadata, excluding disabled subscriptions:

```ps1
az graph query -q "ResourceContainers | where type =~ 'microsoft.resources/subscriptions' | where tostring(properties.state) !~ 'Disabled' | project subscriptionId, name, quotaId = tostring(properties.subscriptionPolicies.quotaId) | order by subscriptionId asc" --first 1000
```

`quotaId` describes the subscription's offer/quota category, not its remaining VM or other service capacity. Missing metadata produces an empty string.

By default, the query covers accessible subscriptions; use `--subscriptions SUBSCRIPTION_ID` to restrict it. `--first` accepts at most 1,000 results per page. If the response contains a skip token, pass it with `--skip-token` to retrieve the next page.

Reference: <https://learn.microsoft.com/en-us/cli/azure/graph>
