---
date: 2023-12-22
modified: 2024-08-08
description: Compare AWS, Azure, and Google Cloud services by workload and find provider-specific notes.
tags:
- Tech
- Cloud
---

# Cloud Overview

## Service Comparison

These are examples grouped by workload, not exact one-to-one equivalents. Features, pricing, and regional availability differ between providers.

| Category | AWS | Azure | Google Cloud |
| --- | --- | --- | --- |
| Identity and Access Management | IAM, IAM Identity Center, IAM roles | Microsoft Entra ID, Azure RBAC, managed identities | IAM, service accounts, Cloud Identity |
| Compute | EC2, Lambda, Elastic Beanstalk, Lightsail | Virtual Machines, Functions, App Service, Batch | Compute Engine, Cloud Run functions, App Engine |
| Storage | S3 (including Glacier storage classes), EBS, EFS | Blob Storage (including archive tier), Managed Disks, Azure Files | Cloud Storage (including Archive class), Persistent Disk, Filestore |
| Databases | RDS, Aurora, DynamoDB | Azure SQL Database, Azure Cosmos DB, Azure Database for MySQL/PostgreSQL Flexible Server | Cloud SQL, Bigtable, Firestore |
| AI and Machine Learning | SageMaker AI, Rekognition, Comprehend, Polly | Azure Machine Learning, Foundry Tools | Gemini Enterprise Agent Platform, Cloud Vision API, Cloud Natural Language API, Dialogflow |
| DevOps and Monitoring | CodePipeline, CloudWatch, CodeDeploy | Azure DevOps, Azure Monitor, Azure Automation | Cloud Build, Cloud Monitoring, Cloud Logging, Cloud Scheduler |
| Security | Shield, WAF, GuardDuty | Microsoft Defender for Cloud, Azure DDoS Protection, Microsoft Sentinel | Cloud Armor, Security Command Center, Google Security Operations |
| Analytics and Big Data | EMR, Athena, Kinesis, QuickSight | Azure Synapse Analytics, HDInsight, Power BI | BigQuery, Dataflow, Dataproc, Looker |
| Management and Governance | Organizations, Config, Control Tower, CloudTrail | Azure Policy, Cost Management, management groups, deployment stacks | Resource Manager, Cloud Asset Inventory, Cloud Billing, Organization Policy |
| Containers | ECS, EKS, Fargate, App Runner | AKS, Container Instances, Service Fabric, Container Apps | GKE, Cloud Run, Artifact Registry |
| Content Delivery and Networking | CloudFront, Route 53, Global Accelerator, Direct Connect | Front Door, Azure DNS, Traffic Manager, ExpressRoute | Cloud CDN, Cloud DNS, Cloud Interconnect, Cloud Service Mesh |
| Developer Tools | CodeCommit, CodeBuild, CodePipeline | Azure Repos, Azure Pipelines, DevTest Labs | Cloud Build, Cloud Code, Developer Connect |
| IoT | IoT Core, IoT Greengrass, IoT Device Defender | IoT Hub, IoT Edge, Digital Twins, Azure Sphere | Pub/Sub and partner IoT platforms |
| Migration and Transfer | Application Migration Service, DataSync, Database Migration Service | Azure Migrate, Site Recovery, Data Box, Database Migration Service | Migrate to Virtual Machines, Transfer Appliance, Database Migration Service |
| Hybrid and Multi-cloud | Outposts, Local Zones, Wavelength | Azure Arc, Azure Stack Hub, Azure Local, Azure VMware Solution | Google Distributed Cloud, GKE Enterprise, Bare Metal Solution |
| Communication Services | Chime SDK, Connect, SNS | Communication Services, Notification Hubs | Firebase Cloud Messaging, Pub/Sub |
| Blockchain | Managed Blockchain | Partner solutions; Azure Blockchain Service has retired | Blockchain Node Engine, public blockchain datasets in BigQuery |
| Game Development | GameLift Servers, GameLift Streams | PlayFab | Agones on GKE |

## Names and Lifecycle Changes

Older material uses names such as **Azure AD** (Microsoft Entra ID), **Azure Security Center** (Microsoft Defender for Cloud), **Azure Sentinel** (Microsoft Sentinel), and **Cognitive Services / Azure AI services** (Foundry Tools).

- [Azure Blueprints](https://learn.microsoft.com/en-us/azure/governance/blueprints/blueprint-retirement) is in phased retirement, with final retirement on **January 31, 2027**. Deployment stacks and template specs are the recommended replacements.
- [Google Cloud Deployment Manager](https://cloud.google.com/deployment-manager/docs/deprecations) has been unsupported since **April 1, 2026**; its scheduled shutdown is **June 30, 2027**. Infrastructure Manager uses Terraform instead.
- [Amazon Chime](https://docs.aws.amazon.com/chime/latest/ag/what-is-chime.html) ended support on **February 20, 2026**. This does not apply to the Chime SDK.

## Further Notes

Provider-specific pages: [AWS](aws/index.md), [Azure](azure/index.md), and [Google Cloud](gcp/index.md).

Related topics: [Infrastructure as Code](basics/iac.md) and [Cloud Carbon Footprint](basics/carbon-cloud.md).
