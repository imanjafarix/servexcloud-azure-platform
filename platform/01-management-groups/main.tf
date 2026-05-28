##############################################################################
# Platform Step 01 — Management Groups
#
# Deploys the hierarchical Management Group (MG) structure for the
# servexcloud platform.
# This is the first step and must be executed before all other platform/
# folders, since subsequent resources reference these MGs.
##############################################################################

module "management_groups" {
  source = "../../modules/management-groups"

  tenant_root_id                  = data.azurerm_client_config.current.tenant_id
  root_management_group_name      = var.root_management_group_name
  root_management_group_id_suffix = var.root_management_group_id_suffix

  child_management_groups = {
    # Top-level (level_1) - children directly under the root
    decommissioned = {
      display_name = "Decommissioned"
    }
    "landing-zones" = {
      display_name = "Landing Zones"
    }
    platform = {
      display_name = "Platform"
    }
    sandboxes = {
      display_name = "Sandboxes"
    }

    # Under "landing-zones" (level_2)
    internal = {
      display_name = "Internal"
      parent_key   = "landing-zones"
    }
    public = {
      display_name = "Public"
      parent_key   = "landing-zones"
    }

    # Under "platform" (level_2)
    connectivity = {
      display_name = "Connectivity"
      parent_key   = "platform"
    }
    identity = {
      display_name = "Identity"
      parent_key   = "platform"
    }
    management = {
      display_name = "Management"
      parent_key   = "platform"
    }
  }
}