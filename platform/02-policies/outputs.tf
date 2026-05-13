output "policy_assignment_ids" {
  description = "IDs of all policy assignments that were created."
  value       = module.baseline_policies.assignment_ids
}

output "effect_applied" {
  description = "The effect used when deploying the policies."
  value       = module.baseline_policies.effect_applied
}