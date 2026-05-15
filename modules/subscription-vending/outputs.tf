output "subscription_ids" {
  description = "Map of subscription keys to their resource IDs."
  value = {
    for k, v in module.lz_vending : k => v.subscription_id
  }
}

output "subscription_resource_ids" {
  description = "Map of subscription keys to their full resource IDs."
  value = {
    for k, v in module.lz_vending : k => v.subscription_resource_id
  }
}