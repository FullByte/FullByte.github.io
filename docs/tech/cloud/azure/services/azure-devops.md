---
date: 2023-12-22
modified: 2025-07-28
description: Publish and download Azure Artifacts Universal Packages and remove a provisioned project's wiki repository with explicit confirmation.
tags:
- Tech
- Cloud
---

# DevOps

## Artifacts

Universal Packages upload/download a directory of files with a package name and version. Use Azure DevOps **Services**, an existing project-scoped feed, and the Azure CLI DevOps extension:

```ps1
az extension add --name azure-devops --upgrade
az login
```

For a Microsoft Entra account, the extension can use `az login`. Alternatively, run `az devops login --organization https://dev.azure.com/YOUR_ORG` and enter a PAT at its prompt. Feed Readers can download; publishing requires the Feed Publisher (Contributor) role or higher.

Place the files to publish in `.\package`. Download into a different directory:

```ps1
$devopsorg = "yourorg"
$devopsproject = "project"
$feedname = "feed-name"
$packagename = "package-name"

az artifacts universal publish --organization "https://dev.azure.com/$devopsorg" --project "$devopsproject" --scope project --feed "$feedname" --name "$packagename" --version "0.0.1" --description "Test" --path .\package

az artifacts universal download --organization "https://dev.azure.com/$devopsorg" --project "$devopsproject" --scope project --feed "$feedname" --name "$packagename" --version "0.0.1" --path .\download
```

Package names must be lowercase. Published versions are immutable; increment the version instead of trying to overwrite `0.0.1`. For an organization-scoped feed, use `--scope organization` and omit `--project`.

## Wiki

This script deletes the backing Git repository of a **provisioned project wiki**, including its wiki content and history. It is not the operation for unpublishing a code wiki.

It uses only PowerShell and REST, so a separate Azure CLI login/default organization cannot accidentally select the project. The PAT needs **Project and Team (Read)**, **Wiki (Read)**, and **Code (Read, write, & manage)** scopes, and its user must have the repository's **Delete repository** permission.

Save as `Remove-ProjectWiki.ps1`. `-WhatIf` resolves and displays the target without deleting it; running without `-WhatIf` asks for confirmation.

```ps1
[CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
param(
    [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]
    $OrganizationName,

    [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]
    $ProjectName,

    [Parameter(Mandatory)][ValidateNotNull()][securestring]
    $AzureDevOpsPAT
)

$ErrorActionPreference = 'Stop'
if ($AzureDevOpsPAT.Length -eq 0) {
    throw 'The PAT must not be empty.'
}

$credential = [System.Net.NetworkCredential]::new('', $AzureDevOpsPAT)
$headers = @{
    Authorization = 'Basic ' + [Convert]::ToBase64String(
        [Text.Encoding]::UTF8.GetBytes(":$($credential.Password)")
    )
}
$organizationUrl = "https://dev.azure.com/$([uri]::EscapeDataString($OrganizationName))"
$projectNameEncoded = [uri]::EscapeDataString($ProjectName)
$project = Invoke-RestMethod -Uri "$organizationUrl/_apis/projects/${projectNameEncoded}?api-version=7.1" -Headers $headers -Method Get -ErrorAction Stop
$projectId = [guid]$project.id
if ($projectId -eq [guid]::Empty) {
    throw 'The project response did not contain a valid project ID.'
}

$wikiResponse = Invoke-RestMethod -Uri "$organizationUrl/$projectId/_apis/wiki/wikis?api-version=7.1" -Headers $headers -Method Get -ErrorAction Stop
$projectWikis = @($wikiResponse.value | Where-Object type -eq 'projectWiki')
if ($projectWikis.Count -ne 1) {
    throw "Expected one provisioned project wiki; found $($projectWikis.Count)."
}
$wiki = $projectWikis[0]
$repositoryId = [guid]$wiki.repositoryId
if ($repositoryId -eq [guid]::Empty) {
    throw 'The wiki response did not contain a valid repository ID.'
}
$wiki | Select-Object name,type,repositoryId

if ($PSCmdlet.ShouldProcess(
    "project '$ProjectName', wiki '$($wiki.name)', repository $repositoryId",
    'Delete provisioned wiki repository'
)) {
    Invoke-RestMethod -Uri "$organizationUrl/$projectId/_apis/git/repositories/${repositoryId}?api-version=7.1" -Headers $headers -Method Delete -ErrorAction Stop
    Write-Host 'Wiki repository successfully deleted.'
}
```

```ps1
$pat = Read-Host 'Azure DevOps PAT' -AsSecureString
.\Remove-ProjectWiki.ps1 -OrganizationName yourorg -ProjectName "Your Project" -AzureDevOpsPAT $pat -WhatIf
```

References:

- [Universal Packages](https://learn.microsoft.com/en-us/azure/devops/artifacts/quickstarts/universal-packages)
- [Delete a project wiki](https://learn.microsoft.com/en-us/azure/devops/project/wiki/provisioned-vs-published-wiki#delete-project-wiki)

## Dashboard

### Queries

Show tasks assigned to me across projects using `Assigned To = @Me` and **Query across projects**:

![OpenTasksAssigned](_AzureDevOpsOpenTasksAssinged.webp)

The screenshot excludes state `Done`. Adjust that filter for your process's completed states; for example, Agile tasks use `Closed`.

Show work items from my recent mentions across projects using `ID In @RecentMentions`:

![OpenTasksMentioned](_AzureDevOpsOpenTasksMentioned.webp)

This second query selects **any work item type**, not just tasks. `@RecentMentions` represents recent mentions, not the complete history of mentions.
