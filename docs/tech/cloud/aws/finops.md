---
date: 2023-12-22
modified: 2023-12-22
description: Track AWS spending, detect anomalies, and reduce waste without losing sight of workload requirements.
tags:
- Tech
- Cloud
---

# FinOps

FinOps connects cloud usage and cost to the value a workload delivers. In AWS, start by making spending visible, then distinguish unused resources from capacity that the application actually needs.

![AWS Costs](_AWS-costs.webp)

## Visibility and Alerts

| Tool | Use |
| --- | --- |
| [Cost Explorer](https://docs.aws.amazon.com/cost-management/latest/userguide/ce-what-is.html) | Break down costs by service, account, region, and activated cost-allocation tags. |
| [AWS Budgets](https://docs.aws.amazon.com/cost-management/latest/userguide/budgets-managing-costs.html) | Track actual or forecasted costs, usage, and commitment coverage; send notifications or trigger configured actions. |
| [Cost Anomaly Detection](https://docs.aws.amazon.com/cost-management/latest/userguide/manage-ad.html) | Identify unusual spending patterns rather than only checking a fixed threshold. |

Ordinary cost budgets notify or run configured actions; they do not impose a general hard spending cap. Billing data and notifications can lag behind usage.

## Reduce Waste

Look for idle compute, unattached EBS volumes, obsolete snapshots, and unused load balancers. Stopping an EC2 instance stops its instance-compute charges, but retained EBS storage and other attached resources can still incur charges.

For predictable usage, compare Savings Plans or Reserved Instances against the measured baseline. Spot capacity suits workloads that can handle interruption; a lower unit price does not automatically mean a lower total workload cost.
