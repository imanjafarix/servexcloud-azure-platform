variable "management_group_id" {
  description = "The full resource ID of the management group where policies will be assigned."
  type        = string

  validation {
    condition     = can(regex("^/providers/Microsoft.Management/managementGroups/", var.management_group_id))
    error_message = "management_group_id must start with /providers/Microsoft.Management/managementGroups/"
  }
}

variable "allowed_locations" {
  description = "List of Azure regions where resources are allowed to be created. 'global' is automatically included for regionless resources."
  type        = list(string)
  default     = ["swedencentral", "westeurope"]
}

variable "required_tags" {
  description = "List of tag names that all resources must have (audit-only initially)."
  type        = list(string)
  default     = ["environment", "costCenter"]
}

variable "policy_effect" {
  description = "The effect used by policies. Start with 'Audit' in early stages, then switch to 'Deny' when the environment is stable."
  type        = string
  default     = "Audit"

  validation {
    condition     = contains(["Audit", "Deny", "Disabled"], var.policy_effect)
    error_message = "policy_effect must be either Audit, Deny, or Disabled."
  }
}