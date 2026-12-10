---
date: 2023-12-22
modified: 2023-12-28
description: How Cloud Storage Requester Pays assigns access charges to a requester's billing project.
tags:
- Tech
- Cloud
---

# Google Cloud Platform

![OldManYellsAtCloud](_OldManYellsAtCloud.svg)

## Requester Pays

TIL: Cloud Storage offers **Requester Pays**. A requester supplies a billing project, which pays the applicable request/data-processing and network-access charges. The bucket owner's project still pays for storing the objects, including any early-deletion charges.

The requester needs permission to access the objects and `serviceusage.services.use` on an active billing project in good standing; **Service Usage Consumer** includes that permission. Supplying a billing project does not grant access to otherwise restricted data.

For example, download an object while specifying the project to bill:

```sh
gcloud storage cp gs://BUCKET_NAME/OBJECT_NAME ./downloaded-object --billing-project=BILLING_PROJECT_ID
```

Most requests without a billing project fail with `400 UserProjectMissing`. An exception is a requester with `resourcemanager.projects.createBillingAssignment` on the bucket's project: access charges can be billed to that project instead.

Sources: [Requester Pays](https://cloud.google.com/storage/docs/requester-pays) and [usage instructions](https://cloud.google.com/storage/docs/using-requester-pays).
