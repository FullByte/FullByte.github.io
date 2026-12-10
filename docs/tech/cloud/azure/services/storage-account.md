---
date: 2023-12-22
modified: 2023-12-22
description: Read and upload Azure Block Blobs through the REST API using SAS authentication.
tags:
- Tech
- Cloud
---

# Storage Account

## REST API

More details on the REST API:

- SAS tokens: <https://learn.microsoft.com/en-us/azure/storage/common/storage-sas-overview>
- Shared Key authentication (different from SAS): <https://learn.microsoft.com/en-us/rest/api/storageservices/authorize-with-shared-key>
- Get Blob: <https://learn.microsoft.com/en-us/rest/api/storageservices/get-blob>
- Put Blob: <https://learn.microsoft.com/en-us/rest/api/storageservices/put-blob>
- Set Blob Properties: <https://learn.microsoft.com/en-us/rest/api/storageservices/set-blob-properties>
- REST API authentication: <https://learn.microsoft.com/en-us/azure/storage/common/storage-rest-api-auth>

These examples use the public Azure Blob endpoint. The container must already exist, and the SAS must cover the target blob and operation: read (`r`) for GET, create (`c`) or write (`w`) for a new blob, and write (`w`) to overwrite an existing blob. `Put Blob` replaces the content of an existing block blob with the same name.

### PowerShell

Upload a local file as a Block Blob using SAS authentication. The helper accepts a SAS query string with or without its leading `?` and URL-encodes the file name without re-encoding the SAS signature.

```ps1
function UploadToBLOB {
    param(
        [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$file,
        [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$storage,
        [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$container,
        [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$sastoken
    )
    $item = Get-Item -LiteralPath $file -ErrorAction Stop
    if ($item.PSIsContainer) {
        throw 'The upload source must be a file.'
    }
    $filename = [uri]::EscapeDataString($item.Name)
    $sasQuery = $sastoken.TrimStart('?')
    if ([string]::IsNullOrWhiteSpace($sasQuery)) {
        throw 'The SAS query string is empty.'
    }
    $uri = "https://$storage.blob.core.windows.net/$container/${filename}?$sasQuery"

    $headers = @{
        'x-ms-blob-type' = 'BlockBlob'
        'x-ms-version' = '2023-11-03'
    }

    Invoke-RestMethod -Uri $uri -Method Put -Headers $headers -InFile $item.FullName -ContentType 'application/octet-stream' -ErrorAction Stop
}

UploadToBLOB "D:\file\path\file.txt" "mystorageaccount" "my-container" "sv=...&sp=cw&sig=..."
```

### Postman

#### GET

Read an individual blob with Postman using a SAS-authenticated GET request. Listing a container's blobs is a different operation, using `?restype=container&comp=list` and SAS list permission (`l`).

Create a SAS token for the Azure storage account you want to use:

![generate-SAS-token](_sas-generate-SAS-token.webp)

Use this SAS token in the postman GET request and postman will automatically show you the parameters of the SAS token:

![postman-GET-SAS-token-parameters](_sas-postman-GET-SAS-token-parameters.webp)

I modified the GET request a little bit to use [environment variables](https://learning.postman.com/docs/sending-requests/variables/) for storage account name, container name and file name:

``` txt
https://{{accountName}}.blob.core.windows.net/{{containerName}}/{{fileName}}?sv=...
```

If you have a file available at `{{containerName}}`/`{{fileName}}` you should get a `200` response with the file content e.g.:

![postman-GET-result](_sas-postman-GET-result.webp)

#### PUT

Create or overwrite a Block Blob with **PUT**, not POST. The historical screenshot already shows PUT; the image filenames retain their original `POST` names.

![_postman-POST-header-data](_sas-postman-POST-header-data.webp)

The values I used:

| KEY                   | VALUE                     |
|-----------------------|---------------------------|
| x-ms-blob-type        | BlockBlob                 |
| x-ms-version          | 2019-12-12                |
| Content-Type          | text/plain; charset=UTF-8 |
| x-ms-meta-metadatakey | metadatavalue             |

`x-ms-resource-type: file` is not required for Blob upload. The `2019-12-12` API version shown in the screenshots is an older supported request version.

I put some [example log data](https://www.ibm.com/docs/en/zos/2.1.0?topic=problems-example-log-file) in the body as raw input:

![postman-POST-raw-body-content](_sas-postman-POST-raw-body-content.webp)

Running PUT returns `201 Created` on success:

![postman-POST-result-header](_sas-postman-POST-result-header.webp)

Viewing this file in Azure confirms the upload was successful. Here you can also see the optional header key `x-ms-meta-metadatakey` with value `metadatavalue` is set.

![_azure-container-log-file](_sas-azure-container-log-file-overview.webp)

We can also view the file content and see it matches what we added in the PUT request body:

![_azure-container-log-file](_sas-azure-container-log-file-content.webp)
