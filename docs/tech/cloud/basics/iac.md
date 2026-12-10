---
date: 2025-01-08
modified: 2025-01-08
description: Define, review, and deploy infrastructure as code, with tools for provisioning, configuration, and cost checks.
tags:
- Tech
- Cloud
---

# Infrastructure as Code

Infrastructure as Code (IaC) defines resources such as networks, virtual machines, and load balancers in versioned files. Tools turn those definitions into deployments, making changes repeatable and reviewable.

Shared modules reduce duplication without requiring development, test, and production environments to be identical: parameters can express intentional differences in capacity or configuration.

## Core Practices for Implementing IaC

- **Version changes:** keep definitions in source control and review them like application code.
- **Preview changes:** use a plan, diff, change set, or what-if operation to see what will be created, updated, or replaced.
- **Test and deliver:** automate formatting, validation, and relevant tests in CI/CD.
- **Use small components:** reuse modules and keep environment-specific inputs separate.
- **Track state and drift:** tools such as Terraform/OpenTofu map declarations to existing resources using state. A shared backend with locking coordinates team changes; out-of-band edits can cause drift.
- **Aim for idempotence:** applying the same configuration again should converge on the intended state rather than create duplicate resources.

## IaC Tools

### Resource Provisioning

| Tool | Purpose |
| --- | --- |
| Terraform / OpenTofu | Provider-based resource management with declarative HCL, plans, and state. OpenTofu is an open-source fork of Terraform. |
| AWS CloudFormation | Define AWS resources and manage them as stacks. |
| ARM templates / Bicep | Define Azure resources declaratively; Bicep compiles to ARM template JSON. |
| Google Cloud Infrastructure Manager | Run Terraform deployments as a managed Google Cloud service. |
| Pulumi | Define infrastructure using languages such as TypeScript, Python, Go, or C#. |
| Crossplane | Manage external resources through Kubernetes APIs and controllers. |

[Google Cloud Deployment Manager](https://cloud.google.com/deployment-manager/docs/deprecations), which used YAML with Jinja/Python templates, has been unsupported since April 1, 2026 and is scheduled to shut down June 30, 2027.

### Configuration and Development Environments

**Ansible, Chef, Puppet, and Salt** automate system configuration and orchestration. They can complement resource-provisioning tools; their primary focus is often what runs inside a machine rather than the cloud resource itself.

**Vagrant** creates reproducible local development environments, commonly using virtual machines.

### Workflow, Policy, and Cost Tools

- **Spacelift and env0:** orchestrate IaC runs, approvals, and policies.
- **Checkov:** statically checks infrastructure definitions for configuration issues.
- **Infracost:** estimates the cost impact of infrastructure changes before deployment.
