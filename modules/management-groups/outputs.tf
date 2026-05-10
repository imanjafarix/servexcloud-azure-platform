output "root_id" {
  description = "Resurs-ID för rotnoden i hierarkin."
  value       = azurerm_management_group.root.id
}

output "root_name" {
  description = "Det interna namnet på roten."
  value       = azurerm_management_group.root.name
}

output "child_management_groups" {
  description = <<-EOT
    Map över alla skapade barn-MGs (level 1 och 2) med deras IDs.
    Andra moduler (t.ex. policies, subscription vending) kan referera till
    dessa när de ska veta vilken MG en resurs ska kopplas till.
  EOT

  value = merge(
    { for key, mg in azurerm_management_group.level_1 : key => mg.id },
    { for key, mg in azurerm_management_group.level_2 : key => mg.id }
  )
}