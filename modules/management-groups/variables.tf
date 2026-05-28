variable "root_management_group_name" {
  description = "The display name of the top-level node under the Tenant Root Group (e.g. 'servexcloud')."
  type        = string

  validation {
    condition     = length(var.root_management_group_name) > 0 && length(var.root_management_group_name) <= 90
    error_message = "The Management Group name must be between 1 and 90 characters."
  }
}

variable "root_management_group_id_suffix" {
  description = "The internal ID suffix (without the 'mg-' prefix). Used to build a unique Management Group ID."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.root_management_group_id_suffix))
    error_message = "Only lowercase letters, numbers, and hyphens are allowed."
  }
}

variable "tenant_root_id" {
  description = "Tenant ID — used as the parent_management_group_id for the root node."
  type        = string
}

variable "child_management_groups" {
  description = <<-EOT
    A map of child Management Groups to create under the root node.
    The key is used both as the ID suffix and as the display name base.
    'parent_key' specifies which other child Management Group in the same map
    should act as the parent (or null/omitted to attach directly under the root).
  EOT

  type = map(object({
    display_name = string
    parent_key   = optional(string)
  }))

  default = {}
}