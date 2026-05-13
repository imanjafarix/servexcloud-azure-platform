# Policies Module

Assigns baseline policies from Microsoft's built-in policy library to a specified management group. Designed to be applied at the root level so that underlying management groups and subscriptions inherit the rules.

## Included Policies

| Name | Purpose | Default Effect |
|------|---------|----------------|
| Allowed locations | Restricts regions for resources | Audit |
| Allowed locations (RG) | Restricts regions for resource groups | Audit |
| Require tag | Enforces specified tags | Audit |

## Usage

```hcl
module "baseline_policies" {
  source = "../../modules/policies"

  management_group_id = "/providers/Microsoft.Management/managementGroups/mg-servexcloud"
  allowed_locations   = ["swedencentral", "westeurope"]
  required_tags       = ["environment", "costCenter"]
  policy_effect       = "Audit"
}
```

## Recommended Rollout Flow

1. Deploy with `policy_effect = "Audit"`
2. Review the compliance report for 1–2 weeks
3. Remediate resources that are flagged
4. Switch to `policy_effect = "Deny"` once compliance exceeds 95%

## Requirements

- Terraform >= 1.6.0
- azurerm provider ~> 4.0
- The user must have the `Resource Policy Contributor` role or higher on the management group.