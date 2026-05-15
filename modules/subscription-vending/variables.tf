variable "subscriptions" {
  description = <<-EOT
    Map of subscriptions to create.
    Key becomes a unique identifier and contributes to the display name.
  EOT

  type = map(object({
    display_name        = string
    workload            = string         # "Production" or "DevTest"
    management_group_id = string         # Target MG resource ID
    tags                = map(string)
  }))
}

variable "billing_account_name" {
  description = "MCA billing account ID."
  type        = string
}

variable "billing_profile_name" {
  description = "MCA billing profile ID."
  type        = string
}

variable "invoice_section_name" {
  description = "MCA invoice section ID — where subscriptions are billed."
  type        = string
}