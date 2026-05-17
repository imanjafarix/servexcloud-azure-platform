# servexcloud-azure-platform

Azure platform foundation built with Terraform, following Microsoft's
Cloud Adoption Framework (CAF) and the Azure Landing Zones concept.

This repository is part of a Cloud & ICT Engineer thesis project at
Lernia Alvik (spring 2026). The work explores why enterprise organizations
have largely moved away from manual portal configuration in favour of
Infrastructure as Code, and demonstrates how the foundation of an
enterprise environment can be built and governed declaratively with
Terraform.

## What is implemented

This project implements the foundation of a Landing Zone — the central
governance components and a small demonstrating workload — rather than
a complete enterprise architecture. The implemented parts are:

- A two-level Management Group hierarchy aligned with the CAF reference
  architecture (Decommissioned, Landing Zones, Platform, Sandboxes)
- Baseline policies assigned at the root management group, inherited
  by all subscriptions below (allowed regions and required tags, with
  Audit effect for safe rollout)
- A subscription vending module wrapping the official Azure Verified
  Module `Azure/lz-vending/azurerm`. The deployment is fully prepared
  but blocked on the underlying agreement type — Microsoft Customer
  Agreement (Individual) does not support programmatic subscription
  creation via the aliases API, even with correct role assignments.
  The module is preserved as a reference implementation, ready to
  apply on MCA Enterprise or EA.
- A minimal demonstrating workload (resource group, VNet with subnet,
  hardened Linux VM) deployed on top of the platform, verifying that
  policies inherit correctly and that the chain works end to end

## Repository structure

| Path | Purpose |
|------|---------|
| `modules/` | Reusable Terraform modules — management-groups, policies, spoke-network, virtual-machine, subscription-vending |
| `platform/` | Platform deployments, executed in numeric order |
| `workloads/` | Application workloads deployed on top of the platform |
| `.github/workflows/` | CI/CD pipeline definitions (placeholder — see "Future work") |

## Deployment order

The platform deployments are numbered and must run in order, since
later steps read state from earlier ones via `terraform_remote_state`:

1. `platform/01-management-groups` — creates the MG hierarchy
2. `platform/02-policies` — assigns baseline policies at the root
3. `platform/03-subscriptions` — creates subscriptions via vending (requires MCA-E or EA)
4. `workloads/demo-internal-app` — demonstrating workload

## Prerequisites

- Azure tenant with Microsoft Customer Agreement (MCA Enterprise or
  Individual; subscription vending requires MCA-E or EA)
- Terraform 1.6 or newer
- Azure CLI 2.50 or newer
- Git
- A service principal with the appropriate role assignments on the
  tenant root group and (for subscription vending) on the invoice
  section

## Workflow

The project uses a feature-branch workflow:

1. A new branch is created for each unit of work
2. Changes are committed incrementally on that branch
3. A pull request is opened against `main` when the work is complete
4. `terraform plan` output is reviewed before merge
5. The branch is merged and deleted

State is stored remotely in an Azure Storage Account with private
networking, configured via partial backend configuration so the same
code can target different environments.

## Security notes

- No secrets, state files, or `.tfvars` files are committed (see `.gitignore`)
- Authentication uses a service principal with time-limited credentials
- State is stored encrypted in Azure Storage
- VMs in the demo workload use SSH key authentication only; password
  authentication is disabled at the OS level

## Documented decisions and observations

Five technical problems and one architectural observation were
documented during the implementation and are discussed in detail in
the accompanying thesis:

- Root-level access required to create the service principal
- A removed `az billing role-assignment create` command in Azure CLI
- An inconsistent `effect` parameter on the built-in require-tag policy
- A VM SKU not available in the chosen subscription
- The `InvalidSubCreationScope` limitation on MCA Individual
- How Terraform's state file behaves when an apply is interrupted

## Future work

The platform is designed to be extended. Natural next steps include:

- Completing subscription vending against an MCA Enterprise account
- Building out a full hub-and-spoke network with shared services
  under the Connectivity, Identity and Management groups
- Centralised logging via a Log Analytics workspace
- A CI/CD pipeline using GitHub Actions to run `terraform plan` on
  pull requests and `terraform apply` on merge
- Migrating selected policies from Audit to Deny once the environment
  is stable

## License

MIT