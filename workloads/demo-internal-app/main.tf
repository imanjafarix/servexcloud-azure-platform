##############################################################################
# Demo workload — internal application
#
# Deploys a minimal stack (RG + VNet + VM) into the Sandbox subscription to
# validate the end-to-end platform: management groups, policies, and module
# reuse all come together here.
##############################################################################

# Resource group that contains the entire workload
resource "azurerm_resource_group" "this" {
  name     = "rg-servexcloud-demo-prod"
  location = var.location
  tags     = var.tags
}

# Virtual network with one subnet
module "spoke" {
  source = "../../modules/spoke-network"

  name                = "servexcloud-demo"
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  address_space       = ["10.10.0.0/16"]

  subnets = {
    workloads = {
      address_prefixes = ["10.10.1.0/24"]
    }
  }

  tags = var.tags
}

# Linux VM in the workloads subnet
module "demo_vm" {
  source = "../../modules/virtual-machine"

  name                = "servexcloud-demo-01"
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  subnet_id           = module.spoke.subnet_ids["workloads"]
  ssh_public_key      = file(var.ssh_public_key_path)

  tags = var.tags
}