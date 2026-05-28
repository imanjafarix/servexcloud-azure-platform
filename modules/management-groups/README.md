# Management Groups Module

Creates a hierarchical Azure Management Group structure according to the Microsoft Cloud Adoption Framework.

## Usage

```hcl
module "management_groups" {
  source = "../../modules/management-groups"

  tenant_root_id                  = data.azurerm_client_config.current.tenant_id
  root_management_group_name      = "servexcloud"
  root_management_group_id_suffix = "servexcloud"

  child_management_groups = {
    decommissioned = {
      display_name = "Decommissioned"
    }
    landing-zones = {
      display_name = "Landing Zones"
    }
    internal = {
      display_name = "Internal"
      parent_key   = "landing-zones"
    }
    # ...
  }
}
```

## Limitations

- Supports a maximum of 2 levels below the root (level_1 and level_2). For deeper hierarchies, the module must be extended.
- The Tenant Root Group must already exist — the module does not create it.

## Requirements

- Terraform >= 1.6.0
- azurerm provider ~> 4.0
- The user running Terraform must have the "Management Group Contributor" role on the Tenant Root Group.