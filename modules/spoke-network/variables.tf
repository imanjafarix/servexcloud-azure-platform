variable "name" {
  description = "Base name for the virtual network. Subnets derive their names from this."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group where the VNet will be created."
  type        = string
}

variable "location" {
  description = "Azure region. Must match an allowed location enforced by policy."
  type        = string
}

variable "address_space" {
  description = "CIDR blocks for the virtual network address space."
  type        = list(string)
  default     = ["10.10.0.0/16"]
}

variable "subnets" {
  description = <<-EOT
    Map of subnets to create within the VNet.
    Key becomes the subnet name suffix.
  EOT
  type = map(object({
    address_prefixes = list(string)
  }))
}

variable "tags" {
  description = "Tags applied to all resources in this module."
  type        = map(string)
  default     = {}
}