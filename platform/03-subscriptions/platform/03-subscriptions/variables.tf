variable "subscription_id" {
  description = "Subscription where provider is initialised (not where new subscriptions are billed)."
  type        = string
}

variable "state_resource_group_name" {
  description = "Resource group holding Terraform state storage."
  type        = string
}

variable "state_storage_account_name" {
  description = "Storage account name for Terraform state."
  type        = string
}

variable "billing_account_name" {
  type      = string
  sensitive = true
}

variable "billing_profile_name" {
  type      = string
  sensitive = true
}

variable "invoice_section_name" {
  type      = string
  sensitive = true
}