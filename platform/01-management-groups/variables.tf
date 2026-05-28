variable "subscription_id" {
  description = "Subscription where the provider is initialized. No resources are created here (Management Groups exist at the tenant level), but the provider requires a subscription for authentication."
  type        = string
}

variable "root_management_group_name" {
  description = "The display name of the top-level node in the hierarchy."
  type        = string
  default     = "servexcloud"
}

variable "root_management_group_id_suffix" {
  description = "The ID suffix for the top-level node (used to build unique Management Group IDs)."
  type        = string
  default     = "servexcloud"
}