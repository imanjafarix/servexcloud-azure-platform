variable "subscription_id" {
  description = "Subscription where the demo workload will be deployed."
  type        = string
}

variable "location" {
  description = "Azure region for all resources. Must be permitted by policy."
  type        = string
  default     = "swedencentral"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key file used for VM access."
  type        = string
  default     = "~/.ssh/servexcloud_demo.pub"
}

variable "tags" {
  description = "Tags applied to all resources. Aligned with policy requirements."
  type        = map(string)
  default = {
    environment = "demo"
    costCenter  = "platform-demo"
    owner       = "platform-team"
  }
}