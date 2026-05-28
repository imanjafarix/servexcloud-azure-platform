output "root_management_group_id" {
  description = "ID of the root node — used in subsequent deployments."
  value       = module.management_groups.root_id
}

output "child_management_groups" {
  description = "Map of all child Management Groups and their IDs."
  value       = module.management_groups.child_management_groups
}