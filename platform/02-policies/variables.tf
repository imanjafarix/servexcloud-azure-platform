variable "subscription_id" {
  description = "Subscription where the provider is initialized (required for authentication; no resources are created there)."
  type        = string
}

variable "state_resource_group_name" {
  description = "Resource group where the Terraform state storage is located. Used for remote state lookup against 01-management-groups."
  type        = string
}

variable "state_storage_account_name" {
  description = "Storage account name for Terraform state."
  type        = string
}

variable "allowed_locations" {
  description = "Allowed regions for resources across the entire hierarchy."
  type        = list(string)
  default     = ["swedencentral", "westeurope"]
}

variable "policy_effect" {
  description = "Effect applied to all baseline policies."
  type        = string
  default     = "Audit"
}