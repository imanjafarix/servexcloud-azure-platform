##############################################################################
# Platform Step 03 — Subscription Vending
#
# Creates three demonstration subscriptions and places them in the
# appropriate management groups defined in step 01.
##############################################################################

# Read management group IDs from step 01's state

##############################################################################
# Platform Step 03 — Subscription Vending
#
# NOTE: This deployment was not successfully applied due to a documented
# limitation of Microsoft Customer Agreement (Individual). The MCA Individual
# tier does not support programmatic subscription creation via the
# Microsoft.Subscription/aliases API, even when all required roles
# ("Azure subscription creator" on the invoice section) are correctly
# assigned to the service principal.
#
# The configuration below is preserved as a reference implementation. To
# enable, an MCA Enterprise (MCA-E) or Enterprise Agreement (EA) billing
# account is required.
#
# Reference: https://learn.microsoft.com/en-us/answers/questions/5827389/
##############################################################################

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