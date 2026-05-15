##############################################################################
# Platform Step 03 — Subscription Vending
#
# Creates three demonstration subscriptions and places them in the
# appropriate management groups defined in step 01.
##############################################################################

# Read management group IDs from step 01's state
data "terraform_remote_state" "management_groups" {
  backend = "azurerm"

  config = {
    resource_group_name  = var.state_resource_group_name
    storage_account_name = var.state_storage_account_name
    container_name       = "tfstate"
    key                  = "platform/01-management-groups.tfstate"
  }
}

locals {
  child_mgs = data.terraform_remote_state.management_groups.outputs.child_management_groups
}

module "vending" {
  source = "../../modules/subscription-vending"

  billing_account_name = var.billing_account_name
  billing_profile_name = var.billing_profile_name
  invoice_section_name = var.invoice_section_name

  subscriptions = {
    "internal-prod" = {
      display_name        = "sub-internal-prod"
      workload            = "Production"
      management_group_id = local.child_mgs["internal"]
      tags = {
        environment = "prod"
        costCenter  = "internal-apps"
        owner       = "platform-team"
      }
    }

    "public-prod" = {
      display_name        = "sub-public-prod"
      workload            = "Production"
      management_group_id = local.child_mgs["public"]
      tags = {
        environment = "prod"
        costCenter  = "public-apps"
        owner       = "platform-team"
      }
    }

    "sandbox-dev" = {
      display_name        = "sub-sandbox-dev"
      workload            = "DevTest"
      management_group_id = local.child_mgs["sandboxes"]
      tags = {
        environment = "dev"
        costCenter  = "experimentation"
        owner       = "platform-team"
      }
    }
  }
}