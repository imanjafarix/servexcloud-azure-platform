# Virtual Machine Module

Creates a minimal Linux VM intended for demonstration purposes. Hardened
defaults: SSH key auth only, no public IP, latest Ubuntu LTS.

## Usage

```hcl
module "demo_vm" {
  source = "../../modules/virtual-machine"

  name                = "servexcloud-demo-01"
  resource_group_name = "rg-servexcloud-demo-prod"
  location            = "swedencentral"
  subnet_id           = module.spoke.subnet_ids["workloads"]
  ssh_public_key      = file("~/.ssh/servexcloud_demo.pub")
}
```

## Security notes

- Password authentication is disabled
- No public IP — access requires Bastion, peered VPN, or Just-In-Time access
- OS disk uses standard SSD; for production, consider Premium SSD

## Requirements

- Terraform >= 1.6.0
- azurerm provider ~> 4.0