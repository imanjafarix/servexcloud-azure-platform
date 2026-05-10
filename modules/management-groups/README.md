# Management Groups Module

Skapar en hierarkisk struktur av Azure Management Groups enligt Microsoft Cloud Adoption Framework.

## Användning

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

## Begränsningar

- Stödjer maximalt 2 nivåer under root (level_1 och level_2). För djupare hierarkier behöver modulen utökas.
- Tenant Root Group måste finnas — modulen skapar den inte.

## Krav

- Terraform >= 1.6.0
- azurerm provider ~> 4.0
- Användaren som kör Terraform måste ha "Management Group Contributor" på Tenant Root.