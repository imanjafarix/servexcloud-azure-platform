##############################################################################
# Management Groups - servexcloud Landing Zone
#
# Creates a hierarchical Azure Management Group structure according to the
# Microsoft Cloud Adoption Framework (CAF). The root Management Group is
# created under the Tenant Root Group, and a set of child Management Groups
# are created beneath the root based on the input configuration.
##############################################################################

# Root of the hierarchy (under Tenant Root)
resource "azurerm_management_group" "root" {
  name         = "mg-${var.root_management_group_id_suffix}"
  display_name = var.root_management_group_name

  parent_management_group_id = "/providers/Microsoft.Management/managementGroups/${var.tenant_root_id}"
}

# Child Management Groups directly under the root
resource "azurerm_management_group" "level_1" {
  for_each = {
    for key, mg in var.child_management_groups : key => mg
    if mg.parent_key == null
  }

  name         = "mg-${var.root_management_group_id_suffix}-${each.key}"
  display_name = each.value.display_name

  parent_management_group_id = azurerm_management_group.root.id
}

# Child Management Groups nested under another child Management Group (Level 2)
resource "azurerm_management_group" "level_2" {
  for_each = {
    for key, mg in var.child_management_groups : key => mg
    if mg.parent_key != null
  }

  name         = "mg-${var.root_management_group_id_suffix}-${each.key}"
  display_name = each.value.display_name

  parent_management_group_id = azurerm_management_group.level_1[each.value.parent_key].id
}