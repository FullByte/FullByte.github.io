---
date: 2025-01-27
modified: 2025-01-27
description: Common development and operations practices, including DevOps, GitOps, and model operations.
tags:
- Tech
- Tools
---

# Dev Tools

## DevOps

| OPs       | Description                                                                                                                                                                                                                     |
|-----------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| DevOps    | Collaboration, shared ownership, automation, and feedback across development and operations to deliver software reliably. |
| MLOps     | Manages the machine-learning lifecycle: data/model versioning, training, validation, deployment, and production monitoring. |
| DataOps   | Applies collaboration, automation, testing, and observability to data pipelines and data quality. |
| AIOps     | Uses AI/ML to assist IT operations, for example by correlating events, detecting anomalies, and supporting incident response. |
| ModelOps  | Governs and operates models in production, including lifecycle controls, monitoring, and compliance; overlaps with MLOps. |
| NoOps     | A goal of reducing manual infrastructure work through automation and managed services, not eliminating operational responsibility. |
| DevSecOps | Integrates security responsibilities and controls throughout development and operations, not just a final security check. |
| GitOps    | Manages declarative, versioned desired state through automated pull and continuous reconciliation; more than running CI from Git. |
| ITOps     | Operates IT services and infrastructure, including availability, incident response, capacity, and change management. |
| CloudOps  | Applies operational practices to cloud infrastructure and services, including reliability, security, scaling, and cost control. |
| CIOps     | An informal/context-dependent term, sometimes contrasting CI-driven, push-based deployments with GitOps reconciliation. Define it when using it. |

These are overlapping practices, not mutually exclusive roles or products. CloudOps is not the opposite of ITOps, and cloud workloads are not necessarily stateless. See the [OpenGitOps principles](https://opengitops.dev/) for the specific meaning of GitOps.
