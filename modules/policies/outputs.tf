output "assignment_ids" {
  description = "Map över policy assignment-IDs som modulen skapade."
  value = merge(
    { allowed_locations    = azurerm_management_group_policy_assignment.allowed_locations.id },
    { allowed_locations_rg = azurerm_management_group_policy_assignment.allowed_locations_rg.id },
    { for k, v in azurerm_management_group_policy_assignment.require_tags : "require_tag_${k}" => v.id }
  )
}

output "effect_applied" {
  description = "Vilken effekt policies driftsattes med (Audit/Deny/Disabled)."
  value       = var.policy_effect
}