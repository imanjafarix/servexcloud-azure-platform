output "root_id" {
  description = "Resource ID of the root node in the hierarchy."
  value       = azurerm_management_group.root.id
}

output "root_name" {
  description = "The internal name of the root Management Group."
  value       = azurerm_management_group.root.name
}

output "child_management_groups" {
  description = <<-EOT
    Map of all created child Management Groups (Level 1 and Level 2)
    along with their IDs.
    Other modules (such as policies or subscription vending) can reference
    these to determine which Management Group a resource should be linked to.
  EOT

  value = merge(
    { for key, mg in azurerm_management_group.level_1 : key => mg.id },
    { for key, mg in azurerm_management_group.level_2 : key => mg.id }
  )
}