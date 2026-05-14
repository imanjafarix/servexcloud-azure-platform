# Spoke Network Module

Creates an Azure Virtual Network with one or more subnets. Intended as a
spoke in a hub-and-spoke topology.

## Usage

```hcl
module "spoke" {
  source = "../../modules/spoke-network"

  name                = "servexcloud-demo"
  resource_group_name = "rg-servexcloud-demo-prod"
  location            = "swedencentral"
  address_space       = ["10.10.0.0/16"]

  subnets = {
    workloads = {
      address_prefixes = ["10.10.1.0/24"]
    }
  }

  tags = {
    environment = "prod"
    costCenter  = "platform"
    owner       = "platform-team"
  }
}
```

## Requirements

- Terraform >= 1.6.0
- azurerm provider ~> 4.0
- Contributor on the target resource group