##############################################################################
# Platform Step 02 — Baseline Policies
#
# Assigns baseline policies (allowed locations, required tags) at the root
# management group. Through Management Group inheritance, these policies
# automatically apply to all underlying management groups and subscriptions.
#
# Reads management group IDs from the state file created by
# platform/01-management-groups.
##############################################################################

##############################################################################
# Remote state — retrieve outputs from 01-management-groups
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

##############################################################################
# Assign baseline policies to the root node
##############################################################################

module "baseline_policies" {
  source = "../../modules/policies"

  management_group_id = data.terraform_remote_state.management_groups.outputs.root_management_group_id
  allowed_locations   = var.allowed_locations
  required_tags       = ["environment", "costCenter", "owner"]
  policy_effect       = var.policy_effect
}