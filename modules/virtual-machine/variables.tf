variable "name" {
  description = "Base name for the VM. The actual name will be prefixed with 'vm-'."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group where the VM and its dependencies will live."
  type        = string
}

variable "location" {
  description = "Azure region. Must match a location allowed by policy."
  type        = string
}

variable "subnet_id" {
  description = "Resource ID of the subnet where the VM's NIC will be placed."
  type        = string
}

variable "vm_size" {
  description = "Azure VM size. B-series chosen as default for cost efficiency in non-production."
  type        = string
  default     = "Standard_D4alds_v6"
}

variable "admin_username" {
  description = "Local admin username on the VM."
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "SSH public key content for the admin user."
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags applied to all resources in this module."
  type        = map(string)
  default     = {}
}