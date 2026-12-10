---
date: 2023-12-22
modified: 2023-12-22
description: Azure landing zones establish shared platform controls and environments for workloads across subscriptions.
tags:
- Tech
- Cloud
---

# Landing Zone

An [Azure landing zone](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/ready/landing-zone/) is an architecture for governing, securing, and scaling an Azure environment. It is more than a virtual network or resource group.

| Component | Purpose | Typical owner |
| --- | --- | --- |
| Platform landing zone | Shared identity, connectivity, management, security, and governance capabilities. | Platform team |
| Workload landing zones | Environments where workload teams deploy resources within the platform's guardrails. Older guidance also calls these application landing zones. | Workload teams |

A workload landing zone can include development, test, and production environments, each using one or more subscriptions.

## Design Areas

The [design areas](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/ready/landing-zone/design-areas) cover billing and tenant setup, identity and access, resource organization, networking, security, management, governance, and platform automation/DevOps.

Decide these boundaries before selecting deployment templates. Management groups and subscriptions organize resources and inherited controls; network topology determines how workloads reach shared services and each other.

## Implementation

The [platform landing zone IaC accelerator](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/ready/landing-zone/implementation-options) uses **Bicep or Terraform with Azure Verified Modules** and supports GitHub or Azure DevOps pipelines. The modules can also be used independently. A portal accelerator provides a visual alternative.

The [Enterprise-Scale repository](https://github.com/Azure/Enterprise-Scale) contains reference implementations and related guidance.

## Related Architecture Guidance

- [Architecture guides](https://learn.microsoft.com/en-us/azure/architecture/guide/)
- [Azure Architecture Center](https://learn.microsoft.com/en-us/azure/architecture/)
- [Data architecture guide](https://learn.microsoft.com/en-us/azure/architecture/data-guide/)
- [CAF and WAF](caf-waf.md)