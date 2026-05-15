# Subscription Vending Module

Wraps the official Azure Verified Module `Azure/lz-vending/azurerm` to create
new Azure subscriptions under an MCA agreement and place them in the
appropriate management group.

## Usage

```hcl
module "vending" {
  source = "../../modules/subscription-vending"

  billing_account_name = "..."
  billing_profile_name = "..."
  invoice_section_name = "..."

  subscriptions = {
    "internal-prod" = {
      display_name        = "sub-internal-prod"
      workload            = "Production"
      management_group_id = "..."
      tags = {
        environment = "prod"
        costCenter  = "platform"
        owner       = "platform-team"
      }
    }
  }
}
```

## Requirements

- Terraform >= 1.6.0
- azurerm ~> 4.0
- Service principal with "Azure subscription creator" on the invoice section
- Microsoft Customer Agreement (MCA) or Enterprise Agreement (EA)