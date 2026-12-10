---
date: 2023-12-22
modified: 2023-12-22
description: Use CAF for Azure adoption and organizational foundations, and WAF to assess individual workloads.
tags:
- Tech
- Cloud
---

# CAF and WAF

The **Cloud Adoption Framework (CAF)** guides organizational adoption of Azure. The **Well-Architected Framework (WAF)** evaluates the design and operation of an individual workload.

CAF's current foundation covers **Strategy, Planning, Architecture (Ready), Governance, Security, and Management**. Adoption scenarios such as migration and modernization build on that foundation. The checklist below is a practical outline, not a mandatory sequence of numbered stages.

## Cloud Adoption Framework Steps

### Strategy

Define business justification and measurable outcomes:

1. Motivations → Why move? (migration, innovation)
2. Success Measurements → Savings/New markets/Revenue/...
3. Business Justification → ROI → Business Case (Motivations + Measurements = Business Justification) → MS Helpers: Azure TCO calc, Azure Pricing Calc, Azure Cost Management
4. First project:

   - Business criteria: a dedicated owner, clear value, and a manageable scope.
   - Technical criteria: understood dependencies and a realistic migration or implementation path.

An existing, low-dependency application can make a useful first migration. Innovation projects can instead start with a prototype or MVP.

### Planning

Turn the strategy into an actionable plan.

5. Digital estate (asset inventory): identify applications, infrastructure, data, owners, and dependencies. Five common rationalization choices are:

   - Rehost: move with minimal application changes, commonly to IaaS.
   - Refactor: make limited changes to use managed services.
   - Rearchitect: change the application's structure to meet new scalability, reliability, or integration requirements.
   - Rebuild: rewrite the application when adapting the existing implementation does not meet the business goals.
   - Replace: adopt a suitable SaaS or other existing solution.

   Retaining or retiring a workload can also be the right decision; not every asset needs to move.

6. Initial organization alignment: agree on ownership, responsibilities, funding, and decision-making.
7. Skills readiness plan → review current skill set → create plan to address gaps (new skills required)
8. Cloud Adoption Plan = Digital Estate + Initial Organization Alignment + Skills readiness plan

### Readiness

Prepare the Azure environment and its operating model.

9. Azure Setup Guide → Read Docs → How do you want your environment to look like
10. Azure landing zone: establish shared controls and workload environments, preferably using versioned IaC. See [Landing Zone](landing-zone.md).
11. Extend Landing Zone → Expand for further cloud transition
12. Review design decisions, especially tenant, subscription, network, and governance boundaries.

### Adopt

Implement the selected adoption scenario: migrate, modernize, or innovate.

13. Migrate

    - First Migration
    - Migration Scenarios (OS, App, Data, Other)
    - best practices → tool check/design check/process check
    - migration process improvement → eval current migration steps and improve where possible

14. Innovate

    - Business Value Consensus → Value/needs vs. cloud strategy
    - Innovation Guide → MVP
    - best practices
    - process improvement

### Overall Management Processes

### Governance

- Translate business and compliance requirements into policies and controls.
- Review ownership, cost allocation, and the exceptions process.

### Security

- Establish identity controls, security baselines, and incident-response responsibilities.

### Management

- Operate and optimize the cloud environment.
- Define monitoring, recovery, service ownership, and cost-management processes.

### Organize

- Agree on roles and responsibilities, for example using a RACI matrix.

## Well-Architected Framework

| Pillar | Focus |
| --- | --- |
| Reliability | Availability, resilience, recovery, and failure handling. |
| Security | Protecting identities, data, and systems. |
| Cost Optimization | Meeting business needs without unnecessary expenditure. |
| Operational Excellence | Observability, automation, deployment, and effective operations. |
| Performance Efficiency | Capacity, scaling, and meeting performance requirements. |

Balance the pillars against workload requirements: reducing cost, for example, can affect redundancy or latency. Use the [Azure Well-Architected Review](https://learn.microsoft.com/en-us/assessments/?id=azure-architecture-review) to identify improvements and reassess them over time.

## Links

- Video summary: <https://www.youtube.com/watch?v=d6usiB4MKq8>
- CAF documentation source: <https://github.com/MicrosoftDocs/cloud-adoption-framework>
- Microsoft Learn: <https://learn.microsoft.com/en-us/training/modules/cloud-adoption-framework/>
- CAF overview: <https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/overview>
- WAF overview: <https://learn.microsoft.com/en-us/azure/well-architected/what-is-well-architected-framework>
