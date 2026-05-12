output "root_management_group_id" {
  description = "ID för rotnoden — används i efterföljande deployments."
  value       = module.management_groups.root_id
}

output "child_management_groups" {
  description = "Map med alla barn-MGs och deras IDs."
  value       = module.management_groups.child_management_groups
}