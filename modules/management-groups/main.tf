##############################################################################
# Management Groups - servexcloud Landing Zone
#
# Skapar en hierarkisk struktur av Azure Management Groups enligt Microsoft
# Cloud Adoption Framework (CAF). Roten skapas under Tenant Root Group, och
# en uppsättning barn-MGs skapas under roten enligt input-konfigurationen.
##############################################################################

# Roten i hierarkin (under Tenant Root)
resource "azurerm_management_group" "root" {
  name         = "mg-${var.root_management_group_id_suffix}"
  display_name = var.root_management_group_name

  parent_management_group_id = "/providers/Microsoft.Management/managementGroups/${var.tenant_root_id}"
}

# Barn-MGs som hänger direkt under roten
resource "azurerm_management_group" "level_1" {
  for_each = {
    for key, mg in var.child_management_groups : key => mg
    if mg.parent_key == null
  }

  name         = "mg-${var.root_management_group_id_suffix}-${each.key}"
  display_name = each.value.display_name

  parent_management_group_id = azurerm_management_group.root.id
}

# Barn-MGs som hänger under en annan barn-MG (level 2)
resource "azurerm_management_group" "level_2" {
  for_each = {
    for key, mg in var.child_management_groups : key => mg
    if mg.parent_key != null
  }

  name         = "mg-${var.root_management_group_id_suffix}-${each.key}"
  display_name = each.value.display_name

  parent_management_group_id = azurerm_management_group.level_1[each.value.parent_key].id
}